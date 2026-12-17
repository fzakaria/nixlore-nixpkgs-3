From: "MunsMan" <munsman.github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maplibre-native: adding darwin support
Date: Thu, 17 Dec 2026 19:55:00 +0000
Message-ID: <603904.patch.6422fec26408@nixpkgs.nixlore.dev>
In-Reply-To: <603904@nixpkgs.nixlore.dev>
References: <603904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603904/commits/6422fec26408fee7e17c2357a245fce00fca0009
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

removing Swift as it not required for the core build

(cherry picked from commit 3365042888d1a03c4d6685ab2cb3166b1cd45761)
---
 pkgs/by-name/ma/maplibre-native/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/maplibre-native/package.nix b/pkgs/by-name/ma/maplibre-native/package.nix
index 09decf35c9d8..230bb2679bc3 100644
--- a/pkgs/by-name/ma/maplibre-native/package.nix
+++ b/pkgs/by-name/ma/maplibre-native/package.nix
@@ -91,6 +91,10 @@ stdenv.mkDerivation {
   postPatch = ''
     rm -r vendor/{boost,expected-lite,freetype,glslang,harfbuzz,nunicode,protozero,rapidjson,sqlite,unordered_dense,Vulkan-Headers,VulkanMemoryAllocator}
     rm vendor/{glslang,unordered_dense,vulkan}.cmake
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace platform/darwin/darwin.cmake \
+    --replace-fail "enable_language(OBJC OBJCXX Swift)" "enable_language(OBJC OBJCXX)"
   '';
 
   strictDeps = true;
@@ -134,7 +138,8 @@ stdenv.mkDerivation {
   # is like upstream's `linux-vulkan` preset that it builds for its releases,
   # except that the preset enables X11.
   cmakeFlags = [
-    (lib.cmakeBool "MLN_WITH_VULKAN" true)
+    (lib.cmakeBool "MLN_WITH_VULKAN" stdenv.hostPlatform.isLinux)
+    (lib.cmakeBool "MLN_WITH_METAL" stdenv.hostPlatform.isDarwin)
     (lib.cmakeBool "MLN_WITH_X11" false)
     (lib.cmakeBool "MLN_WITH_WAYLAND" false)
     (lib.cmakeBool "MLN_WITH_GLFW" false)
@@ -165,6 +170,6 @@ stdenv.mkDerivation {
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [ ericson2314 ];
     teams = [ lib.teams.geospatial ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 }
