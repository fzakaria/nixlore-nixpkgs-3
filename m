From: "idontgetoutmuch" <idontgetoutmuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tests for Haskell package fail with linker errors
Date: Tue, 20 Aug 2019 06:43:10 +0000
Message-ID: <67032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67032
X-GitHub-Login: idontgetoutmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
With the steps below I get
```
Preprocessing test suite 'lapack-test' for lapack-0.3.1..
Building test suite 'lapack-test' for lapack-0.3.1..
[ 1 of 24] Compiling Test.Format      ( test/Test/Format.hs, dist/build/lapack-test/lapack-test-tmp/Test/Format.o )
[ 2 of 24] Compiling Test.Utility     ( test/Test/Utility.hs, dist/build/lapack-test/lapack-test-tmp/Test/Utility.o )
[ 3 of 24] Compiling Test.Shape       ( test/Test/Shape.hs, dist/build/lapack-test/lapack-test-tmp/Test/Shape.o )
[ 4 of 24] Compiling Test.Multiply    ( test/Test/Multiply.hs, dist/build/lapack-test/lapack-test-tmp/Test/Multiply.o )
[ 5 of 24] Compiling Test.Logic       ( test/Test/Logic.hs, dist/build/lapack-test/lapack-test-tmp/Test/Logic.o )
[ 6 of 24] Compiling Test.Generator   ( test/Test/Generator.hs, dist/build/lapack-test/lapack-test-tmp/Test/Generator.o )
[ 7 of 24] Compiling Test.Symmetric   ( test/Test/Symmetric.hs, dist/build/lapack-test/lapack-test-tmp/Test/Symmetric.o )
[ 8 of 24] Compiling Test.Singular    ( test/Test/Singular.hs, dist/build/lapack-test/lapack-test-tmp/Test/Singular.o )
[ 9 of 24] Compiling Test.Indexed     ( test/Test/Indexed.hs, dist/build/lapack-test/lapack-test-tmp/Test/Indexed.o )
[10 of 24] Compiling Test.Permutation ( test/Test/Permutation.hs, dist/build/lapack-test/lapack-test-tmp/Test/Permutation.o )
[11 of 24] Compiling Test.Generic     ( test/Test/Generic.hs, dist/build/lapack-test/lapack-test-tmp/Test/Generic.o )
[12 of 24] Compiling Test.Matrix      ( test/Test/Matrix.hs, dist/build/lapack-test/lapack-test-tmp/Test/Matrix.o )
[13 of 24] Compiling Test.Example     ( test/Test/Example.hs, dist/build/lapack-test/lapack-test-tmp/Test/Example.o )
[14 of 24] Compiling Test.Divide      ( test/Test/Divide.hs, dist/build/lapack-test/lapack-test-tmp/Test/Divide.o )
[15 of 24] Compiling Test.Triangular  ( test/Test/Triangular.hs, dist/build/lapack-test/lapack-test-tmp/Test/Triangular.o )
[16 of 24] Compiling Test.Square      ( test/Test/Square.hs, dist/build/lapack-test/lapack-test-tmp/Test/Square.o )
[17 of 24] Compiling Test.Orthogonal  ( test/Test/Orthogonal.hs, dist/build/lapack-test/lapack-test-tmp/Test/Orthogonal.o )
[18 of 24] Compiling Test.LowerUpper  ( test/Test/LowerUpper.hs, dist/build/lapack-test/lapack-test-tmp/Test/LowerUpper.o )
[19 of 24] Compiling Test.Hermitian   ( test/Test/Hermitian.hs, dist/build/lapack-test/lapack-test-tmp/Test/Hermitian.o )
[20 of 24] Compiling Test.Banded.Utility ( test/Test/Banded/Utility.hs, dist/build/lapack-test/lapack-test-tmp/Test/Banded/Utility.o )
[21 of 24] Compiling Test.BandedHermitian ( test/Test/BandedHermitian.hs, dist/build/lapack-test/lapack-test-tmp/Test/BandedHermitian.o )
[22 of 24] Compiling Test.Banded      ( test/Test/Banded.hs, dist/build/lapack-test/lapack-test-tmp/Test/Banded.o )
[23 of 24] Compiling Test.Vector      ( test/Test/Vector.hs, dist/build/lapack-test/lapack-test-tmp/Test/Vector.o )
[24 of 24] Compiling Main             ( test/Main.hs, dist/build/lapack-test/lapack-test-tmp/Main.o )
Linking dist/build/lapack-test/lapack-test ...
Undefined symbols for architecture x86_64:
  "__gfortran_st_write", referenced from:
      _xerbla_ in liblapack.a(xerbla.f.o)
  "__gfortran_string_len_trim", referenced from:
      _xerbla_ in liblapack.a(xerbla.f.o)
  "__gfortran_transfer_character_write", referenced from:
      _xerbla_ in liblapack.a(xerbla.f.o)
  "__gfortran_transfer_integer_write", referenced from:
      _xerbla_ in liblapack.a(xerbla.f.o)
  "__gfortran_st_write_done", referenced from:
      _xerbla_ in liblapack.a(xerbla.f.o)
  "__gfortran_stop_string", referenced from:
      _xerbla_ in liblapack.a(xerbla.f.o)
  "__gfortran_concat_string", referenced from:
      _cgesvd_ in liblapack.a(cgesvd.f.o)
      _dgesvd_ in liblapack.a(dgesvd.f.o)
      _sgesvd_ in liblapack.a(sgesvd.f.o)
      _zgesvd_ in liblapack.a(zgesvd.f.o)
      _chseqr_ in liblapack.a(chseqr.f.o)
      _ctrtri_ in liblapack.a(ctrtri.f.o)
      _cunmbr_ in liblapack.a(cunmbr.f.o)
      ...
ld: symbol(s) not found for architecture x86_64
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
`cc' failed in phase `Linker'. (Exit code: 1)
builder for '/nix/store/x75j2l3wvmqsscfq1zyzryakmir3k7ck-lapack-0.3.1.drv' failed with exit code 1
cannot build derivation '/nix/store/8yzs26byw80jhq84hzvml2dypjnn9caj-ghc-8.6.5-with-packages.drv': 1 dependencies couldn't be built
error: build of '/nix/store/8yzs26byw80jhq84hzvml2dypjnn9caj-ghc-8.6.5-with-packages.drv' failed
```
**To Reproduce**
Steps to reproduce the behavior:
1. git clone https://github.com/idontgetoutmuch/lapack.git
2. cd lapack/lapack
3. git clone https://github.com/NixOS/nixpkgs.git
4. nix-shell -I <path-to-nixpkgs>

**Expected behavior**
I expect to get a shell in which I can invoke `ghci` and then `import qualified Numeric.LAPACK.Matrix as Matrix`.

**Additional context**
1. This fails on both macos and ubuntu.
```
Linking dist/build/lapack-test/lapack-test ...
/nix/store/mgdjnsrkqgmxqjaqaxgqyqm7fwyi96fk-binutils-2.31.1/bin/ld: /nix/store/8qfdbhycf15g7i9pgj994lki5ijypzdd-liblapack-3.8.0/lib/liblapack.a(xerbla.f.o): undefined reference to symbol '_gfortran_string_len_trim@@GFORTRAN_7'
/nix/store/mgdjnsrkqgmxqjaqaxgqyqm7fwyi96fk-binutils-2.31.1/bin/ld: /nix/store/mdpm4b2w8y5ybrv4rqyg98npvkwj7wg3-gfortran-7.4.0-lib/lib/libgfortran.so.4: error adding symbols: DSO missing from command line
collect2: error: ld returned 1 exit status
`cc' failed in phase `Linker'. (Exit code: 1)
builder for '/nix/store/f5bhv09gwwf1h5w5v9cqjlizsq0hadvz-lapack-0.3.1.drv' failed with exit code 1
cannot build derivation '/nix/store/3d31h7hhh9xvwv2pllw22bi5dapzsphk-ghc-8.6.5-with-packages.drv': 1 dependencies couldn't be built
error: build of '/nix/store/3d31h7hhh9xvwv2pllw22bi5dapzsphk-ghc-8.6.5-with-packages.drv' failed
```
2. If I comment out the test stanza in the .cabal file then everything builds and I can import the module `import qualified Numeric.LAPACK.Matrix as Matrix` as desired.

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.
```
sundials@sundials:~$ nix run nixpkgs.nix-info -c nix-info -m
[1 copied, 0.0 MiB DL]
 - system: `"x86_64-linux"`
 - host os: `Linux 4.18.0-1024-azure, Ubuntu, 18.04.2 LTS (Bionic Beaver)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(sundials): `"nixpkgs-19.09pre186574.88d9f776091"`
 - nixpkgs: `/home/sundials/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/67032
