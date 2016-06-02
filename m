From: "seagreen" <seagreen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Linker errors in haskell.packages.ghc7103.generic-deriving
Date: Thu, 02 Jun 2016 04:42:21 +0000
Message-ID: <15916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15916
X-GitHub-Login: seagreen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS version: 16.09.git.6d16979 (Flounder)
Command run: `nix-shell -p pkgs.haskell.compiler.ghcjs`
Output:

```
these derivations will be built:
  /nix/store/h96smc83qx520cdk3h3ymv9s1x4nsbid-git-0.1.drv
  /nix/store/z3lk8zgv7vr2vhsm39y52jhk387qcgpv-haddock-2.17.2.drv
  /nix/store/d7n1w93yw8q10psh7n59dqgz1vmvjnc3-ghcjs-0.2.0.drv
building path(s) ‘/nix/store/ssdcv9wrj4qznrqwrm0fnqsxdxv514mv-git-0.1’
building path(s) ‘/nix/store/clml5dp4q011mgajmnlcacsc9ghnr5sa-haddock-2.17.2’
setupCompilerEnvironmentPhase
Build with /nix/store/g2pi8g139zj3vja22g4bq8krn0z3lb10-ghc-7.10.3.
setupCompilerEnvironmentPhase
Build with /nix/store/g2pi8g139zj3vja22g4bq8krn0z3lb10-ghc-7.10.3.
unpacking sources
unpacking source archive /nix/store/3izbz7d684vr5gyjxkpswdpndw1r592w-haddock-2.17.2.tar.gz
source root is haddock-2.17.2
setting SOURCE_DATE_EPOCH to timestamp 1463830934 of file haddock-2.17.2/Setup.lhs
patching sources
Run jailbreak-cabal to lift version restrictions on build inputs.
compileBuildDriverPhase
setupCompileFlags: -package-db=/tmp/nix-build-haddock-2.17.2.drv-0/package.conf.d -j1 -threaded
[1 of 1] Compiling Main             ( Setup.lhs, /tmp/nix-build-haddock-2.17.2.drv-0/Main.o )
unpacking sources
unpacking source archive /nix/store/dxpm4nwgdfivpmz4p2whym4radafnlcj-git-0.1.tar.gz
source root is git-0.1
setting SOURCE_DATE_EPOCH to timestamp 1463933918 of file git-0.1/tests/Tests.hs
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/tmp/nix-build-git-0.1.drv-0/package.conf.d -j1 -threaded
Linking Setup ...
[1 of 1] Compiling Main             ( Setup.hs, /tmp/nix-build-git-0.1.drv-0/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/clml5dp4q011mgajmnlcacsc9ghnr5sa-haddock-2.17.2 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --with-gcc=gcc --package-db=/tmp/nix-build-haddock-2.17.2.drv-0/package.conf.d --ghc-option=-optl=-Wl,-rpath=/nix/store/clml5dp4q011mgajmnlcacsc9ghnr5sa-haddock-2.17.2/lib/ghc-7.10.3/haddock-2.17.2 --ghc-option=-j1 --enable-split-objs --disable-library-profiling --disable-executable-profiling --enable-shared --enable-library-vanilla --enable-executable-dynamic --disable-tests
configuring
configureFlags: --verbose --prefix=/nix/store/ssdcv9wrj4qznrqwrm0fnqsxdxv514mv-git-0.1 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --with-gcc=gcc --package-db=/tmp/nix-build-git-0.1.drv-0/package.conf.d --ghc-option=-optl=-Wl,-rpath=/nix/store/ssdcv9wrj4qznrqwrm0fnqsxdxv514mv-git-0.1/lib/ghc-7.10.3/git-0.1 --enable-split-objs --disable-library-profiling --disable-executable-profiling --enable-shared --enable-library-vanilla --enable-executable-dynamic --enable-tests
Configuring haddock-2.17.2...
Setup: At least the following dependencies are missing:
haddock-api ==2.17.*
builder for ‘/nix/store/z3lk8zgv7vr2vhsm39y52jhk387qcgpv-haddock-2.17.2.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/d7n1w93yw8q10psh7n59dqgz1vmvjnc3-ghcjs-0.2.0.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/d7n1w93yw8q10psh7n59dqgz1vmvjnc3-ghcjs-0.2.0.drv’ failed
/run/current-system/sw/bin/nix-shell: failed to build all dependencies
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15916
