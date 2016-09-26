From: "abuibrahim" <abuibrahim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell.packages.ghc7103.cheapskate is broken
Date: Mon, 26 Sep 2016 19:10:18 +0000
Message-ID: <18983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18983
X-GitHub-Login: abuibrahim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

cheapskate is broken on GHC 7.10.3
### Steps to reproduce
```
$ nix-build '<nixpkgs>' -A haskell.packages.ghc7103.cheapskate
these derivations will be built:
  /nix/store/hrni0zn7l9sjgdz06f6i3s9diplirr15-cheapskate-0.1.0.5.drv
building path(s) _/nix/store/2p78794zsi493c170550zx7qx2ngsmdx-cheapskate-0.1.0.5_
setupCompilerEnvironmentPhase
Build with /nix/store/ciz5l5c2v8xwvcp1fgmvlc2rwmw3mz93-ghc-7.10.3.
unpacking sources
unpacking source archive /nix/store/8jj1y68d02a15v0w5fizbay0kkyyj8ba-cheapskate-0.1.0.5.tar.gz
source root is cheapskate-0.1.0.5
setting SOURCE_DATE_EPOCH to timestamp 1461474791 of file cheapskate-0.1.0.5/Setup.hs
patching sources
Replace Cabal file with edited version from http://hackage.haskell.org/package/cheapskate-0.1.0.5/revision/1.cabal.
compileBuildDriverPhase
setupCompileFlags: -package-db=/tmp/nix-build-cheapskate-0.1.0.5.drv-0/package.conf.d -j48 -threaded
[1 of 1] Compiling Main             ( Setup.hs, /tmp/nix-build-cheapskate-0.1.0.5.drv-0/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/2p78794zsi493c170550zx7qx2ngsmdx-cheapskate-0.1.0.5 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --with-gcc=gcc --package-db=/tmp/nix-build-cheapskate-0.1.0.5.drv-0/package.conf.d --ghc-option=-optl=-Wl,-rpath=/nix/store/2p78794zsi493c170550zx7qx2ngsmdx-cheapskate-0.1.0.5/lib/ghc-7.10.3/cheapskate-0.1.0.5 --enable-split-objs --disable-library-profiling --disable-executable-profiling --enable-shared --enable-library-vanilla --enable-executable-dynamic --enable-tests
Configuring cheapskate-0.1.0.5...
Setup: At least the following dependencies are missing:
aeson -any, http-types -any, wai >=0.3, wai-extra -any
builder for _/nix/store/hrni0zn7l9sjgdz06f6i3s9diplirr15-cheapskate-0.1.0.5.drv_ failed with exit code 1
error: build of _/nix/store/hrni0zn7l9sjgdz06f6i3s9diplirr15-cheapskate-0.1.0.5.drv_ failed
```
## Technical details
- System: (Ubuntu 14.04.5 LTS)
- Nix version: (1.11.4)
- Nixpkgs version: (16.09beta430.c4469ed)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18983
