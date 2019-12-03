From: "Benjamin Hipple" <bhipple@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.numpy: consistent mklSupport attribute
Date: Tue, 03 Dec 2019 05:57:53 +0000
Message-ID: <74894.patch.67ee7cdea7b2@nixpkgs.nixlore.dev>
In-Reply-To: <74894@nixpkgs.nixlore.dev>
References: <74894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74894/commits/67ee7cdea7b2c40103a094afb19b05bbdb2f8f9b
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit makes `numpy` respect the `mklSupport` boolean attribute that is in
use in `pytorch` and other packages that have an MKL option.

While most packages that have this option depend on Numpy directly or
transitively, not all do; and it's more straightforward to have one config
option, since we generally want this to be applied consistently across our
library stack.
---
 doc/languages-frameworks/python.section.md    | 26 +++++++------------
 .../python-modules/numpy/default.nix          | 23 +++++++++++-----
 2 files changed, 25 insertions(+), 24 deletions(-)

diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index 1bedebd11902..11c8023188f2 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -1133,34 +1133,26 @@ self: super: {
 }
 ```
 
-### How to use Intel's MKL with numpy and scipy?
+### How to use Intel's MKL with numpy, scipy, pandas, pytorch, etc.?
 
-A `site.cfg` is created that configures BLAS based on the `blas` parameter
-of the `numpy` derivation. By passing in `mkl`, `numpy` and packages depending
-on `numpy` will be built with `mkl`.
+Many packages can use Intel's MKL instead of OpenBLAS. Since this is a
+proprietary package and only available on the `x86_64-{linux,darwin}` platforms,
+it is disabled by default and not built by Hydra. To enable it consistently for
+all of these packages, add this overlay:
 
-The following is an overlay that configures `numpy` to use `mkl`:
 ```nix
-self: super: {
-  python37 = super.python37.override {
-    packageOverrides = python-self: python-super: {
-      numpy = python-super.numpy.override {
-        blas = super.pkgs.mkl;
-      };
-    };
-  };
-}
+self: super: { mklSupport = true; }
 ```
 
+Numpy will also add the selected Blas implementation to its passthru for direct
+dependencies to read.
+
 `mkl` requires an `openmp` implementation when running with multiple processors.
 By default, `mkl` will use Intel's `iomp` implementation if no other is
 specified, but this is a runtime-only dependency and binary compatible with the
 LLVM implementation. To use that one instead, Intel recommends users set it with
 `LD_PRELOAD`.
 
-Note that `mkl` is only available on `x86_64-{linux,darwin}` platforms;
-moreover, Hydra is not building and distributing pre-compiled binaries using it.
-
 ### What inputs do `setup_requires`, `install_requires` and `tests_require` map to?
 
 In a `setup.py` or `setup.cfg` it is common to declare dependencies:
diff --git a/pkgs/development/python-modules/numpy/default.nix b/pkgs/development/python-modules/numpy/default.nix
index fdc5e9b8f135..12d8faa40093 100644
--- a/pkgs/development/python-modules/numpy/default.nix
+++ b/pkgs/development/python-modules/numpy/default.nix
@@ -1,14 +1,23 @@
-{ lib, fetchPypi, python, buildPythonPackage, gfortran, pytest, blas, writeTextFile, isPyPy }:
+{ lib, fetchPypi, buildPythonPackage, writeTextFile, isPyPy
+, python, gfortran, pytest
+, blas
+, mklSupport ? false
+, mkl ? null
+}:
+
+assert mklSupport -> mkl != null;
 
 let
-  blasImplementation = lib.nameFromURL blas.name "-";
+  blasPkg = if mklSupport then mkl else blas;
+  blasImplementation = lib.nameFromURL blasPkg.name "-";
+
   cfg = writeTextFile {
     name = "site.cfg";
     text = (lib.generators.toINI {} {
       ${blasImplementation} = {
-        include_dirs = "${blas}/include";
-        library_dirs = "${blas}/lib";
-      } // lib.optionalAttrs (blasImplementation == "mkl") {
+        include_dirs = "${blasPkg}/include";
+        library_dirs = "${blasPkg}/lib";
+      } // lib.optionalAttrs mklSupport {
         mkl_libs = "mkl_rt";
         lapack_libs = "";
       };
@@ -25,7 +34,7 @@ in buildPythonPackage rec {
   };
 
   nativeBuildInputs = [ gfortran pytest ];
-  buildInputs = [ blas ];
+  buildInputs = [ blasPkg ];
 
   patches = lib.optionals python.hasDistutilsCxxPatch [
     # We patch cpython/distutils to fix https://bugs.python.org/issue1222585
@@ -56,7 +65,7 @@ in buildPythonPackage rec {
   '';
 
   passthru = {
-    blas = blas;
+    blas = blasPkg;
     inherit blasImplementation cfg;
   };
 
