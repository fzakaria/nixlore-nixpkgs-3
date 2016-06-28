From: "seanparsons" <seanparsons@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: react-flux can't be built with ghcjs.
Date: Tue, 28 Jun 2016 22:38:33 +0000
Message-ID: <16583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16583
X-GitHub-Login: seanparsons
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

If pulling in the react-flux package against ghcjs, the build fails because ghcjs-base can't be found.

```
these derivations will be built:
  /nix/store/zmmn7fd0a9mi4his52v7ksm4ygdxdxmy-react-flux-1.0.5.drv
  /nix/store/1qw0wswjbkbm25sk0phaw1gg8g79vyd4-ghcjs-0.2.0.drv
building path(s) ‘/nix/store/gqngz36ldzdcy8v62h8ig6mbddnlgiid-react-flux-1.0.5’
setupCompilerEnvironmentPhase
Build with /nix/store/nbjpfp5bh2gjbv0zwgkwzz11pbzkssqq-ghcjs-0.2.0.
unpacking sources
unpacking source archive /nix/store/63lrjgqmwbn3b2pdr0rrnj28smdlzd13-react-flux-1.0.5.tar.gz
source root is react-flux-1.0.5
setting SOURCE_DATE_EPOCH to timestamp 1457627141 of file react-flux-1.0.5/test/spec/TodoSpec.hs
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/tmp/nix-build-react-flux-1.0.5.drv-0/package.conf.d -j1
[1 of 1] Compiling Main             ( Setup.hs, /tmp/nix-build-react-flux-1.0.5.drv-0/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/gqngz36ldzdcy8v62h8ig6mbddnlgiid-react-flux-1.0.5 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --with-gcc=gcc --package-db=/tmp/nix-build-react-flux-1.0.5.drv-0/package.conf.d --ghc-option=-optl=-Wl,-rpath=/nix/store/gqngz36ldzdcy8v62h8ig6mbddnlgiid-react-flux-1.0.5/lib/ghcjs-0.2.0/react-flux-1.0.5 --enable-split-objs --disable-library-profiling --disable-executable-profiling --enable-shared --enable-library-vanilla --enable-executable-dynamic --disable-tests --with-hsc2hs=/nix/store/n962p1idgzh07wvhxam5r6icv894kj61-ghc-7.10.3/bin/hsc2hs --ghcjs
Configuring react-flux-1.0.5...
Setup: At least the following dependencies are missing:
ghcjs-base -any
builder for ‘/nix/store/zmmn7fd0a9mi4his52v7ksm4ygdxdxmy-react-flux-1.0.5.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/1qw0wswjbkbm25sk0phaw1gg8g79vyd4-ghcjs-0.2.0.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/1qw0wswjbkbm25sk0phaw1gg8g79vyd4-ghcjs-0.2.0.drv’ failed
/run/current-system/sw/bin/nix-shell: failed to build all dependencies
```

Also because of this issue: https://github.com/NixOS/nixpkgs/issues/15916 It's not possible to use this with unstable either.
### Steps to reproduce

`nix-shell -p "haskell.packages.ghcjs.ghcWithPackages (p: with p; [ react-flux ])" --command ghcjs`
## Technical details
- System: 16.03.948.a96c308 (Emu)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.03.948.a96c308

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16583
