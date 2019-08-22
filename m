From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tests for Haskell package fail with linker errors
Date: Thu, 22 Aug 2019 16:52:16 +0000
Message-ID: <67032.c523987480@nixpkgs.nixlore.dev>
In-Reply-To: <67032@nixpkgs.nixlore.dev>
References: <67032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67032#issuecomment-523987480
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@idontgetoutmuch It looks like you closed this, so maybe you figured it out, but it looks like it is not correctly linking to `libgfortran`.  I was able to fix it by making the following change to your code:
```diff
diff --git a/lapack/default.nix b/lapack/default.nix
index bc55358..bacaa7f 100644
--- a/lapack/default.nix
+++ b/lapack/default.nix
@@ -24,8 +24,11 @@ mkDerivation {
     netlib-ffi non-empty QuickCheck quickcheck-transformer random
     semigroups tfp transformers unique-logic-tf utility-ht
   ];
-  testSystemDepends = [ libiconv liblapack gfortran  ];
+  testSystemDepends = [ libiconv liblapack gfortran gfortran.cc.lib ];
   homepage = "http://hub.darcs.net/thielema/lapack/";
   description = "Numerical Linear Algebra using LAPACK";
   license = stdenv.lib.licenses.bsd3;
+  buildFlags = [
+    "--ghc-options=-lgfortran"
+  ];
 }
```
I don't know enough about how `gfortran` is packaged in nixpkgs to know if this is the _correct_ fix, but this at least worked for me.

However, even if you fix this, the actual tests will run, but when run they appear to be segfaulting for some reason.  Here's the build log (although it is not very informative):
```console
$ nix-build
these derivations will be built:
  /nix/store/prsp6fm8qpvyg2krzzkvv7dzrwjyq000-lapack-0.3.1.drv
building '/nix/store/prsp6fm8qpvyg2krzzkvv7dzrwjyq000-lapack-0.3.1.drv'...
...
[20 of 24] Compiling Test.Banded.Utility ( test/Test/Banded/Utility.hs, dist/build/lapack-test/lapack-test-tmp/Test/Banded/Utility.o )
[21 of 24] Compiling Test.BandedHermitian ( test/Test/BandedHermitian.hs, dist/build/lapack-test/lapack-test-tmp/Test/BandedHermitian.o )
[22 of 24] Compiling Test.Banded      ( test/Test/Banded.hs, dist/build/lapack-test/lapack-test-tmp/Test/Banded.o )
[23 of 24] Compiling Test.Vector      ( test/Test/Vector.hs, dist/build/lapack-test/lapack-test-tmp/Test/Vector.o )
[24 of 24] Compiling Main             ( test/Main.hs, dist/build/lapack-test/lapack-test-tmp/Main.o )
Linking dist/build/lapack-test/lapack-test ...
running tests
Running 1 test suites...
Test suite lapack-test: RUNNING...
Test suite lapack-test: FAIL
Test suite logged to: dist/test/lapack-0.3.1-lapack-test.log
0 of 1 test suites (0 of 1 test cases) passed.
builder for '/nix/store/prsp6fm8qpvyg2krzzkvv7dzrwjyq000-lapack-0.3.1.drv' failed with exit code 1
error: build of '/nix/store/prsp6fm8qpvyg2krzzkvv7dzrwjyq000-lapack-0.3.1.drv' failed
```
If you want to look into this further, here's an easy way to do it.

First, use a derivation we can pass to `nix-shell`:
```nix
{ pkgs ? import <nixpkgs> {} }:

let
  overlay = self: super: {
    haskellPackages = super.haskellPackages.override {
      overrides = hself: hsuper: {
        my-blas-ffi = hself.callPackage ../blas-ffi/default.nix {
        };
        my-lapack   = hself.callPackage ./default.nix {
          blas-ffi = hself.my-blas-ffi;
        };
      };
    };
  };

  nixpkgs = import ../../../git/nixpkgs {
    overlays = [ overlay ];
  };
in

nixpkgs.haskellPackages.my-lapack
```
Save this as `release.nix`.

Run `nix-shell` on this.  From within `nix-shell`, run `genericBuild` to start the normal build.  This should fail while running the tests like above.  From here, you can try directly running the tests:
```console
$ nix-shell release.nix
$ # now we're in a nix-shell
$ set -e
$ genericBuild
...
$ # genericBuild should have failed when running the tests.  It also might kick you out of 
$ # your nix-shell if it fails, so make sure you're still in the nix-shell.  Run `nix-shell release.nix`
$ # again if you're no longer in the nix-shell.
$ cd fetchdarcs/
$ dist/build/lapack-test/lapack-test
Segmentation fault
```
I'm not sure what is going on.  I tried running it with `gdb`, but I didn't really get anything interesting:
```gdb
$ gdb ./dist/build/lapack-test/lapack-test
Reading symbols from ./dist/build/lapack-test/lapack-test...done.
(gdb) run
Starting program: /home/illabout/temp/lapack/lapack/fetchdarcs/dist/build/lapack-test/lapack-test 
[Thread debugging using libthread_db enabled]
Using host libthread_db library "/nix/store/681354n3k44r8z90m35hm8945vsp95h1-glibc-2.27/lib/libthread_db.so.1".
(72 tests)
Program received signal SIGSEGV, Segmentation fault.
0x00007ffff6ff7528 in scopy_k_HASWELL () from /nix/store/gnmyxw1gylv0rzvfrpwh0x2whyr8spv9-openblas-0.3.6/lib/libopenblas.so.0
(gdb) bt
#0  0x00007ffff6ff7528 in scopy_k_HASWELL () from /nix/store/gnmyxw1gylv0rzvfrpwh0x2whyr8spv9-openblas-0.3.6/lib/libopenblas.so.0
#1  0x00000000006f11c2 in ?? ()
#2  0x0000000000000000 in ?? ()
```
