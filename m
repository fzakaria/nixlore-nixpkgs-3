From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polysemy-plugin: fix build
Date: Tue, 31 Mar 2020 00:12:30 +0000
Message-ID: <83757.c606318879@nixpkgs.nixlore.dev>
In-Reply-To: <83757@nixpkgs.nixlore.dev>
References: <83757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83757#issuecomment-606318879
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mikesperber When trying to build `polysemy-plugin` on this branch, I get the following build failure:

```console
$ nix-build -A haskellPackages.polysemy-plugin --arg config '{allowBroken = true;}'
these derivations will be built:
  /nix/store/a9wnl65pksj4xli9z6mc9a3k4y38gifr-polysemy-plugin-0.2.5.0.drv
building '/nix/store/a9wnl65pksj4xli9z6mc9a3k4y38gifr-polysemy-plugin-0.2.5.0.drv'...
setupCompilerEnvironmentPhase
Build with /nix/store/dhnspmn5hc312lm46a98w4n1bz27bp40-ghc-8.8.3.
unpacking sources
unpacking source archive /nix/store/j8xpmj53gvxz1k7i04dqk0a9jq2565ng-polysemy-plugin-0.2.5.0.tar.gz
source root is polysemy-plugin-0.2.5.0
setting SOURCE_DATE_EPOCH to timestamp 1581682874 of file polysemy-plugin-0.2.5.0/test/VDQSpec.hs
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/build/setup-package.conf.d -j4 -threaded
[1 of 1] Compiling Main             ( Setup.hs, /build/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/3i318ghbzmjh6jljhjd2jwq2rw6l572s-polysemy-plugin-0.2.5.0 --libdir=$prefix/lib/$compiler --libsubdir=$abi/$libname --docdir=/nix/store/75canmpmxy208kqyqgvl68diqy96lskr-polysemy-plugin-0.2.5.0-doc/share/doc/polysemy-plugin-0.2.5.0 --with-gcc=gcc --package-db=/build/package.conf.d --ghc-option=-j4 --disable-split-objs --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --ghc-option=-split-sections --extra-lib-dirs=/nix/store/49x12wk4l8c0lh97crvwhjbzfxrq1fa2-ncurses-6.2/lib --extra-lib-dirs=/nix/store/hfs34n1yww7ba1m8gbrwrwh6v1y269m6-libffi-3.3/lib --extra-lib-dirs=/nix/store/l9nfr0znv7qibrapym32qj7dxmynfh84-gmp-6.2.0/lib --extra-lib-dirs=/nix/store/dhnspmn5hc312lm46a98w4n1bz27bp40-ghc-8.8.3/lib
Using Parsec parser
Configuring polysemy-plugin-0.2.5.0...
CallStack (from HasCallStack):
  die', called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:1022:20 in Cabal-3.0.1.0:Distribution.Simple.Configure
  configureFinalizedPackage, called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:475:12 in Cabal-3.0.1.0:Distribution.Simple.Configure
  configure, called at libraries/Cabal/Cabal/Distribution/Simple.hs:625:20 in Cabal-3.0.1.0:Distribution.Simple
  confHook, called at libraries/Cabal/Cabal/Distribution/Simple/UserHooks.hs:65:5 in Cabal-3.0.1.0:Distribution.Simple.UserHooks
  confHook, called at libraries/Cabal/Cabal/Distribution/Simple/UserHooks.hs:65:5 in Cabal-3.0.1.0:Distribution.Simple.UserHooks
  configureAction, called at libraries/Cabal/Cabal/Distribution/Simple.hs:180:19 in Cabal-3.0.1.0:Distribution.Simple
  defaultMainHelper, called at libraries/Cabal/Cabal/Distribution/Simple.hs:125:42 in Cabal-3.0.1.0:Distribution.Simple
  defaultMainWithHooks, called at src/Distribution/Extra/Doctest.hs:170:27 in cabal-doctest-1.0.8-2wQRz9ec1yB5lMDRmEgBWB:Distribution.Extra.Doctest
Setup: Encountered missing or private dependencies:
polysemy >=1.3.0.0

builder for '/nix/store/a9wnl65pksj4xli9z6mc9a3k4y38gifr-polysemy-plugin-0.2.5.0.drv' failed with exit code 1
```

It looks like you'll also have to update the version of polysemy that polysemy-plugin is using?

Again, if you want to get `polysemy-plugin` into stackage, you generally won't have to fix these types of error in nixpkgs in the future.
