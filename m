From: "coot" <coot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Problem compiling polyparse-1.12 with ghc861
Date: Sun, 07 Oct 2018 11:45:38 +0000
Message-ID: <47999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47999
X-GitHub-Login: coot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When building a Haskell project with ghc861 that depends on polyparse, it fails to compile with an error:
```
nix-store --realise /nix/store/xvbrv3rd5pdbas73dy
25wijpx5fp6b2v-polyparse-1.12.drv
these derivations will be built:
  /nix/store/xvbrv3rd5pdbas73dy25wijpx5fp6b2v-polyparse-1.12.drv
building '/nix/store/xvbrv3rd5pdbas73dy25wijpx5fp6b2v-polyparse-1.12.drv'...
setupCompilerEnvironmentPhase
Build with /nix/store/s4f26aqrxvngdvl19q1yfy88lssn9ww0-ghc-8.6.1.
unpacking sources
unpacking source archive /nix/store/z1lp79l955mx2ksm4ggkbzf79apiz7dz-polyparse-1.12.tar.gz
source root is polyparse-1.12
setting SOURCE_DATE_EPOCH to timestamp 1460481033 of file polyparse-1.12/src/Text/ParserCombin
ators/Poly/Text.hs
patching sources
Replace Cabal file with edited version from http://hackage.haskell.org/package/polyparse-1.12/
revision/1.cabal.
compileBuildDriverPhase
setupCompileFlags: -package-db=/tmp/nix-build-polyparse-1.12.drv-0/setup-package.conf.d -j8 -t
hreaded
[1 of 1] Compiling Main             ( Setup.hs, /tmp/nix-build-polyparse-1.12.drv-0/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/lqnc02frl58h57hvnpjx4x2diz3ian4d-polyparse-1.12 
--libdir=$prefix/lib/$compiler --libsubdir=$abi/$libname --docdir=/nix/store/6q9p1x0svyw5i55xn
70ns335lz6niivp-polyparse-1.12-doc/share/doc/polyparse-1.12 --with-gcc=gcc --package-db=/tmp/n
ix-build-polyparse-1.12.drv-0/package.conf.d --ghc-option=-j8 --disable-split-objs --enable-li
brary-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --di
sable-coverage --enable-static --disable-executable-dynamic --enable-tests --enable-library-va
nilla --enable-library-for-ghci --ghc-option=-split-sections --extra-lib-dirs=/nix/store/s2n99
784krxl91mfw3cnn9ylbb5fjvkx-ncurses-6.1/lib --extra-lib-dirs=/nix/store/rxaclc3vhxbzgfllv7601i
85z854h48a-gmp-6.1.2/lib
Using Parsec parser
Configuring polyparse-1.12...
CallStack (from HasCallStack):
  die', called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:950:20 in Cabal-2.4.0
.1:Distribution.Simple.Configure
  configureFinalizedPackage, called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:
460:12 in Cabal-2.4.0.1:Distribution.Simple.Configure
  configure, called at libraries/Cabal/Cabal/Distribution/Simple.hs:596:20 in Cabal-2.4.0.1:Di
stribution.Simple
  confHook, called at libraries/Cabal/Cabal/Distribution/Simple/UserHooks.hs:67:5 in Cabal-2.4
.0.1:Distribution.Simple.UserHooks
  configureAction, called at libraries/Cabal/Cabal/Distribution/Simple.hs:178:19 in Cabal-2.4.
0.1:Distribution.Simple
  defaultMainHelper, called at libraries/Cabal/Cabal/Distribution/Simple.hs:115:27 in Cabal-2.
4.0.1:Distribution.Simple
  defaultMain, called at Setup.hs:2:8 in main:Main
Setup: Encountered missing dependencies:
base <4.12

builder for '/nix/store/xvbrv3rd5pdbas73dy25wijpx5fp6b2v-polyparse-1.12.drv' failed with exit 
code 1
```
When I unpacked the tarball, and compiled it with `cabal new-build` it went fine though.

### Steps to reproduce

`nix-store --realise /nix/store/xvbrv3rd5pdbas73dy25wijpx5fp6b2v-polyparse-1.12.drv`

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.65-gentoo-nvidia, Gentoo, noversion`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixpkgs-18.09pre148461.bf1b50cbc8f"`
 - channels(marcin): `"nixpkgs-19.03pre154584.c65da8b5111"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/47999
