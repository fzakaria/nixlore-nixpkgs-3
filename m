From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 46/67] rocmPackages_10.rocsparse: 7.2.4 -> 10.0
Date: Mon, 07 Dec 2026 13:05:32 +0000
Message-ID: <598757.patch.3a81a249371c@nixpkgs.nixlore.dev>
In-Reply-To: <598757@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757/commits/3a81a249371c80c322bc326b72dfd4d87495f531
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207130532.WIvdG2VdyhCfuJn2X3Vl7rlWXhpkWsZnYfRdhPyuIlo@z>

---
 pkgs/development/rocm-modules/10/default.nix    |  2 +-
 .../rocm-modules/10/rocsparse/default.nix       | 17 +++++++++++------
 2 files changed, 12 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index 7786d38edf5c..b7bb0c8da2cc 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -112,7 +112,7 @@ let
 
       rocprim = self.callPackage ./rocprim { };
 
-      #rocsparse = self.callPackage ./rocsparse { };
+      rocsparse = self.callPackage ./rocsparse { };
 
       rocthrust = self.callPackage ./rocthrust { };
 
diff --git a/pkgs/development/rocm-modules/10/rocsparse/default.nix b/pkgs/development/rocm-modules/10/rocsparse/default.nix
index db7b0b156850..ceaca95d61ad 100644
--- a/pkgs/development/rocm-modules/10/rocsparse/default.nix
+++ b/pkgs/development/rocm-modules/10/rocsparse/default.nix
@@ -9,6 +9,7 @@
   rocprim,
   rocblas,
   clr,
+  roctracer,
   gfortran,
   gtest,
   boost,
@@ -16,11 +17,13 @@
   buildTests ? false,
   buildBenchmarks ? false, # Seems to depend on tests
   gpuTargets ? clr.localGpuTargets or clr.gpuTargets,
+  # for tests
+  rocsparse,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocsparse${clr.gpuArchSuffix}";
-  version = "7.2.4";
+  version = "10.0";
 
   outputs = [
     "out"
@@ -35,12 +38,12 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-libraries";
-    tag = "rocm-${finalAttrs.version}";
+    tag = "therock-${finalAttrs.version}";
     sparseCheckout = [
       "projects/rocsparse"
       "shared"
     ];
-    hash = "sha256-hkfBTcLig39al2w8zFTSQQnouaou9wlD6VlvIyFTNMg=";
+    hash = "sha256-EJMDypjRu/+v5aj21TAKWpCUsdL80mnEYHCZCf7LpVw=";
   };
   sourceRoot = "${finalAttrs.src.name}/projects/rocsparse";
 
@@ -55,6 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     rocprim
     rocblas
+    roctracer
   ]
   ++ lib.optionals (buildTests || buildBenchmarks) [
     gtest
@@ -72,11 +76,11 @@ stdenv.mkDerivation (finalAttrs: {
     "-DCMAKE_INSTALL_INCLUDEDIR=include"
   ]
   ++ lib.optionals (gpuTargets != [ ]) [
-    "-DAMDGPU_TARGETS=${lib.concatStringsSep ";" gpuTargets}"
+    "-DGPU_TARGETS=${lib.concatStringsSep ";" gpuTargets}"
   ]
   ++ lib.optionals (buildTests || buildBenchmarks) [
     "-DBUILD_CLIENTS_TESTS=ON"
-    "-DCMAKE_MATRICES_DIR=/build/source/matrices"
+    "-DCMAKE_MATRICES_DIR=matrices"
     "-Dpython=python3"
   ]
   ++ lib.optionals buildBenchmarks [
@@ -135,7 +139,7 @@ stdenv.mkDerivation (finalAttrs: {
       mkdir -p $test/bin
       mv $out/bin/* $test/bin
       rm $test/bin/rocsparse-bench || true
-      mv /build/source/matrices $test
+      mv /build/source/projects/rocsparse/matrices $test
       rmdir $out/bin
     '';
 
@@ -147,6 +151,7 @@ stdenv.mkDerivation (finalAttrs: {
     };
 
     updateScript = rocmUpdateScript { inherit finalAttrs; };
+    tests.rocsparseTested = rocsparse.override{ buildTests = true; buildBenchmarks = true; };
   };
 
   meta = {
