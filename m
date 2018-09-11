From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell lib: add --enable-benchmarks in doBenchmark
Date: Tue, 11 Sep 2018 15:15:20 +0000
Message-ID: <46512.rc216708206@nixpkgs.nixlore.dev>
In-Reply-To: <46512.rc216611628@nixpkgs.nixlore.dev>
References: <46512@nixpkgs.nixlore.dev> <46512.rc216611628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46512#discussion_r216708206
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/lib.nix b/pkgs/development/haskell-modules/lib.nix
> @@ -106,11 +106,11 @@ rec {
>    /* doBenchmark enables dependency checking, compilation and execution
>       for benchmarks listed in the package description file.
>     */
> -  doBenchmark = drv: overrideCabal drv (drv: { doBenchmark = true; });
> +  doBenchmark = drv: appendConfigureFlag (overrideCabal drv (drv: { doBenchmark = true; })) "--enable-benchmarks";

Yes you're right. Do note that `doCheck` has the same kind of issue:
```
$ nix-build -E 'let pkgs = import <nixpkgs> {}; in with pkgs.haskell.lib; dontCheck (appendConfigureFlag pkgs.haskellPackages.scientific "--enable-tests")'
these derivations will be built:
  /nix/store/cq07i85kxsxkgayrzg2rcipnd4qr4qm6-scientific-0.3.5.2.drv
building '/nix/store/cq07i85kxsxkgayrzg2rcipnd4qr4qm6-scientific-0.3.5.2.drv'...
setupCompilerEnvironmentPhase
Build with /nix/store/3v8p0pvcplr3bfvrnh4fyqrqk2ddyl6f-ghc-8.2.2.
ignoring (possibly broken) abi-depends field for packages
unpacking sources
unpacking source archive /nix/store/cwcqnj4h1fcjnl01igxsxf7sr0dq4c2m-scientific-0.3.5.2.tar.gz
source root is scientific-0.3.5.2
setting SOURCE_DATE_EPOCH to timestamp 1504095418 of file scientific-0.3.5.2/test/test.hs
patching sources
Replace Cabal file with edited version from http://hackage.haskell.org/package/scientific-0.3.5.2/revision/5.cabal.
compileBuildDriverPhase
setupCompileFlags: -package-db=/tmp/nix-build-scientific-0.3.5.2.drv-0/package.conf.d -j8 -threaded
[1 of 1] Compiling Main             ( Setup.hs, /tmp/nix-build-scientific-0.3.5.2.drv-0/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/9yyq4xqh379bc6i9rr3jw8kp7ll1mwz8-scientific-0.3.5.2 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --docdir=/nix/store/fj6ijj02hflkbjgh7s2vw23wpx7vvvpl-scientific-0.3.5.2-doc/share/doc --with-gcc=gcc --package-db=/tmp/nix-build-scientific-0.3.5.2.drv-0/package.conf.d --ghc-option=-optl=-Wl,-rpath=/nix/store/9yyq4xqh379bc6i9rr3jw8kp7ll1mwz8-scientific-0.3.5.2/lib/ghc-8.2.2/scientific-0.3.5.2 --ghc-option=-j8 --disable-split-objs --disable-library-profiling --disable-profiling --enable-shared --disable-coverage --enable-library-vanilla --enable-executable-dynamic --disable-tests --ghc-option=-split-sections --enable-tests --extra-lib-dirs=/nix/store/069g827lh3hrhp4vkcq3rsh5jh65pm3l-ncurses-6.0-20171125/lib --extra-lib-dirs=/nix/store/8qfd8gx0j3yzamkrbrfz5kc00h4cqd1q-gmp-6.1.2/lib --extra-lib-dirs=/nix/store/069g827lh3hrhp4vkcq3rsh5jh65pm3l-ncurses-6.0-20171125/lib
Configuring scientific-0.3.5.2...
CallStack (from HasCallStack):
  die', called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:948:20 in Cabal-2.0.1.0:Distribution.Simple.Configure
  configureFinalizedPackage, called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:470:12 in Cabal-2.0.1.0:Distribution.Simple.Configure
  configure, called at libraries/Cabal/Cabal/Distribution/Simple.hs:570:20 in Cabal-2.0.1.0:Distribution.Simple
  confHook, called at libraries/Cabal/Cabal/Distribution/Simple/UserHooks.hs:67:5 in Cabal-2.0.1.0:Distribution.Simple.UserHooks
  configureAction, called at libraries/Cabal/Cabal/Distribution/Simple.hs:174:19 in Cabal-2.0.1.0:Distribution.Simple
  defaultMainHelper, called at libraries/Cabal/Cabal/Distribution/Simple.hs:119:27 in Cabal-2.0.1.0:Distribution.Simple
  defaultMain, called at Setup.hs:2:8 in main:Main
Setup: Encountered missing dependencies:
QuickCheck >=2.5 && <2.12,
smallcheck >=1.0 && <1.2,
tasty >=0.5 && <1.1,
tasty-ant-xml >=1.0 && <1.2,
tasty-hunit >=0.8 && <0.11,
tasty-quickcheck >=0.8 && <0.10,
tasty-smallcheck >=0.2 && <0.9
builder for '/nix/store/cq07i85kxsxkgayrzg2rcipnd4qr4qm6-scientific-0.3.5.2.drv' failed with exit code 1
error: build of '/nix/store/cq07i85kxsxkgayrzg2rcipnd4qr4qm6-scientific-0.3.5.2.drv' failed
```
Do you think this is an issue in practice?

I do think it's important that we treat `doCheck` and `doBenchmarks` in the same way.
