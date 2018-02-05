From: "srid" <srid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gitit is broken
Date: Mon, 05 Feb 2018 17:04:41 +0000
Message-ID: <32377.c363150253@nixpkgs.nixlore.dev>
In-Reply-To: <32377@nixpkgs.nixlore.dev>
References: <32377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32377#issuecomment-363150253
X-GitHub-Login: srid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On nixos-unstable:
```
stow -v 1 bash git emacs xmonad
sudo nixos-rebuild switch
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/4s1gq96q2ghanh81aqgndy917qn0dhv8-filestore-0.6.3.1.drv
  /nix/store/2bn212xzz4j00pqmjlrf67v9jfn189qq-gitit-0.12.2.1.drv
  /nix/store/2kzyyylqzb65x8kv9zhz6d2z5cxcsg2z-ghc-8.2.2-with-packages.drv
  /nix/store/dlvpfy3sjn3g9xq7d9xh0cizgmbwplxd-unit-script.drv
  /nix/store/wsxprvv1d3azwi5kanxwpgp3azinmdmh-gitit.conf.drv
  /nix/store/wmpr73ccdvcx9hm5ijs5i8l0ck1i6w86-gitit.drv
  /nix/store/ag2ksn71wiwcxfbfxrg0iz4sp5fmj0bg-unit-gitit.service.drv
  /nix/store/jniqibh5afbhvgdrggzjl545y2p38ixd-system-units.drv
  /nix/store/d6k7i6yfsykmgl5zxikb6d1kzhlii3va-etc.drv
  /nix/store/p4bi87xcmvv14v1lmkyyiy2p61ixsb20-nixos-system-thebeast-18.03pre126729.2e4aded3669.drv
building path(s) ‘/nix/store/grfazm87g40g0yc0yavyh2xqrar19qca-filestore-0.6.3.1-doc’, ‘/nix/store/gwrah383nfx1f1zca98h976ml9ygilwh-filestore-0.6.3.1’, ‘/nix/store/pk3giwjg0jqzcvrhjlx04q89d7cj71z4-filestore-0.6.3.1-data’
setupCompilerEnvironmentPhase
Build with /nix/store/75hyhwqmh2zh2wflffn1qgrrhy5nl8vg-ghc-8.2.2.
unpacking sources
unpacking source archive /nix/store/q24vyrh3r28pdvih0d0vzhcs5q28ib8c-filestore-0.6.3.1.tar.gz
source root is filestore-0.6.3.1
setting SOURCE_DATE_EPOCH to timestamp 1487026898 of file filestore-0.6.3.1/CHANGES
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/tmp/nix-build-filestore-0.6.3.1.drv-0/package.conf.d -j1 -threaded
[1 of 1] Compiling Main             ( Setup.lhs, /tmp/nix-build-filestore-0.6.3.1.drv-0/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/gwrah383nfx1f1zca98h976ml9ygilwh-filestore-0.6.3.1 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --datadir=/nix/store/pk3giwjg0jqzcvrhjlx04q89d7cj71z4-filestore-0.6.3.1-data/share/ghc-8.2.2 --docdir=/nix/store/grfazm87g40g0yc0yavyh2xqrar19qca-filestore-0.6.3.1-doc/share/doc --with-gcc=gcc --package-db=/tmp/nix-build-filestore-0.6.3.1.drv-0/package.conf.d --ghc-option=-optl=-Wl,-rpath=/nix/store/gwrah383nfx1f1zca98h976ml9ygilwh-filestore-0.6.3.1/lib/ghc-8.2.2/filestore-0.6.3.1 --ghc-option=-j1 --disable-split-objs --disable-library-profiling --disable-profiling --enable-shared --disable-coverage --enable-library-vanilla --enable-executable-dynamic --disable-tests --ghc-option=-split-sections --extra-lib-dirs=/nix/store/hk3s7q3486lkkipv291m7y498q6rj0pp-ncurses-6.0-20171125/lib --extra-lib-dirs=/nix/store/83abj589v6z6qak2rxlb9vvynnfvnrzg-gmp-6.1.2/lib --extra-lib-dirs=/nix/store/hk3s7q3486lkkipv291m7y498q6rj0pp-ncurses-6.0-20171125/lib
Configuring filestore-0.6.3.1...
CallStack (from HasCallStack):
  die', called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:948:20 in Cabal-2.0.1.0:Distribution.Simple.Configure
  configureFinalizedPackage, called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:470:12 in Cabal-2.0.1.0:Distribution.Simple.Configure
  configure, called at libraries/Cabal/Cabal/Distribution/Simple.hs:570:20 in Cabal-2.0.1.0:Distribution.Simple
  confHook, called at libraries/Cabal/Cabal/Distribution/Simple/UserHooks.hs:67:5 in Cabal-2.0.1.0:Distribution.Simple.UserHooks
  configureAction, called at libraries/Cabal/Cabal/Distribution/Simple.hs:174:19 in Cabal-2.0.1.0:Distribution.Simple
  defaultMainHelper, called at libraries/Cabal/Cabal/Distribution/Simple.hs:119:27 in Cabal-2.0.1.0:Distribution.Simple
  defaultMain, called at Setup.lhs:3:10 in main:Main
Setup: Encountered missing dependencies:
process >=1.0 && <1.5, time >=1.1 && <1.7
builder for ‘/nix/store/4s1gq96q2ghanh81aqgndy917qn0dhv8-filestore-0.6.3.1.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/2kzyyylqzb65x8kv9zhz6d2z5cxcsg2z-ghc-8.2.2-with-packages.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/2bn212xzz4j00pqmjlrf67v9jfn189qq-gitit-0.12.2.1.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/wmpr73ccdvcx9hm5ijs5i8l0ck1i6w86-gitit.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/dlvpfy3sjn3g9xq7d9xh0cizgmbwplxd-unit-script.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/ag2ksn71wiwcxfbfxrg0iz4sp5fmj0bg-unit-gitit.service.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/jniqibh5afbhvgdrggzjl545y2p38ixd-system-units.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/d6k7i6yfsykmgl5zxikb6d1kzhlii3va-etc.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/p4bi87xcmvv14v1lmkyyiy2p61ixsb20-nixos-system-thebeast-18.03pre126729.2e4aded3669.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/p4bi87xcmvv14v1lmkyyiy2p61ixsb20-nixos-system-thebeast-18.03pre126729.2e4aded3669.drv’ failed
make: *** [Makefile:5: nix-switch] Error 100
```
