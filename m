From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "stack --nix" can't link postgresql-simple in recent versions of Nixpkgs
Date: Sun, 07 Aug 2016 08:34:21 +0000
Message-ID: <17575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17575
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Since updating to a later version of nixos-unstable channel, I'm getting the following error when building a Haskell project with `stack --nix`.
```
nixtest-0.1.0.0: build
Preprocessing executable 'nixtest' for nixtest-0.1.0.0...
[1 of 1] Compiling Main             ( Main.hs, .stack-work/dist/x86_64-linux-nix/Cabal-1.24.0.0/build/nixtest/nixtest-tmp/Main.o )
Linking .stack-work/dist/x86_64-linux-nix/Cabal-1.24.0.0/build/nixtest/nixtest ...
/nix/store/6c5ybxas7kfkkzc6yfkad1szs58agbgl-postgresql-9.5.3/lib/libpq.a(fe-secure-openssl.o): In function `SSLerrmessage':
(.text+0x38): undefined reference to `ERR_reason_error_string'
<snip>
/nix/store/6c5ybxas7kfkkzc6yfkad1szs58agbgl-postgresql-9.5.3/lib/libpq.a(fe-secure-openssl.o): In function `PQsslAttribute':
(.text+0x1d44): undefined reference to `SSL_CIPHER_get_name'
collect2: error: ld returned 1 exit status
`cc' failed in phase `Linker'. (Exit code: 1)

--  While building package nixtest-0.1.0.0 using:
      /home/rodney/config/.stack/setup-exe-cache/x86_64-linux-nix/setup-Simple-Cabal-1.24.0.0-ghc-8.0.1 --builddir=.stack-work/dist/x86_64-linux-nix/Cabal-1.24.0.0 build exe:nixtest --ghc-options " -ddump-hi -ddump-to-file"
    Process exited with code: ExitFailure 1
```
A git bisect found that it would not build after commit 2814494 (binutils: 2.26 -> 2.26.1).
### Steps to reproduce
1. Setup a stack/nix project which uses postgresql-simple using the files below.
2. Run `stack build`
3. Try changing `pkgsBad` to `pkgsGood` and build again.
#### `Main.hs`
```
{-# LANGUAGE OverloadedStrings #-}
module Main where

import Database.PostgreSQL.Simple
import Control.Monad

main :: IO ()
main = void $ connectPostgreSQL "dbname='postgres'"
```
#### `nixtest.cabal`
```
name:                nixtest
version:             0.1.0.0
synopsis:            Simple project template from stack
description:         Please see README.md
homepage:            https://github.com/rvl/nixtest#readme
license:             BSD3
license-file:        LICENSE
author:              Rodney Lorrimar
maintainer:          dev@rodney.id.au
copyright:           2016 Rodney Lorrimar
category:            Web
build-type:          Simple
cabal-version:       >=1.10

executable nixtest
  main-is:             Main.hs
  default-language:    Haskell2010
  build-depends:       base >= 4.7 && < 5, postgresql-simple
```
#### `stack.yaml`
```
resolver: nightly-2016-08-02
packages: ['.']
extra-deps: []
flags: {}
extra-package-dbs: []
nix:
  enable: true
  shell-file: shell.nix
```
#### `shell.nix`
```
let
  basePkgs = import <nixpkgs> {};
  pkgsGood = import (basePkgs.fetchFromGitHub {
    owner = "NixOS";
    repo = "nixpkgs";
    rev = "2ef1c6bbbbd3d04f59f15384530af0009eb08167";
    sha256 = "0jma25v5yzfcy0d9zckmlvbwhj1r0aa7jyqpgg4nandy3lsbjrlw";
  }) {};
  pkgsBad = import (basePkgs.fetchFromGitHub {
    owner = "NixOS";
    repo = "nixpkgs";
    rev = "20f009d56df9a0e5f224761ba48aa4142564753e";
    sha256 = "1y9w534aj7dbvgdggaaxs2xxf3hmh7xmyg73n230wrcbyq7yixlg";
  }) {};

in

with pkgsBad;

{ ghc ? haskell.compiler.ghc801 }:

haskell.lib.buildStackProject {
  inherit ghc;
  name = "nixtest";
  buildInputs = [
    zlib
    postgresql
    postgresql.lib
    postgresql.out
    openssl.dev
    openssl.out
  ];
}
```
## Technical details
- System: NixOS: 16.09.git.2ef1c6b (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "16.09.git.2ef1c6b"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17575
