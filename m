From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 50/67] rocmPackages_10.rocsolver: 7.2.4 -> 10.0
Date: Mon, 07 Dec 2026 13:05:36 +0000
Message-ID: <598757.patch.41f935ec5ce7@nixpkgs.nixlore.dev>
In-Reply-To: <598757@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757/commits/41f935ec5ce7ed4aef2be4c78a3267e9db91bde2
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207130536.nq-gkWuZVaC2ts2EcItlnlIVQq0PQJfIp-TkeurYrFM@z>

Removed manually defined targets list so the package defaults are used
intstead. For 10.0 the library still has not migrated to GPU_TARGETS
from AMDGPU_TARGETS
See: https://github.com/ROCm/rocm-libraries/blob/therock-10.0/projects/rocsolver/CMakeLists.txt#L173
---
 pkgs/development/rocm-modules/10/default.nix  |  2 +-
 .../rocm-modules/10/rocsolver/default.nix     | 30 ++++++-------------
 2 files changed, 10 insertions(+), 22 deletions(-)

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index 2dfee1a143c2..bce9a004f87c 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -147,7 +147,7 @@ let
 
       rocblas = self.callPackage ./rocblas { };
 
-      #rocsolver = self.callPackage ./rocsolver { };
+      rocsolver = self.callPackage ./rocsolver { };
 
       rocwmma = self.callPackage ./rocwmma { };
 
diff --git a/pkgs/development/rocm-modules/10/rocsolver/default.nix b/pkgs/development/rocm-modules/10/rocsolver/default.nix
index a70d06e30efc..0ac31f1879a8 100644
--- a/pkgs/development/rocm-modules/10/rocsolver/default.nix
+++ b/pkgs/development/rocm-modules/10/rocsolver/default.nix
@@ -15,29 +15,14 @@
   lapack-reference,
   buildTests ? false,
   buildBenchmarks ? false,
-  gpuTargets ? (
-    clr.localGpuTargets or [
-      "gfx900"
-      "gfx906"
-      "gfx908"
-      "gfx90a"
-      "gfx942"
-      "gfx1010"
-      "gfx1030"
-      "gfx1100"
-      "gfx1101"
-      "gfx1102"
-      "gfx1150"
-      "gfx1151"
-      "gfx1200"
-      "gfx1201"
-    ]
-  ),
+  gpuTargets ? (clr.localGpuTargets or [ ]),
+  # for tests
+  rocsolver
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocsolver${clr.gpuArchSuffix}";
-  version = "7.2.4";
+  version = "10.0";
 
   outputs = [
     "out"
@@ -52,12 +37,12 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-libraries";
-    tag = "rocm-${finalAttrs.version}";
+    tag = "therock-${finalAttrs.version}";
     sparseCheckout = [
       "projects/rocsolver"
       "shared"
     ];
-    hash = "sha256-n+Y8RheA0UYeSfpvOw5zfwe4VAW5hsKjlCXtBceGhf0=";
+    hash = "sha256-JvY6zOgUMSeVNYP4VVvoXx8CcMv/6uQy1tb7BpsxcSg=";
   };
   sourceRoot = "${finalAttrs.src.name}/projects/rocsolver";
 
@@ -97,6 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
     "-DCMAKE_INSTALL_INCLUDEDIR=include"
   ]
   ++ lib.optionals (gpuTargets != [ ]) [
+    #https://github.com/ROCm/rocm-libraries/blob/therock-10.0/projects/rocsolver/CMakeLists.txt#L173
     "-DAMDGPU_TARGETS=${lib.concatStringsSep ";" gpuTargets}"
   ]
   ++ lib.optionals buildTests [
@@ -110,6 +96,7 @@ stdenv.mkDerivation (finalAttrs: {
     lib.optionalString buildTests ''
       mkdir -p $test/bin
       mv $out/bin/rocsolver-test $test/bin
+      mv $out/bin/rocsolver $test/bin
     ''
     + lib.optionalString buildBenchmarks ''
       mkdir -p $benchmark/bin
@@ -120,6 +107,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
 
   passthru.updateScript = rocmUpdateScript { inherit finalAttrs; };
+  passthru.tests.rocsovlerTested = rocsolver.override{ buildTests = true; buildBenchmarks = true; };
 
   requiredSystemFeatures = [ "big-parallel" ];
 
