From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] spirv-tools: 1.4.363.0 -> 1.4.370.0
Date: Wed, 16 Dec 2026 19:15:34 +0000
Message-ID: <603363.patch.37094db21944@nixpkgs.nixlore.dev>
In-Reply-To: <603363@nixpkgs.nixlore.dev>
References: <603363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603363/commits/37094db21944a58c4a96b4f2bf01aad1e4d1970d
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/KhronosGroup/SPIRV-Tools/compare/vulkan-sdk-1.4.363.0...vulkan-sdk-1.4.370.0
---
 pkgs/by-name/sp/spirv-tools/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sp/spirv-tools/package.nix b/pkgs/by-name/sp/spirv-tools/package.nix
index e59feabbbff5..a6b07b851e66 100644
--- a/pkgs/by-name/sp/spirv-tools/package.nix
+++ b/pkgs/by-name/sp/spirv-tools/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   abseil-cpp,
   cmake,
   ctestCheckHook,
@@ -21,18 +22,24 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "spirv-tools";
-  version = "1.4.363.0";
+  version = "1.4.370.0";
 
   src = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "SPIRV-Tools";
     rev = "vulkan-sdk-${finalAttrs.version}";
-    hash = "sha256-EYMtZe3gcskWKgJ1VTS89poc/RyuzmcnJiOys5qfrwU=";
+    hash = "sha256-1sJgW3fNrmXk64nsWwnVbkICUiRppoNNu08mJd7fyY0=";
   };
 
   patches = [
     # https://github.com/KhronosGroup/SPIRV-Tools/pull/6483
     ./0001-Fix-generated-pkg-config-modules-with-absolute-insta.patch
+
+    # backport validation for SPV_AMDX_multi_level_acceleration_structure so glslang tests pass
+    (fetchpatch {
+      url = "https://github.com/KhronosGroup/SPIRV-Tools/commit/bae21b0eccf2959ae63addd37723403a30eb1070.diff";
+      hash = "sha256-48wKxJw88yUFkCPvQ4a3bf+onxtOt0cUQypQmCh+sD0=";
+    })
   ]
   # The cmake options are sufficient for turning on static building, but not
   # for disabling shared building, just trim the shared lib from the CMake
