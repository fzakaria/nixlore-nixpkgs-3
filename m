From: "sergei-mironov" <sergei-mironov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Simple go program from the upstream repository fails to compile
Date: Mon, 08 May 2017 20:23:00 +0000
Message-ID: <25599.c299979848@nixpkgs.nixlore.dev>
In-Reply-To: <25599@nixpkgs.nixlore.dev>
References: <25599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25599#issuecomment-299979848
X-GitHub-Login: sergei-mironov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow, thank you! With this knowledge I was able to build the newest go-etherium using older expression. I didn't run any tests yet, but still its a ./result :) Below is the full 1.6.1 expression, for reference:
```
{ stdenv, fetchFromGitHub, go, gmp, leveldb, clang }:

stdenv.mkDerivation rec {
name = "geth-${version}";
version = "1.6.1";
buildInputs = [go gmp clang];

src = fetchFromGitHub {
owner = "ethereum";
repo = "go-ethereum";
rev = "021c3c281629baf2eae967dc2f0a7532ddfdc1fb";
sha256 = "02w5zjs40iznnph6c0kp34c84nrx3dkdarcpdyawkjpwjvxkw05g";
};

preBuild=''
export CC=clang
'';

installPhase = ''
mkdir -p "$out"
cp -r build/bin "$out/bin"
'';

meta = with stdenv.lib; {
description = "Ethereum blockchain client";
homepage = "https://ethereum.org/";
maintainers = with maintainers; [ dvc ];
license = licenses.gpl3;
};
}
```
