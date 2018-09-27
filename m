From: "tg-x" <tg-x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellPackages.term-rewriting build failure
Date: Thu, 27 Sep 2018 20:42:32 +0000
Message-ID: <47439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47439
X-GitHub-Login: tg-x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Building `haskellPackages.term-rewriting` fails on `master` branch

### Steps to reproduce

Build output on `master` branch rev f5f9625bffac5f6a56cae78ea392e551fb61d6f3:

```
> nix-build -A haskellPackages.term-rewriting

these derivations will be built:
  /nix/store/l3mawq5v4z0d6xvfkgqaidiiyxvycib7-term-rewriting-0.2.1.1.drv
these paths will be fetched (0.29 MiB download, 3.68 MiB unpacked):
  /nix/store/7ki2fvp83ik4svp10w40y6yc6hmri9s4-multiset-0.3.4
  /nix/store/ask41c00s3x87d96zija00xb122qzk0y-multiset-0.3.4-doc
copying path '/nix/store/ask41c00s3x87d96zija00xb122qzk0y-multiset-0.3.4-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/7ki2fvp83ik4svp10w40y6yc6hmri9s4-multiset-0.3.4' from 'https://cache.nixos.org'...
building '/nix/store/l3mawq5v4z0d6xvfkgqaidiiyxvycib7-term-rewriting-0.2.1.1.drv'...
setupCompilerEnvironmentPhase
Build with /nix/store/sx4pjh0nh0acqszld5rrxwbjnzl3djrg-ghc-8.4.3.
ignoring (possibly broken) abi-depends field for packages
ignoring (possibly broken) abi-depends field for packages
unpacking sources
unpacking source archive /nix/store/25y3q3qfa1khwdwsvj5m40im5019ni0z-term-rewriting-0.2.1.1.tar.gz
source root is term-rewriting-0.2.1.1
setting SOURCE_DATE_EPOCH to timestamp 1487704073 of file term-rewriting-0.2.1.1/test/Main.hs
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/tmp/nix-build-term-rewriting-0.2.1.1.drv-0/setup-package.conf.d -j1 -threaded
[1 of 1] Compiling Main             ( Setup.lhs, /tmp/nix-build-term-rewriting-0.2.1.1.drv-0/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/0jiqzhl0w92xy2mxmmycaya3qv5bzx6f-term-rewriting-0.2.1.1 --libdir=$prefix/lib/$compiler --libsubdir=$abi/$libname --docdir=/nix/store/4ddv5vnvgzn106s119a91ffza6pd10dl-term-rewriting-0.2.1.1-doc/share/doc/term-rewriting-0.2.1.1 --with-gcc=gcc --package-db=/tmp/nix-build-term-rewriting-0.2.1.1.drv-0/package.conf.d --ghc-option=-j1 --disable-split-objs --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --enable-library-for-ghci --ghc-option=-split-sections --extra-lib-dirs=/nix/store/sr2hxkjn4f3y17safsxy3nwf8iv55jyn-ncurses-6.1/lib --extra-lib-dirs=/nix/store/dsjjfh28bqg78773r7zvq33giwsbyiqb-gmp-6.1.2/lib
Using Parsec parser
Configuring term-rewriting-0.2.1.1...
CallStack (from HasCallStack):
  die', called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:958:20 in Cabal-2.2.0.1:Distribution.Simple.Configure
  configureFinalizedPackage, called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:462:12 in Cabal-2.2.0.1:Distribution.Simple.Configure
  configure, called at libraries/Cabal/Cabal/Distribution/Simple.hs:596:20 in Cabal-2.2.0.1:Distribution.Simple
  confHook, called at libraries/Cabal/Cabal/Distribution/Simple/UserHooks.hs:67:5 in Cabal-2.2.0.1:Distribution.Simple.UserHooks
  configureAction, called at libraries/Cabal/Cabal/Distribution/Simple.hs:178:19 in Cabal-2.2.0.1:Distribution.Simple
  defaultMainHelper, called at libraries/Cabal/Cabal/Distribution/Simple.hs:115:27 in Cabal-2.2.0.1:Distribution.Simple
  defaultMain, called at Setup.lhs:3:10 in main:Main
Setup: Encountered missing dependencies:
HUnit ==1.2.*, QuickCheck ==2.6.*

builder for '/nix/store/l3mawq5v4z0d6xvfkgqaidiiyxvycib7-term-rewriting-0.2.1.1.drv' failed with exit code 1
error: build of '/nix/store/l3mawq5v4z0d6xvfkgqaidiiyxvycib7-term-rewriting-0.2.1.1.drv' failed
```

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```
 - system: `"x86_64-linux"`                                                                                                                                                                                                                                                                                                   
 - host os: `Linux 4.14.49, NixOS, 18.03.git.8bb57f0 (Impala)`                                                                                                                                                                                                                                                                
 - multi-user?: `yes`                                                                                                                                                                                                                                                                                                         
 - sandbox: `no`                                                                                                                                                                                                                                                                                                              
 - version: `nix-env (Nix) 2.0.4`                                                                                                                                                                                                                                                                                             
 - channels(root): `"nixos-18.03, nixos-beta-18.09beta602.3c85e586b39, nixos-unstable, nixpkgs-unstable"`                                                                                                                                                                                                                     
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`   
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/47439
