From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 075/100] spirv-tools: modernize
Date: Sun, 27 Dec 2026 00:45:57 +0000
Message-ID: <607833.patch.67c4b219b19b@nixpkgs.nixlore.dev>
In-Reply-To: <607833@nixpkgs.nixlore.dev>
References: <607833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607833/commits/67c4b219b19bac0c5511073b40333ae2da854f0d
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spirv-tools/package.nix | 23 ++++++++++++++++++++---
 1 file changed, 20 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sp/spirv-tools/package.nix b/pkgs/by-name/sp/spirv-tools/package.nix
index eafc091fd8d8..af786b16460e 100644
--- a/pkgs/by-name/sp/spirv-tools/package.nix
+++ b/pkgs/by-name/sp/spirv-tools/package.nix
@@ -11,6 +11,7 @@
   bashNonInteractive,
   re2,
   spirv-headers,
+  testers,
 }:
 
 let
@@ -28,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "SPIRV-Tools";
-    rev = "vulkan-sdk-${finalAttrs.version}";
+    tag = "vulkan-sdk-${finalAttrs.version}";
     hash = "sha256-1sJgW3fNrmXk64nsWwnVbkICUiRppoNNu08mJd7fyY0=";
   };
 
@@ -72,10 +73,10 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
 
   cmakeFlags = [
-    "-DSPIRV-Headers_SOURCE_DIR=${spirv-headers}"
+    (lib.cmakeFeature "SPIRV-Headers_SOURCE_DIR" "${spirv-headers}")
     # Avoid blanket -Werror to evade build failures on less
     # tested compilers.
-    "-DSPIRV_WERROR=OFF"
+    (lib.cmakeBool "SPIRV_WERROR" false)
     (lib.cmakeBool "SPIRV_SKIP_TESTS" (!finalAttrs.finalPackage.doCheck))
   ]
   ++ lib.optionals finalAttrs.finalPackage.doCheck [
@@ -91,6 +92,15 @@ stdenv.mkDerivation (finalAttrs: {
     "spirv-tools-test_spirv_unit_test_tools_objdump"
   ];
 
+  passthru.tests = {
+    pkg-config = testers.hasPkgConfigModules {
+      package = finalAttrs.finalPackage;
+    };
+    cmake-config = testers.hasCmakeConfigModules {
+      package = finalAttrs.finalPackage;
+    };
+  };
+
   __structuredAttrs = true;
 
   meta = {
@@ -99,5 +109,12 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.asl20;
     platforms = with lib.platforms; unix ++ windows;
     maintainers = [ lib.maintainers.ralith ];
+    pkgConfigModules = [
+      "SPIRV-Tools"
+      "SPIRV-Tools-shared"
+    ];
+    cmakeConfigModules = [
+      "SPIRV-Tools"
+    ];
   };
 })
