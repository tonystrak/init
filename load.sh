#!/bin/bash
set -ex

mkdir -p ~/init
UNPACK_COMMAND="rm db || true && rm -rf init || true && mkdir ~/init && wget https://raw.githubusercontent.com/tonystrak/init/master/db && gpg -d < ~/db  | tar -zxvf - --directory ~/init"
set +e
bash -c "$UNPACK_COMMAND"
while [ $? -ne 0 ]; do
    bash -c "$UNPACK_COMMAND"
done
rm ~/db || true
set -e
time bash < ~/init/init.sh
