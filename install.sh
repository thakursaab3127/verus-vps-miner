#!/bin/bash
apt update -y
apt install -y git build-essential automake libcurl4-openssl-dev libssl-dev screen curl
cd ~
rm -rf ccminer-verus
git clone https://github.com/Oink70/ccminer-verus.git
cd ccminer-verus
chmod +x build.sh
./build.sh
chmod +x ccminer
read -p "VERUS WALLET (R se start): " WALLET
screen -dmS verusmine ./ccminer -a verus -o stratum+tcp://na.luckpool.net:3956 -u "$WALLET" -p x -t $(nproc)
