From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/67] rocmPackages_10.rocblas: 7.2.4 -> 10.0
Date: Mon, 07 Dec 2026 13:05:31 +0000
Message-ID: <598757.patch.0ac5ee5cf7ca@nixpkgs.nixlore.dev>
In-Reply-To: <598757@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757/commits/0ac5ee5cf7ca719f9cc020698eaead5fc9799f38
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207130531.UM5U0GYI8HjSrDqMSuQmoJ-l7Tgk0yAmEhY5STXyhDk@z>

---
 pkgs/development/rocm-modules/10/default.nix  |  2 +-
 .../rocm-modules/10/rocblas/default.nix       | 28 ++++++++-----------
 2 files changed, 12 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index a2f26b1bd4b8..7786d38edf5c 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -145,7 +145,7 @@ let
           ;
       };
 
-      #rocblas = self.callPackage ./rocblas { };
+      rocblas = self.callPackage ./rocblas { };
 
       #rocsolver = self.callPackage ./rocsolver { };
 
diff --git a/pkgs/development/rocm-modules/10/rocblas/default.nix b/pkgs/development/rocm-modules/10/rocblas/default.nix
index 0e9d0485a2c6..b85a562f3b52 100644
--- a/pkgs/development/rocm-modules/10/rocblas/default.nix
+++ b/pkgs/development/rocm-modules/10/rocblas/default.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   rocmUpdateScript,
   cmake,
   rocm-cmake,
@@ -23,16 +22,18 @@
   hipblas-common,
   hipblaslt,
   python3Packages,
-  rocm-smi,
+  amdsmi,
   pkg-config,
   removeReferencesTo,
   buildTensile ? true,
-  buildTests ? true,
-  buildBenchmarks ? true,
+  buildTests ? false,
+  buildBenchmarks ? false,
   tensileSepArch ? true,
   tensileLazyLib ? true,
   withHipBlasLt ? true,
   gpuTargets ? (clr.localGpuTargets or clr.gpuTargets),
+  # for tests
+  rocblas
 }:
 
 let
@@ -40,17 +41,17 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocblas${clr.gpuArchSuffix}";
-  version = "7.2.4";
+  version = "10.0";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-libraries";
-    tag = "rocm-${finalAttrs.version}";
+    tag = "therock-${finalAttrs.version}";
     sparseCheckout = [
       "projects/rocblas"
       "shared"
     ];
-    hash = "sha256-wrjcr2ASSF+bk5atjvKfIYSbg+vevo/a2W2ca9Nft/4=";
+    hash = "sha256-8LdII9gSFxuBeJwfQgOW+1/M33nbuR6TwcrD4k6W0Oo=";
   };
   sourceRoot = "${finalAttrs.src.name}/projects/rocblas";
 
@@ -89,7 +90,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals (buildTests || buildBenchmarks) [
     gtest
     gfortran
-    rocm-smi
+    amdsmi
   ]
   ++ lib.optionals (buildTensile || buildTests || buildBenchmarks) [
     python3Packages.pyyaml
@@ -139,15 +140,6 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "Tensile_LAZY_LIBRARY_LOADING" tensileLazyLib)
   ];
 
-  patches = [
-    (fetchpatch {
-      name = "Extend-rocBLAS-HIP-ISA-compatibility.patch";
-      url = "https://github.com/GZGavinZhao/rocm-libraries/commit/49f21f3cfe7eb4b8ac724eef81fa2cae97a3c22e.patch";
-      hash = "sha256-vAVVpTwt49lGHu2YopR1X68v5LwFOjUYuSC4ucBpFGg=";
-      relative = "projects/rocblas";
-    })
-  ];
-
   # Pass $NIX_BUILD_CORES to Tensile
   postPatch = ''
     substituteInPlace cmake/build-options.cmake \
@@ -181,6 +173,7 @@ stdenv.mkDerivation (finalAttrs: {
     ''
     + lib.optionalString buildTests ''
       moveToOutput "bin/*test*" "$test"
+      moveToOutput "bin/rocblas" "$test"
       cp "$out/bin/"*.{yaml,txt} "$test/bin"
     ''
     + ''
@@ -193,6 +186,7 @@ stdenv.mkDerivation (finalAttrs: {
   passthru = {
     amdgpu_targets = gpuTargets';
     updateScript = rocmUpdateScript { inherit finalAttrs; };
+    tests.roblasTested = rocblas.override{ buildTests = true; buildBenchmarks = true; };
   };
 
   enableParallelBuilding = true;
