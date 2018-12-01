From: "Gerschtli" <Gerschtli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellPackages.dmenu fails to build
Date: Sat, 01 Dec 2018 23:51:31 +0000
Message-ID: <51351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51351
X-GitHub-Login: Gerschtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The package haskellPackages.dmenu-pmount fails to build on channel 18.09.
```
$ nix-shell -p haskellPackages.dmenu
these derivations will be built:
  /nix/store/ay0pih1msjhs361427vagmhwr76j3wqa-dmenu-0.3.1.1.drv
building '/nix/store/ay0pih1msjhs361427vagmhwr76j3wqa-dmenu-0.3.1.1.drv'...
setupCompilerEnvironmentPhase
Build with /nix/store/n5i1zdpmk2b1s3z96649xh8f9kr3g96s-ghc-8.4.3.
ignoring (possibly broken) abi-depends field for packages
ignoring (possibly broken) abi-depends field for packages
unpacking sources
unpacking source archive /nix/store/6rsi5fgmj6iblj9zjzh7i9prmay143fj-dmenu-0.3.1.1.tar.gz
source root is dmenu-0.3.1.1
setting SOURCE_DATE_EPOCH to timestamp 1484843134 of file dmenu-0.3.1.1/src/DMenu/Run.hs
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/build/setup-package.conf.d -j1 -threaded
[1 of 1] Compiling Main             ( Setup.hs, /build/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/v4lkll20v9naq5jd4afdhw5q2jplyjk0-dmenu-0.3.1.1 --libdir=$prefix/lib/$compiler --libsubdir=$abi/$libname --docdir=/nix/store/0kz0cddwzcmzc0p66wf1czidgjwdlsm4-dmenu-0.3.1.1-doc/share/doc/dmenu-0.3.1.1 --with-gcc=gcc --package-db=/build/package.conf.d --ghc-option=-j1 --disable-split-objs --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --enable-library-vanilla --enable-library-for-ghci --ghc-option=-split-sections --extra-lib-dirs=/nix/store/s2n99784krxl91mfw3cnn9ylbb5fjvkx-ncurses-6.1/lib --extra-lib-dirs=/nix/store/rxaclc3vhxbzgfllv7601i85z854h48a-gmp-6.1.2/lib
Using Parsec parser
Configuring dmenu-0.3.1.1...
CallStack (from HasCallStack):
  die', called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:958:20 in Cabal-2.2.0.1:Distribution.Simple.Configure
  configureFinalizedPackage, called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:462:12 in Cabal-2.2.0.1:Distribution.Simple.Configure
  configure, called at libraries/Cabal/Cabal/Distribution/Simple.hs:596:20 in Cabal-2.2.0.1:Distribution.Simple
  confHook, called at libraries/Cabal/Cabal/Distribution/Simple/UserHooks.hs:67:5 in Cabal-2.2.0.1:Distribution.Simple.UserHooks
  configureAction, called at libraries/Cabal/Cabal/Distribution/Simple.hs:178:19 in Cabal-2.2.0.1:Distribution.Simple
  defaultMainHelper, called at libraries/Cabal/Cabal/Distribution/Simple.hs:115:27 in Cabal-2.2.0.1:Distribution.Simple
  defaultMain, called at Setup.hs:2:8 in main:Main
Setup: Encountered missing dependencies:
lens >=4.10 && <4.16, process ==1.4.*

builder for '/nix/store/ay0pih1msjhs361427vagmhwr76j3wqa-dmenu-0.3.1.1.drv' failed with exit code 1
error: build of '/nix/store/ay0pih1msjhs361427vagmhwr76j3wqa-dmenu-0.3.1.1.drv' failed
```
### Steps to reproduce

Run `nix-shell -p haskellPackages.dmenu`

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.75, NixOS, 18.09.1436.a7fd4310c0c (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.1436.a7fd4310c0c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51351
