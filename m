From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 66/67] rocmPackages_10.miopen: remove gpuTarget filtering
Date: Mon, 07 Dec 2026 13:05:52 +0000
Message-ID: <598757.patch.10a6c1a45181@nixpkgs.nixlore.dev>
In-Reply-To: <598757@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757/commits/10a6c1a45181310dcd3971fdfb6bd29283b9c072
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207130552.MK3ralAKR7f49PXJnTTKbR2k1HGIY43krrjcHNfcDKM@z>

---
 .../rocm-modules/10/miopen/default.nix        | 22 +++----------------
 1 file changed, 3 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/rocm-modules/10/miopen/default.nix b/pkgs/development/rocm-modules/10/miopen/default.nix
index ca6454a4a1ed..f32d35968fc5 100644
--- a/pkgs/development/rocm-modules/10/miopen/default.nix
+++ b/pkgs/development/rocm-modules/10/miopen/default.nix
@@ -58,21 +58,6 @@ let
   ];
   version = "10.0";
 
-  # https://github.com/ROCm/rocm-libraries/blob/therock-10.0/projects/miopen/CMakeLists.txt#L729
-  supportedTargets = lib.intersectLists [
-    "gfx803"
-    "gfx900"
-    "gfx906"
-    "gfx908"
-    "gfx90a"
-    "gfx942"
-    "gfx950"
-    "gfx1030"
-    "gfx1100"
-    "gfx1102"
-    "gfx1201"
-  ] gpuTargets;
-
   latex = lib.optionalAttrs buildDocs (
     texliveSmall.withPackages (
       ps: with ps; [
@@ -113,7 +98,7 @@ let
     '';
 
   kdbs = lib.mapAttrs fetchKdb (
-    lib.filterAttrs (name: _: lib.elem name supportedTargets) (import ./kdbs.nix)
+    lib.filterAttrs (name: _: lib.elem name gpuTargets) (import ./kdbs.nix)
   );
 
   linkKDBsTo =
@@ -204,8 +189,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   cmakeFlags = [
-    (lib.cmakeFeature "GPU_TARGETS" (lib.concatStringsSep ";" supportedTargets))
-    (lib.cmakeFeature "GPU_ARCHS" (lib.concatStringsSep ";" supportedTargets))
+    (lib.cmakeFeature "GPU_TARGETS" (lib.concatStringsSep ";" gpuTargets))
+    (lib.cmakeFeature "GPU_ARCHS" (lib.concatStringsSep ";" gpuTargets))
     (lib.cmakeFeature "CMAKE_VERBOSE_MAKEFILE" "ON")
     (lib.cmakeFeature "CMAKE_MODULE_PATH" "${clr}/hip/cmake")
 
@@ -330,7 +315,6 @@ stdenv.mkDerivation (finalAttrs: {
     miopenTested = miopen.override { buildTests = true; };
   };
   passthru.updateScript = ./update.sh;
-  passthru.supportedTargets = supportedTargets;
 
   meta = {
     description = "Machine intelligence library for ROCm";
