From: "codygman" <codygman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Haskell Package beam-core is broken
Date: Wed, 25 Mar 2020 21:45:30 +0000
Message-ID: <83380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83380
X-GitHub-Login: codygman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
```
[cody@nixos:~$ nix-shell -p '(haskellPackages.ghcWithPackages (p: [p.beam-core]))'
these derivations will be built:
  /nix/store/fcqfjnbf695rqv1k6q870cmcnckvh2pp-beam-core-0.8.0.0.drv
  /nix/store/hlj38hvvmzll9787lgdnr9rw99zpwcj1-ghc-8.8.3-with-packages.drv
building '/nix/store/fcqfjnbf695rqv1k6q870cmcnckvh2pp-beam-core-0.8.0.0.drv'...
setupCompilerEnvironmentPhase
Build with /nix/store/jd57710zy096m0b1g3rd41wj10ajw7c5-ghc-8.8.3.
unpacking sources
unpacking source archive /nix/store/mm1v409lvbpf3mr1nb453k08pwm4f796-beam-core-0.8.0.0.tar.gz
source root is beam-core-0.8.0.0
setting SOURCE_DATE_EPOCH to timestamp 1552935572 of file beam-core-0.8.0.0/Database/Beam/Backend/SQL/Row.hs
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/build/setup-package.conf.d -j4 -threaded
[1 of 1] Compiling Main             ( Setup.hs, /build/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/x7s1j53k5ik1hb4hrbc1n9myv8sz3qd5-beam-core-0.8.0.0 --libdir=$prefix/lib/$compiler --libsubdir=$abi/$libname --docdir=/nix/store/lzwf61jq1lwgfvbdwzia2xwxk9h3phmi-beam-core-0.8.0.0-doc/share/doc/beam-core-0.8.0.0 --with-gcc=gcc --package-db=/build/package.conf.d --ghc-option=-j4 --disable-split-objs --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --ghc-option=-split-sections --extra-lib-dirs=/nix/store/49x12wk4l8c0lh97crvwhjbzfxrq1fa2-ncurses-6.2/lib --extra-lib-dirs=/nix/store/hfs34n1yww7ba1m8gbrwrwh6v1y269m6-libffi-3.3/lib --extra-lib-dirs=/nix/store/l9nfr0znv7qibrapym32qj7dxmynfh84-gmp-6.2.0/lib
Using Parsec parser
Configuring beam-core-0.8.0.0...
CallStack (from HasCallStack):
  die', called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:1022:20 in Cabal-3.0.1.0:Distribution.Simple.Configure
  configureFinalizedPackage, called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:475:12 in Cabal-3.0.1.0:Distribution.Simple.Configure
  configure, called at libraries/Cabal/Cabal/Distribution/Simple.hs:625:20 in Cabal-3.0.1.0:Distribution.Simple
  confHook, called at libraries/Cabal/Cabal/Distribution/Simple/UserHooks.hs:65:5 in Cabal-3.0.1.0:Distribution.Simple.UserHooks
  configureAction, called at libraries/Cabal/Cabal/Distribution/Simple.hs:180:19 in Cabal-3.0.1.0:Distribution.Simple
  defaultMainHelper, called at libraries/Cabal/Cabal/Distribution/Simple.hs:116:27 in Cabal-3.0.1.0:Distribution.Simple
  defaultMain, called at Setup.hs:2:8 in main:Main
Setup: Encountered missing or private dependencies:
hashable >=1.1 && <1.3, vector-sized >=0.5 && <1.3

builder for '/nix/store/fcqfjnbf695rqv1k6q870cmcnckvh2pp-beam-core-0.8.0.0.drv' failed with exit code 1
cannot build derivation '/nix/store/hlj38hvvmzll9787lgdnr9rw99zpwcj1-ghc-8.8.3-with-packages.drv': 1 dependencies couldn't be built
error: build of '/nix/store/hlj38hvvmzll9787lgdnr9rw99zpwcj1-ghc-8.8.3-with-packages.drv' failed
```
**To Reproduce**
Steps to reproduce the behavior:
```
nix-shell -p '(haskellPackages.ghcWithPackages (p: [p.beam-core]))'
```
**Expected behavior**
Landing in a nix shell after successfully building beam-core.

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.5.9, NixOS, 20.09pre217537.d96bd3394b7 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(root): `"nixos-20.09pre217537.d96bd3394b7"`
 - channels(cody): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/83380
