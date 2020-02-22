From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hakyll-contrib-hyphenation: jailbreak
Date: Sat, 22 Feb 2020 00:58:31 +0000
Message-ID: <80397.c589897336@nixpkgs.nixlore.dev>
In-Reply-To: <80397@nixpkgs.nixlore.dev>
References: <80397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80397#issuecomment-589897336
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@erictapen Unfortunately, with the update to LTS-15 in https://github.com/NixOS/nixpkgs/pull/79819, it appears that hakyll itself no longer compiles:
```console
$ nix-build -A haskellPackages.hakyll-contrib-hyphenation
these derivations will be built:
  /nix/store/ik6y09v9clpsbx2gycvmh8jyhd1cwm97-hakyll-4.13.0.1.drv
  /nix/store/24818kkzgv5zzfslk4g7h3p6fg3zl8h8-hakyll-contrib-hyphenation-0.1.0.3.drv
building '/nix/store/ik6y09v9clpsbx2gycvmh8jyhd1cwm97-hakyll-4.13.0.1.drv'...
setupCompilerEnvironmentPhase
Build with /nix/store/4azq68l84647ldzgb3626id89niaxmr3-ghc-8.8.2.
unpacking sources
unpacking source archive /nix/store/0avfsx2x9w4br7pgq5qk485yp3sdkncg-hakyll-4.13.0.1.tar.gz
source root is hakyll-4.13.0.1
setting SOURCE_DATE_EPOCH to timestamp 1568767371 of file hakyll-4.13.0.1/CHANGELOG.md
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/build/setup-package.conf.d -j4 -threaded
[1 of 1] Compiling Main             ( Setup.hs, /build/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/qx6ad8nclad2jb0hz6b0zdr2axzhza91-hakyll-4.13.0.1 --libdir=$prefix/lib/$compiler --libsubdir=$abi/$libname --datadir=/nix/store/h9cajgzz23g9ybvgpwvsp8sc869pp5qz-hakyll-4.13.0.1-data/share/ghc-8.8.2 --docdir=/nix/store/4a36f617f21bfk3yh20yyr3gzmra9qil-hakyll-4.13.0.1-doc/share/doc/hakyll-4.13.0.1 --with-gcc=gcc --package-db=/build/package.conf.d --ghc-option=-j4 --disable-split-objs --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --ghc-option=-split-sections --extra-lib-dirs=/nix/store/7yjv8l75a8b1x3vmmnbsdwd5b0gzngga-ncurses-6.1-20190112/lib --extra-lib-dirs=/nix/store/phwyg24nm8z4r91iyrhmdfljxpw1ihd5-libffi-3.3/lib --extra-lib-dirs=/nix/store/r05vk4zq34sps98izq4v4n9h7m1a6wgx-gmp-6.2.0/lib
Using Parsec parser
Configuring hakyll-4.13.0.1...
CallStack (from HasCallStack):
  die', called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:1022:20 in Cabal-3.0.1.0:Distribution.Simple.Configure
  configureFinalizedPackage, called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:475:12 in Cabal-3.0.1.0:Distribution.Simple.Configure
  configure, called at libraries/Cabal/Cabal/Distribution/Simple.hs:625:20 in Cabal-3.0.1.0:Distribution.Simple
  confHook, called at libraries/Cabal/Cabal/Distribution/Simple/UserHooks.hs:65:5 in Cabal-3.0.1.0:Distribution.Simple.UserHooks
  configureAction, called at libraries/Cabal/Cabal/Distribution/Simple.hs:180:19 in Cabal-3.0.1.0:Distribution.Simple
  defaultMainHelper, called at libraries/Cabal/Cabal/Distribution/Simple.hs:116:27 in Cabal-3.0.1.0:Distribution.Simple
  defaultMain, called at Setup.hs:2:8 in main:Main
Setup: Encountered missing or private dependencies:
optparse-applicative >=0.12 && <0.15,
regex-tdfa >=1.1 && <1.3,
template-haskell ==2.14.*

builder for '/nix/store/ik6y09v9clpsbx2gycvmh8jyhd1cwm97-hakyll-4.13.0.1.drv' failed with exit code 1
```
Would you be willing to fix the `hakyll` build as well?

Sorry to keep dragging on this PR.

> This needs to be backported to release-20.03. Should I create a separate PR for that?

peti is planning on backporting this bump to LTS-15 to 20.03, so as long as this PR gets merged before then, you shouldn't need to explicitly backport it.
