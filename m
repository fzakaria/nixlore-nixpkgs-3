From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Haskell ghc7103.attoparsec broken on 16.09
Date: Wed, 05 Oct 2016 18:31:06 +0000
Message-ID: <19270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19270
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-build -A pkgs.haskell.packages.ghc7103.attoparsec
these derivations will be built:
  /nix/store/cz7lr24mplr573izppsvxbmz9xv3lnab-attoparsec-0.13.1.0.drv
building path(s) ‘/nix/store/kqcxrm8a6z1albq1354r9qjj3mphx3dw-attoparsec-0.13.1.0’
setupCompilerEnvironmentPhase
Build with /nix/store/yw6v5l80slrhg5y0k3m1b0zv48m0xkgp-ghc-7.10.3.
unpacking sources
unpacking source archive /nix/store/qh7r4qr3jqsgnmaa436smkqipkf1xbi9-attoparsec-0.13.1.0.tar.gz
source root is attoparsec-0.13.1.0
setting SOURCE_DATE_EPOCH to timestamp 1473956674 of file attoparsec-0.13.1.0/tests/QC/Text/Regressions.hs
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/tmp/nix-build-attoparsec-0.13.1.0.drv-0/package.conf.d -j4 -threaded
[1 of 1] Compiling Main             ( Setup.lhs, /tmp/nix-build-attoparsec-0.13.1.0.drv-0/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/kqcxrm8a6z1albq1354r9qjj3mphx3dw-attoparsec-0.13.1.0 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --with-gcc=gcc --package-db=/tmp/nix-build-attoparsec-0.13.1.0.drv-0/package.conf.d --ghc-option=-optl=-Wl,-rpath=/nix/store/kqcxrm8a6z1albq1354r9qjj3mphx3dw-attoparsec-0.13.1.0/lib/ghc-7.10.3/attoparsec-0.13.1.0 --enable-split-objs --disable-library-profiling --disable-executable-profiling --enable-shared --enable-library-vanilla --enable-executable-dynamic --enable-tests
Configuring attoparsec-0.13.1.0...
Setup: At least the following dependencies are missing:
fail ==4.9.*, semigroups >=0.16.1 && <0.19
builder for ‘/nix/store/cz7lr24mplr573izppsvxbmz9xv3lnab-attoparsec-0.13.1.0.drv’ failed with exit code 1
error: build of ‘/nix/store/cz7lr24mplr573izppsvxbmz9xv3lnab-attoparsec-0.13.1.0.drv’ failed
```
cc @peti

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19270
