From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: overriding cabal in ghc
Date: Fri, 30 Aug 2019 12:06:53 +0000
Message-ID: <67761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67761
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

commit 2e08ac73ca0098bf6dead801631c909d3a6b8e85
changed ghc 8.6.5 to use cabal 3. 
I wonder if there is way to revert that to cabal 2 via an override/overlay ?
haskell-ide-engine seems to have some problems with cabal 3.

I've tried changing the line in pkgs/development/haskell-modules/configuration-ghc-8.6.x.nix to
`  cabal-install = super.cabal-install.overrideScope (self: super: { Cabal = self.Cabal_2_4_1_0; });
`
but it triggers:
```
building '/nix/store/b945pczx14d1dbx97lb0i0rzfkpz2p6q-cabal-install-3.0.0.0.drv'...
setupCompilerEnvironmentPhase
Build with /nix/store/42ikjm2msdg8awxvlljr0h4lkldibdbb-ghc-8.6.5.
unpacking sources
unpacking source archive /nix/store/i7gd80q1dlf01hrlsdv5z9ngdajrzp8n-cabal-install-3.0.0.0.tar.gz
source root is cabal-install-3.0.0.0
setting SOURCE_DATE_EPOCH to timestamp 1000000000 of file cabal-install-3.0.0.0/tests/README.md
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/build/setup-package.conf.d -j4 -threaded
[1 of 1] Compiling Main             ( Setup.hs, /build/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/wq96d1iza4hawk1rzx153z285q304x6i-cabal-install-3.0.0.0 --libdir=$prefix/lib/$compiler --libsubdir=$abi/$libname --docdir=/nix/store/07dd0ajlnawhia9vwm01mryx5a0799dz-cabal-install-3.0.0.0-doc/share/doc/cabal-install-3.0.0.0 --with-gcc=gcc --package-db=/build/package.conf.d --ghc-option=-j4 --disable-split-objs --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --disable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --ghc-option=-split-sections --extra-lib-dirs=/nix/store/vwcrxiwxr294b7iargxcqbda0nr89vfn-ncurses-6.1-20190112/lib --extra-lib-dirs=/nix/store/8pivgdaciz2add2wv7ff13gbz0rijs3f-libffi-3.2.1/lib --extra-lib-dirs=/nix/store/yq9lngyw980m5xdavkzb275xp50nx4my-gmp-6.1.2/lib
Using Parsec parser
Configuring cabal-install-3.0.0.0...
CallStack (from HasCallStack):
  die', called at ./Distribution/Simple/Configure.hs:952:20 in Cabal-2.4.1.0-9MZFDeNrcJI10bcroa6pq8:Distribution.Simple.Configure
  configureFinalizedPackage, called at ./Distribution/Simple/Configure.hs:462:12 in Cabal-2.4.1.0-9MZFDeNrcJI10bcroa6pq8:Distribution.Simple.Configure
  configure, called at ./Distribution/Simple.hs:596:20 in Cabal-2.4.1.0-9MZFDeNrcJI10bcroa6pq8:Distribution.Simple
  confHook, called at ./Distribution/Simple/UserHooks.hs:67:5 in Cabal-2.4.1.0-9MZFDeNrcJI10bcroa6pq8:Distribution.Simple.UserHooks
  configureAction, called at ./Distribution/Simple.hs:178:19 in Cabal-2.4.1.0-9MZFDeNrcJI10bcroa6pq8:Distribution.Simple
  defaultMainHelper, called at ./Distribution/Simple.hs:124:42 in Cabal-2.4.1.0-9MZFDeNrcJI10bcroa6pq8:Distribution.Simple
  defaultMainWithHooks, called at Setup.hs:42:8 in main:Main
Setup: Encountered missing dependencies:
Cabal ==3.0.*

note: keeping build directory '/tmp/nix-build-cabal-install-3.0.0.0.drv-1'
builder for '/nix/store/b945pczx14d1dbx97lb0i0rzfkpz2p6q-cabal-install-3.0.0.0.drv' failed with exit code 1
error: build of '/nix/store/b945pczx14d1dbx97lb0i0rzfkpz2p6q-cabal-install-3.0.0.0.drv' failed

```
A similar error happens if I remove the line instead of modifying it.

cc @peti

---
GitHub: https://github.com/NixOS/nixpkgs/issues/67761
