From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: liquidhaskell-cabal doesn't build
Date: Sat, 29 Sep 2018 19:46:27 +0000
Message-ID: <47536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47536
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-env -iA nixos.haskellPackages.liquidhaskell-cabal
installing 'liquidhaskell-cabal-0.1.1.0'
these derivations will be built:
  /nix/store/ph75kjblhqayywcnmlq8wkz85hssdqn0-liquidhaskell-cabal-0.1.1.0.drv
building '/nix/store/ph75kjblhqayywcnmlq8wkz85hssdqn0-liquidhaskell-cabal-0.1.1.0.drv'...
setupCompilerEnvironmentPhase
Build with /nix/store/5z8gx1bjw5s0q96n191k0a8caqr4r580-ghc-8.4.3.
ignoring (possibly broken) abi-depends field for packages
unpacking sources
unpacking source archive /nix/store/8ifd056kyfkgdslmin4wf7z9jfgvsxaw-liquidhaskell-cabal-0.1.1.0.tar.gz
source root is liquidhaskell-cabal-0.1.1.0
setting SOURCE_DATE_EPOCH to timestamp 1462662619 of file liquidhaskell-cabal-0.1.1.0/src/LiquidHaskell/Cabal.hs
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/build/setup-package.conf.d -j1 -threaded
[1 of 1] Compiling Main             ( Setup.hs, /build/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/vsfgcr0y319cjn69vpxp0b8342xwyc0y-liquidhaskell-cabal-0.1.1.0 --libdir=$prefix/lib/$compiler --libsubdir=$abi/$libname --docdir=/nix/store/lihnm95imjbs8jpfi83nmb4chpq5nrmv-liquidhaskell-cabal-0.1.1.0-doc/share/doc/liquidhaskell-cabal-0.1.1.0 --with-gcc=gcc --package-db=/build/package.conf.d --ghc-option=-j1 --disable-split-objs --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --enable-library-for-ghci --ghc-option=-split-sections --extra-lib-dirs=/nix/store/s2n99784krxl91mfw3cnn9ylbb5fjvkx-ncurses-6.1/lib --extra-lib-dirs=/nix/store/rxaclc3vhxbzgfllv7601i85z854h48a-gmp-6.1.2/lib
Using Parsec parser
Configuring liquidhaskell-cabal-0.1.1.0...
CallStack (from HasCallStack):
  die', called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:958:20 in Cabal-2.2.0.1:Distribution.Simple.Configure
  configureFinalizedPackage, called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:462:12 in Cabal-2.2.0.1:Distribution.Simple.Configure
  configure, called at libraries/Cabal/Cabal/Distribution/Simple.hs:596:20 in Cabal-2.2.0.1:Distribution.Simple
  confHook, called at libraries/Cabal/Cabal/Distribution/Simple/UserHooks.hs:67:5 in Cabal-2.2.0.1:Distribution.Simple.UserHooks
  configureAction, called at libraries/Cabal/Cabal/Distribution/Simple.hs:178:19 in Cabal-2.2.0.1:Distribution.Simple
  defaultMainHelper, called at libraries/Cabal/Cabal/Distribution/Simple.hs:115:27 in Cabal-2.2.0.1:Distribution.Simple
  defaultMain, called at Setup.hs:2:8 in main:Main
Setup: Encountered missing dependencies:
Cabal >=1.18 && <1.26

builder for '/nix/store/ph75kjblhqayywcnmlq8wkz85hssdqn0-liquidhaskell-cabal-0.1.1.0.drv' failed with exit code 1
error: build of '/nix/store/ph75kjblhqayywcnmlq8wkz85hssdqn0-liquidhaskell-cabal-0.1.1.0.drv' failed
```
## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.71, NixOS, 19.03pre153158.7df10f388da (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.2`
 - channels(turion): `""`
 - channels(root): `"musnix, nixos-19.03pre153158.7df10f388da"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/47536
