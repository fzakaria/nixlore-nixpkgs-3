From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] spirv-tools: modernize
Date: Wed, 16 Dec 2026 00:11:44 +0000
Message-ID: <603006.patch.e450644c0858@nixpkgs.nixlore.dev>
In-Reply-To: <603006@nixpkgs.nixlore.dev>
References: <603006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603006/commits/e450644c0858cf5d0c82dc9c1d442ece1aeda704
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spirv-tools/package.nix | 23 ++++++++++++++++++++---
 1 file changed, 20 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sp/spirv-tools/package.nix b/pkgs/by-name/sp/spirv-tools/package.nix
index 993b1788c7df..7d53c9a5d1dd 100644
--- a/pkgs/by-name/sp/spirv-tools/package.nix
+++ b/pkgs/by-name/sp/spirv-tools/package.nix
@@ -10,6 +10,7 @@
   bashNonInteractive,
   re2,
   spirv-headers,
+  testers,
 }:
 
 let
@@ -27,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "SPIRV-Tools";
-    rev = "vulkan-sdk-${finalAttrs.version}";
+    tag = "vulkan-sdk-${finalAttrs.version}";
     hash = "sha256-EYMtZe3gcskWKgJ1VTS89poc/RyuzmcnJiOys5qfrwU=";
   };
 
@@ -65,10 +66,10 @@ stdenv.mkDerivation (finalAttrs: {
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
@@ -84,6 +85,15 @@ stdenv.mkDerivation (finalAttrs: {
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
@@ -92,5 +102,12 @@ stdenv.mkDerivation (finalAttrs: {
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
