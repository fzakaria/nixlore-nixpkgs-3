From: "benjaminweb" <benjaminweb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: time-parsers 0.1.2.0 broken
Date: Thu, 02 May 2019 12:59:39 +0000
Message-ID: <60761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60761
X-GitHub-Login: benjaminweb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
# nix-build
these derivations will be built:
  /nix/store/k35w5kga92v181n2z6fsxfinz7k387yk-time-parsers-0.1.2.0.drv
  /nix/store/dmk5rc407n0wxyz6frcsak0grsz8dfb3-aeson-extra-0.4.1.1.drv
  /nix/store/zwkd1shyz98d82rkig1b1brivczcsb9v-My-API-0.1.0.0.drv
building '/nix/store/k35w5kga92v181n2z6fsxfinz7k387yk-time-parsers-0.1.2.0.drv'...
setupCompilerEnvironmentPhase
Build with /nix/store/wfgrz42bpcl1r635dasfk7r236hm83az-ghc-8.6.4.
unpacking sources
unpacking source archive /nix/store/72a2f3bbdfa67vmha7lxlcdfirafq1vi-time-parsers-0.1.2.0.tar.gz
source root is time-parsers-0.1.2.0
setting SOURCE_DATE_EPOCH to timestamp 1481895328 of file time-parsers-0.1.2.0/time-parsers.cabal
patching sources
Replace Cabal file with edited version from http://hackage.haskell.org/package/time-parsers-0.1.2.0/revision/3.cabal.
compileBuildDriverPhase
setupCompileFlags: -package-db=/build/setup-package.conf.d -j2 -threaded
[1 of 1] Compiling Main             ( Setup.hs, /build/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/k4dc6nwbmnadwna1225wayqrfzh2v3ai-time-parsers-0.1.2.0 --libdir=$prefix/lib/$compiler --libsubdir=$abi/$libname --docdir=/nix/store/j26jmzfhqicc1bf65yjlj644hs4f0p9f-time-parsers-0.1.2.0-doc/share/doc/time-parsers-0.1.2.0 --with-gcc=gcc --package-db=/build/package.conf.d --ghc-option=-j2 --disable-split-objs --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --ghc-option=-split-sections --extra-lib-dirs=/nix/store/k0y9nrym785l61pjw0lp0qk90v2nbpqs-ncurses-6.1-20190112/lib --extra-lib-dirs=/nix/store/kbbiky87bsdndh63m7919sxkf3gsh5zq-libffi-3.2.1/lib --extra-lib-dirs=/nix/store/7mrq5v4nnqfkv1ka7a0kdw9mzvqs5w3c-gmp-6.1.2/lib
Using Parsec parser
Configuring time-parsers-0.1.2.0...
CallStack (from HasCallStack):
  die', called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:950:20 in Cabal-2.4.0.1:Distribution.Simple.Configure
  configureFinalizedPackage, called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:460:12 in Cabal-2.4.0.1:Distribution.Simple.Configure
  configure, called at libraries/Cabal/Cabal/Distribution/Simple.hs:596:20 in Cabal-2.4.0.1:Distribution.Simple
  confHook, called at libraries/Cabal/Cabal/Distribution/Simple/UserHooks.hs:67:5 in Cabal-2.4.0.1:Distribution.Simple.UserHooks
  configureAction, called at libraries/Cabal/Cabal/Distribution/Simple.hs:178:19 in Cabal-2.4.0.1:Distribution.Simple
  defaultMainHelper, called at libraries/Cabal/Cabal/Distribution/Simple.hs:115:27 in Cabal-2.4.0.1:Distribution.Simple
  defaultMain, called at Setup.hs:3:8 in main:Main
Setup: Encountered missing dependencies:
tasty >=0.10.1.2 && <1.2

builder for '/nix/store/k35w5kga92v181n2z6fsxfinz7k387yk-time-parsers-0.1.2.0.drv' failed with exit code 1
cannot build derivation '/nix/store/dmk5rc407n0wxyz6frcsak0grsz8dfb3-aeson-extra-0.4.1.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/zwkd1shyz98d82rkig1b1brivczcsb9v-My-API-0.1.0.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/zwkd1shyz98d82rkig1b1brivczcsb9v-My-API-0.1.0.0.drv' failed
```
## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
# nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/9z1b1ldrhxh7brsi6fxnyjm7gk8kiynv-bash-interactive-4.4-p23-dev
copying path '/nix/store/9z1b1ldrhxh7brsi6fxnyjm7gk8kiynv-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.37, NixOS, 19.03.172412.b2b5c1d5af2 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.172412.b2b5c1d5af2"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60761
