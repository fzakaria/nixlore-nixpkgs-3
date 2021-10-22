From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.adb (Android Debug Bridge) fails to build
Date: Fri, 22 Oct 2021 01:27:47 +0000
Message-ID: <45037.c949170231@nixpkgs.nixlore.dev>
In-Reply-To: <45037@nixpkgs.nixlore.dev>
References: <45037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45037#issuecomment-949170231
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

package is broken today for depending on ghc <8.4
```
building '/nix/store/zxig43r2wfg7vrq4q0l4smdw3s1j0dzp-adb-0.1.0.1.drv'...
setupCompilerEnvironmentPhase
Build with /nix/store/673ic4dsw35wmqwq59z821l67fjfix8w-ghc-8.10.7.
unpacking sources
unpacking source archive /nix/store/jnxnxd84yjpq73aigqqlj74xp0vcf6p2-adb-0.1.0.1.tar.gz
source root is adb-0.1.0.1
setting SOURCE_DATE_EPOCH to timestamp 1526953419 of file adb-0.1.0.1/Setup.hs
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/build/setup-package.conf.d -j4 +RTS -A64M -RTS -threaded -rtsopts
[1 of 1] Compiling Main             ( Setup.hs, /build/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/hgad3mgjnr9bd25s4q52mp6wfspapzqn-adb-0.1.0.1 --libdir=$prefix/lib/$compiler --libsubdir=$abi/$libname --docdir=/nix/store/aa3v76xvi27lmc3ragwx3b5hs5b47a20-adb-0.1.0.1-doc/share/doc/adb-0.1.0.1 --with-gcc=gcc --package-db=/build/package.conf.d --ghc-options=-j4 +RTS -A64M -RTS --disable-split-objs --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --ghc-option=-split-sections --extra-lib-dirs=/nix/store/jzjqfff4cldlm2wpld313a2s1v6r3ycb-ncurses-6.2/lib --extra-lib-dirs=/nix/store/2z8hacx9dphisbf7syd9hvkiw4578r23-libffi-3.4.2/lib --extra-lib-dirs=/nix/store/cwpvavf3z4dyrxmgm8jayadfr1ra8fkp-gmp-6.2.1/lib
Using Parsec parser
Configuring adb-0.1.0.1...
CallStack (from HasCallStack):
  $, called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:1024:20 in Cabal-3.2.1.0:Distribution.Simple.Configure
  configureFinalizedPackage, called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:477:12 in Cabal-3.2.1.0:Distribution.Simple.Configure
  configure, called at libraries/Cabal/Cabal/Distribution/Simple.hs:625:20 in Cabal-3.2.1.0:Distribution.Simple
  confHook, called at libraries/Cabal/Cabal/Distribution/Simple/UserHooks.hs:65:5 in Cabal-3.2.1.0:Distribution.Simple.UserHooks
  configureAction, called at libraries/Cabal/Cabal/Distribution/Simple.hs:180:19 in Cabal-3.2.1.0:Distribution.Simple
  defaultMainHelper, called at libraries/Cabal/Cabal/Distribution/Simple.hs:116:27 in Cabal-3.2.1.0:Distribution.Simple
  defaultMain, called at Setup.hs:2:8 in main:Main
Setup: Encountered missing or private dependencies:
base >=4.6 && <4.11
```
