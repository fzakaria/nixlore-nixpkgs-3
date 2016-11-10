From: "laMudri" <laMudri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: STMonadTrans fails to build
Date: Thu, 10 Nov 2016 10:06:38 +0000
Message-ID: <20309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20309
X-GitHub-Login: laMudri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
`error: build of ‘/nix/store/n21a3qy8vif9d158b5p55pzh38bw4h8a-STMonadTrans-0.3.4.drv’ failed`. This is on latest unstable, and Agda depends upon this package.

### Steps to reproduce
```
$ nix-build -A haskellPackages.STMonadTrans 
these derivations will be built:
  /nix/store/n21a3qy8vif9d158b5p55pzh38bw4h8a-STMonadTrans-0.3.4.drv
building path(s) ‘/nix/store/2yz7dxbl4p7r2jach3vl3lr840a1wild-STMonadTrans-0.3.4’
setupCompilerEnvironmentPhase
Build with /nix/store/drwd553m6nj8p7n7wnrvbbg7pspgxxhr-ghc-8.0.1.
unpacking sources
unpacking source archive /nix/store/d8s01n73hd8h0wn1fvgvc0b4h4mzqla2-STMonadTrans-0.3.4.tar.gz
source root is STMonadTrans-0.3.4
setting SOURCE_DATE_EPOCH to timestamp 1478343220 of file STMonadTrans-0.3.4/test/Test.hs
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/tmp/nix-build-STMonadTrans-0.3.4.drv-0/package.conf.d -j1 -threaded
[1 of 1] Compiling Main             ( Setup.hs, /tmp/nix-build-STMonadTrans-0.3.4.drv-0/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/2yz7dxbl4p7r2jach3vl3lr840a1wild-STMonadTrans-0.3.4 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --with-gcc=gcc --package-db=/tmp/nix-build-STMonadTrans-0.3.4.drv-0/package.conf.d --ghc-option=-optl=-Wl,-rpath=/nix/store/2yz7dxbl4p7r2jach3vl3lr840a1wild-STMonadTrans-0.3.4/lib/ghc-8.0.1/STMonadTrans-0.3.4 --enable-split-objs --disable-library-profiling --disable-profiling --enable-shared --enable-library-vanilla --enable-executable-dynamic --enable-tests
Configuring STMonadTrans-0.3.4...
Flags chosen: splitbase=True
Dependency Cabal -any: using Cabal-1.24.0.0
Dependency STMonadTrans -any: using STMonadTrans-0.3.4
Dependency array -any: using array-0.5.1.1
Dependency base >=3 && <5: using base-4.9.0.0
Dependency mtl -any: using mtl-2.2.1
Using Cabal-1.24.0.0 compiled by ghc-8.0
Using compiler: ghc-8.0.1
Using install prefix:
/nix/store/2yz7dxbl4p7r2jach3vl3lr840a1wild-STMonadTrans-0.3.4
Binaries installed in:
/nix/store/2yz7dxbl4p7r2jach3vl3lr840a1wild-STMonadTrans-0.3.4/bin
Libraries installed in:
/nix/store/2yz7dxbl4p7r2jach3vl3lr840a1wild-STMonadTrans-0.3.4/lib/ghc-8.0.1/STMonadTrans-0.3.4
Private binaries installed in:
/nix/store/2yz7dxbl4p7r2jach3vl3lr840a1wild-STMonadTrans-0.3.4/libexec
Data files installed in:
/nix/store/2yz7dxbl4p7r2jach3vl3lr840a1wild-STMonadTrans-0.3.4/share/x86_64-linux-ghc-8.0.1/STMonadTrans-0.3.4
Documentation installed in:
/nix/store/2yz7dxbl4p7r2jach3vl3lr840a1wild-STMonadTrans-0.3.4/share/doc/x86_64-linux-ghc-8.0.1/STMonadTrans-0.3.4
Configuration files installed in:
/nix/store/2yz7dxbl4p7r2jach3vl3lr840a1wild-STMonadTrans-0.3.4/etc
No alex found
Using ar found on system at:
/nix/store/9kxhc2f3j5lcyh00zcrifvfly33n5m4r-binutils-2.27/bin/ar
No c2hs found
No cpphs found
Using gcc version 5.4.0 given by user at:
/nix/store/d78lwdgpd05c7qjdg4bvsx38jfy3vs43-gcc-wrapper-5.4.0/bin/gcc
Using ghc version 8.0.1 found on system at:
/nix/store/drwd553m6nj8p7n7wnrvbbg7pspgxxhr-ghc-8.0.1/bin/ghc
Using ghc-pkg version 8.0.1 found on system at:
/nix/store/drwd553m6nj8p7n7wnrvbbg7pspgxxhr-ghc-8.0.1/bin/ghc-pkg
No ghcjs found
No ghcjs-pkg found
No greencard found
Using haddock version 2.17.2 found on system at:
/nix/store/drwd553m6nj8p7n7wnrvbbg7pspgxxhr-ghc-8.0.1/bin/haddock
No happy found
Using haskell-suite found on system at: haskell-suite-dummy-location
Using haskell-suite-pkg found on system at: haskell-suite-pkg-dummy-location
No hmake found
Using hpc version 0.67 found on system at:
/nix/store/drwd553m6nj8p7n7wnrvbbg7pspgxxhr-ghc-8.0.1/bin/hpc
Using hsc2hs version 0.68 found on system at:
/nix/store/drwd553m6nj8p7n7wnrvbbg7pspgxxhr-ghc-8.0.1/bin/hsc2hs
Using hscolour version 1.24 found on system at:
/nix/store/0sd2k92sk0nb3fkx2gr57i4ijcajk792-hscolour-1.24.1/bin/HsColour
No jhc found
Using ld found on system at:
/nix/store/d78lwdgpd05c7qjdg4bvsx38jfy3vs43-gcc-wrapper-5.4.0/bin/ld
No lhc found
No lhc-pkg found
No pkg-config found
Using strip version 2.27 found on system at:
/nix/store/9kxhc2f3j5lcyh00zcrifvfly33n5m4r-binutils-2.27/bin/strip
Using tar found on system at:
/nix/store/ipsnpg6csk11j07lzlsd7z5mm30wsb4x-gnutar-1.29/bin/tar
No uhc found
building
Building STMonadTrans-0.3.4...
Preprocessing library STMonadTrans-0.3.4...
[1 of 2] Compiling Control.Monad.ST.Trans.Internal ( Control/Monad/ST/Trans/Internal.hs, dist/build/Control/Monad/ST/Trans/Internal.o )
[2 of 2] Compiling Control.Monad.ST.Trans ( Control/Monad/ST/Trans.hs, dist/build/Control/Monad/ST/Trans.o )
Preprocessing test suite 'foo' for STMonadTrans-0.3.4...
[1 of 1] Compiling Test             ( test/Test.hs, dist/build/STMonadTrans-0.3.4-CslIzjCaxsIHJLIR5D5YKu-foo.test/Test.o )
[1 of 1] Compiling Main             ( dist/build/fooStub/fooStub-tmp/fooStub.hs, dist/build/fooStub/fooStub-tmp/Main.dyn_o )
Linking dist/build/fooStub/fooStub ...
running tests
Running 1 test suites...
Test suite foo: RUNNING...
Prelude.read: no parse
builder for ‘/nix/store/n21a3qy8vif9d158b5p55pzh38bw4h8a-STMonadTrans-0.3.4.drv’ failed with exit code 1
error: build of ‘/nix/store/n21a3qy8vif9d158b5p55pzh38bw4h8a-STMonadTrans-0.3.4.drv’ failed
```
## Technical details

* System: `17.03.git.a5ebaa4 (Gorilla)`
* Nix version: `nix-env (Nix) 1.11.4`
* Nixpkgs version: `17.03.git.a5ebaa4`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20309
