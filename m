From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.web-browser-in-haskell needs webkit
Date: Fri, 22 Oct 2021 01:45:53 +0000
Message-ID: <51857.c949189863@nixpkgs.nixlore.dev>
In-Reply-To: <51857@nixpkgs.nixlore.dev>
References: <51857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51857#issuecomment-949189863
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

today the `webkit` dependency fails to build (but isn't marked broken):
```
building '/nix/store/7g752svpx967rizj54pnrflsjfik229p-webkit-0.14.2.1.drv'...
setupCompilerEnvironmentPhase
Build with /nix/store/673ic4dsw35wmqwq59z821l67fjfix8w-ghc-8.10.7.
unpacking sources
unpacking source archive /nix/store/a369qi8yaxx5jl81pfg89i7m5xsqynab-webkit-0.14.2.1.tar.gz
source root is webkit-0.14.2.1
setting SOURCE_DATE_EPOCH to timestamp 1477790107 of file webkit-0.14.2.1/webkit.cabal
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/build/setup-package.conf.d -j4 +RTS -A64M -RTS -threaded -rtsopts
[1 of 1] Compiling Main             ( Setup.hs, /build/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/ivvqn78f7wk5ya2pmplmv3hc4v8b7abv-webkit-0.14.2.1 --libdir=$prefix/lib/$compiler --libsubdir=$abi/$libname --datadir=/nix/store/s8ii9yv9sjv1m1w0gdikvnmfbhwgbjjv-webkit-0.14.2.1-data/share/ghc-8.10.7 --docdir=/nix/store/4wbcm4mbp7gv00mkslgn3833mw57zkjh-webkit-0.14.2.1-doc/share/doc/webkit-0.14.2.1 --with-gcc=gcc --package-db=/build/package.conf.d --ghc-options=-j4 +RTS -A64M -RTS --disable-split-objs --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --ghc-option=-split-sections --extra-lib-dirs=/nix/store/jzjqfff4cldlm2wpld313a2s1v6r3ycb-ncurses-6.2/lib --extra-lib-dirs=/nix/store/2z8hacx9dphisbf7syd9hvkiw4578r23-libffi-3.4.2/lib --extra-lib-dirs=/nix/store/cwpvavf3z4dyrxmgm8jayadfr1ra8fkp-gmp-6.2.1/lib
Using Parsec parser
Configuring webkit-0.14.2.1...
CallStack (from HasCallStack):
  $, called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:1024:20 in Cabal-3.2.1.0:Distribution.Simple.Configure
  configureFinalizedPackage, called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:477:12 in Cabal-3.2.1.0:Distribution.Simple.Configure
  configure, called at libraries/Cabal/Cabal/Distribution/Simple.hs:625:20 in Cabal-3.2.1.0:Distribution.Simple
  confHook, called at libraries/Cabal/Cabal/Distribution/Simple/UserHooks.hs:65:5 in Cabal-3.2.1.0:Distribution.Simple.UserHooks
  confHook, called at libraries/Cabal/Cabal/Distribution/Simple/UserHooks.hs:65:5 in Cabal-3.2.1.0:Distribution.Simple.UserHooks
  configureAction, called at libraries/Cabal/Cabal/Distribution/Simple.hs:180:19 in Cabal-3.2.1.0:Distribution.Simple
  defaultMainHelper, called at libraries/Cabal/Cabal/Distribution/Simple.hs:125:42 in Cabal-3.2.1.0:Distribution.Simple
  defaultMainWithHooks, called at Setup.hs:11:3 in main:Main
Setup: Encountered missing or private dependencies:
gtk >=0.13.0.0 && <0.15
```
