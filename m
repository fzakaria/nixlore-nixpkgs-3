From: "ivan-m" <ivan-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellPackages.streaming-cassava needs cassava == 0.5.*
Date: Fri, 10 Nov 2017 05:12:24 +0000
Message-ID: <31467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31467
X-GitHub-Login: ivan-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The `haskellPackages.cassava` package currently points to 0.4.5.1 (with `cassava_0_5_1_0` providing version 0.5.1.0); however, various packages actually require 0.5.* and are being specified with the default.

### Steps to reproduce

```
$ nix-shell -p 'haskellPackages.ghcWithPackages (pkgs: [pkgs.streaming-cassava])'
these derivations will be built:
  /nix/store/zigbmx10izzm7g6zmldqy7s8p09q25px-streaming-cassava-0.1.0.0.drv
  /nix/store/dgfiqi3xvpxsy8ag1lf5iynj68aq7xcr-ghc-8.0.2-with-packages.drv
building path(s) ‘/nix/store/j1gy9nhi1v9gqz8qla2sgam71mplv6hr-streaming-cassava-0.1.0.0’, ‘/nix/store/ynilm07mnq98339iq59fihvb2rfg4cxb-streaming-cassava-0.1.0.0-doc’
setupCompilerEnvironmentPhase
Build with /nix/store/y03aazay5lp9w5xk690fqfv2nbnxlwh9-ghc-8.0.2.
unpacking sources
unpacking source archive /nix/store/80ab8ixcskl0vmark2xz0jdaj94j08yc-streaming-cassava-0.1.0.0.tar.gz
source root is streaming-cassava-0.1.0.0
setting SOURCE_DATE_EPOCH to timestamp 1498806233 of file streaming-cassava-0.1.0.0/test/roundtrip.hs
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/private/tmp/nix-build-streaming-cassava-0.1.0.0.drv-0/package.conf.d -j1 -threaded
[1 of 1] Compiling Main             ( Setup.hs, /private/tmp/nix-build-streaming-cassava-0.1.0.0.drv-0/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/j1gy9nhi1v9gqz8qla2sgam71mplv6hr-streaming-cassava-0.1.0.0 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --docdir=/nix/store/ynilm07mnq98339iq59fihvb2rfg4cxb-streaming-cassava-0.1.0.0-doc/share/doc --with-gcc=clang --package-db=/private/tmp/nix-build-streaming-cassava-0.1.0.0.drv-0/package.conf.d --ghc-option=-optl=-Wl,-headerpad_max_install_names --ghc-option=-j1 --disable-split-objs --disable-library-profiling --disable-profiling --enable-shared --disable-coverage --enable-library-vanilla --enable-executable-dynamic --enable-tests --extra-include-dirs=/nix/store/32zqswd389b4yarcmwzfhzv10wg26whl-libc++-4.0.1/include --extra-lib-dirs=/nix/store/32zqswd389b4yarcmwzfhzv10wg26whl-libc++-4.0.1/lib
Configuring streaming-cassava-0.1.0.0...
Setup: Encountered missing dependencies:
cassava ==0.5.*
builder for ‘/nix/store/zigbmx10izzm7g6zmldqy7s8p09q25px-streaming-cassava-0.1.0.0.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/dgfiqi3xvpxsy8ag1lf5iynj68aq7xcr-ghc-8.0.2-with-packages.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/dgfiqi3xvpxsy8ag1lf5iynj68aq7xcr-ghc-8.0.2-with-packages.drv’ failed
/Users/ivan/.nix-profile/bin/nix-shell: failed to build all dependencies
```

## Technical details

* System: macOS
* Nix version: 1.11.15
* Nixpkgs version: 18.03pre119383.eafd703a63
* Sandboxing enabled: N/A

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31467
