From: "tylercecil" <tylercecil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pandoc-2.9.1.1 build failing on nixpkgs-unstable
Date: Fri, 17 Jan 2020 05:17:56 +0000
Message-ID: <77869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77869
X-GitHub-Login: tylercecil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
With nixpkgs-unstable, compiling pandoc-2.9.1.1 (not 2.7.3) fails with missing dependencies.

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-channel --add https://nixos.org/channels/nixpkgs-unstable`
2. `nix-env -iA nixpkgs.haskellPackages.pandoc_2_9_1_1`

What I get:
```
[1 of 1] Compiling Main             ( Setup.hs, /build/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/ynkpj5bymicfy3lcgbkdga7i65729hcz-pandoc-2.9.1.1 --libdir=$prefix/lib/$compiler --libsubdir=$abi/$libname --datadir=/nix/store/grvwrv73dxfgn0ydrzk3pg7jw5ys1110-pandoc-2.9.1.1-data/share/ghc-8.6.5 --docdir=/nix/store/srpsaa16aawaww0bldk5yy2xryn2ilhn-pandoc-2.9.1.1-doc/share/doc/pandoc-2.9.1.1 --with-gcc=gcc --package-db=/build/package.conf.d --ghc-option=-j1 --disable-split-objs --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --ghc-option=-split-sections -fhttps -f-trypandoc --extra-lib-dirs=/nix/store/axz48r922883wzpn3gpcg6lfmc4lxmz1-ncurses-6.1-20190112/lib --extra-lib-dirs=/nix/store/xcsv3hl6q072i63msbfjawsj3m56hq75-libffi-3.3/lib --extra-lib-dirs=/nix/store/2ag15c55hn2kk190qck2ghqd1zcapi8k-gmp-6.1.2/lib
Using Parsec parser
Configuring pandoc-2.9.1.1...
CallStack (from HasCallStack):
  die', called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:950:20 in Cabal-2.4.0.1:Distribution.Simple.Configure
  configureFinalizedPackage, called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:460:12 in Cabal-2.4.0.1:Distribution.Simple.Configure
  configure, called at libraries/Cabal/Cabal/Distribution/Simple.hs:596:20 in Cabal-2.4.0.1:Distribution.Simple
  confHook, called at libraries/Cabal/Cabal/Distribution/Simple/UserHooks.hs:67:5 in Cabal-2.4.0.1:Distribution.Simple.UserHooks
  configureAction, called at libraries/Cabal/Cabal/Distribution/Simple.hs:178:19 in Cabal-2.4.0.1:Distribution.Simple
  defaultMainHelper, called at libraries/Cabal/Cabal/Distribution/Simple.hs:115:27 in Cabal-2.4.0.1:Distribution.Simple
  defaultMain, called at Setup.hs:2:8 in main:Main
Setup: Encountered missing dependencies:
HsYAML ==0.2.*,
doctemplates ==0.8.*,
haddock-library ==1.8.*,
pandoc-types ==1.20.*,
skylighting >=0.8.3 && <0.9,
skylighting-core >=0.8.3 && <0.9,
texmath ==0.12.*

builder for '/nix/store/wlzi2g8j5mriqs5n9zkvzc8rxjhw4143-pandoc-2.9.1.1.drv' failed with exit code 1
error: build of '/nix/store/wlzi2g8j5mriqs5n9zkvzc8rxjhw4143-pandoc-2.9.1.1.drv' failed
```
**Expected behavior**
pandoc builds and installs into environment.

**Additional context**
I am new to Nix, and may be crazy.

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.118, NixOS, 18.09.2574.a7e559a5504 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.2574.a7e559a5504"`
 - channels(tyler): `"nixpkgs-20.03pre209270.8da81465c19"`
 - nixpkgs: `/home/tyler/.nix-defexpr/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - pandoc_2_9_1_1
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/77869
