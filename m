From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 53/67] rocmPackages_10.hipblas: 7.2.4 -> 10.0
Date: Mon, 07 Dec 2026 13:05:39 +0000
Message-ID: <598757.patch.70381d4ebd2e@nixpkgs.nixlore.dev>
In-Reply-To: <598757@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757/commits/70381d4ebd2e6d6163faa5cbb67caace0ef71e8b
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207130539.0OrRwPReGT6aoV9EKuN19JFr5eF6bzUn2Z7l26f5ww8@z>

Notes:
- testing required rework of the injection of openblas
---
 pkgs/development/rocm-modules/10/default.nix  |  2 +-
 .../rocm-modules/10/hipblas/default.nix       | 32 +++++++++++++++----
 2 files changed, 26 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index dd2b67a86697..41330bbc2ee4 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -163,7 +163,7 @@ let
 
       hipblas-common = self.callPackage ./hipblas-common { };
 
-      #hipblas = self.callPackage ./hipblas { };
+      hipblas = self.callPackage ./hipblas { };
 
       hipblaslt = self.callPackage ./hipblaslt { };
 
diff --git a/pkgs/development/rocm-modules/10/hipblas/default.nix b/pkgs/development/rocm-modules/10/hipblas/default.nix
index af6c62021180..cde4c0f2318d 100644
--- a/pkgs/development/rocm-modules/10/hipblas/default.nix
+++ b/pkgs/development/rocm-modules/10/hipblas/default.nix
@@ -13,7 +13,10 @@
   rocsparse,
   rocprim,
   gtest,
-  lapack-reference,
+  python3,
+  openmp,
+  pkg-config,
+  openblas,
   buildTests ? false,
   buildBenchmarks ? false,
   buildSamples ? false,
@@ -24,7 +27,7 @@
 # Can also use cuBLAS
 stdenv.mkDerivation (finalAttrs: {
   pname = "hipblas";
-  version = "7.2.4";
+  version = "10.0";
 
   outputs = [
     "out"
@@ -42,12 +45,12 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-libraries";
-    tag = "rocm-${finalAttrs.version}";
+    tag = "therock-${finalAttrs.version}";
     sparseCheckout = [
       "projects/hipblas"
       "shared"
     ];
-    hash = "sha256-1+aNDotV5liHBnGddmWtaKYCcsWPxQD3AoEubnghV0M=";
+    hash = "sha256-/Pr+tj0uZaELnett+sRodpZdaKWE3uX96CKIOPvs5xI=";
   };
   sourceRoot = "${finalAttrs.src.name}/projects/hipblas";
 
@@ -61,6 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
     rocm-cmake
     clr
     gfortran
+    pkg-config
   ];
 
   propagatedBuildInputs = [ hipblas-common ];
@@ -70,12 +74,15 @@ stdenv.mkDerivation (finalAttrs: {
     rocprim
     rocsparse
     rocsolver
+    python3
+    openmp
   ]
   ++ lib.optionals buildTests [
     gtest
   ]
   ++ lib.optionals (buildTests || buildBenchmarks) [
-    lapack-reference
+    openblas
+    python3.pkgs.pyyaml
   ];
 
   cmakeFlags = [
@@ -86,7 +93,15 @@ stdenv.mkDerivation (finalAttrs: {
     "-DCMAKE_INSTALL_LIBDIR=lib"
     "-DCMAKE_INSTALL_INCLUDEDIR=include"
     "-DBUILD_WITH_SOLVER=ON"
-    "-DAMDGPU_TARGETS=${rocblas.amdgpu_targets}"
+    "-DGPU_TARGETS=${rocblas.amdgpu_targets}"
+  ]
+  ++ lib.optionals (buildTests || buildBenchmarks) [
+    "-DBLA_PREFER_PKGCONFIG=ON"
+    "-DBLA_PKGCONFIG_BLAS=openblas"
+    "-DBLA_PKGCONFIG_LAPACK=openblas"
+    # test cmake doesn't seem to propagate these flags
+    "-DCMAKE_C_FLAGS=-I${openblas.dev}/include"
+    "-DCMAKE_CXX_FLAGS=-I${openblas.dev}/include"
   ]
   ++ lib.optionals buildTests [
     "-DBUILD_CLIENTS_TESTS=ON"
@@ -102,6 +117,8 @@ stdenv.mkDerivation (finalAttrs: {
     lib.optionalString buildTests ''
       mkdir -p $test/bin
       mv $out/bin/hipblas-test $test/bin
+      # CTestTestfile.cmake
+      mv $out/bin/hipblas $test/bin
     ''
     + lib.optionalString buildBenchmarks ''
       mkdir -p $benchmark/bin
@@ -109,7 +126,8 @@ stdenv.mkDerivation (finalAttrs: {
     ''
     + lib.optionalString buildSamples ''
       mkdir -p $sample/bin
-      mv $out/bin/example-* $sample/bin
+      mv $out/bin/hipblas-example-* $sample/bin
+      mv $out/bin/hipblas_* $sample/bin
     ''
     + lib.optionalString (buildTests || buildBenchmarks || buildSamples) ''
       rmdir $out/bin
