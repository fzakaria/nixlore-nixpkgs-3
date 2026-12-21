From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] vulkan-tools: remove unused deps
Date: Mon, 21 Dec 2026 12:26:26 +0000
Message-ID: <605492.patch.819d74faa376@nixpkgs.nixlore.dev>
In-Reply-To: <605492@nixpkgs.nixlore.dev>
References: <605492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605492/commits/819d74faa3761b13c88d7b6942a9f64342a7b91c
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Volk is removed in KhronosGroup/Vulkan-Tools@682e42f. Python is "needed
for working on generated code, and helping grab dependencies", neither
of which is relevant here.

glslang is only used when COMPILE_CUBE_SHADERS is on. That code reads
GLSLANG_INSTALL_DIR from the environment, so the CMake flag of that name
has had no effect.

MOLTENVK_REPO_ROOT is only read when building the cube demo, which is
disabled on Darwin.
---
 pkgs/by-name/vu/vulkan-tools/package.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/by-name/vu/vulkan-tools/package.nix b/pkgs/by-name/vu/vulkan-tools/package.nix
index 8ab29e4a42b3..82583b8ba327 100644
--- a/pkgs/by-name/vu/vulkan-tools/package.nix
+++ b/pkgs/by-name/vu/vulkan-tools/package.nix
@@ -4,8 +4,6 @@
   fetchFromGitHub,
   cmake,
   pkg-config,
-  python3,
-  glslang,
   libffi,
   libx11,
   libxau,
@@ -14,7 +12,6 @@
   libxrandr,
   vulkan-headers,
   vulkan-loader,
-  vulkan-volk,
   wayland,
   wayland-protocols,
   wayland-scanner,
@@ -48,15 +45,12 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     pkg-config
-    python3
     wayland-scanner
   ];
 
   buildInputs = [
-    glslang
     vulkan-headers
     vulkan-loader
-    vulkan-volk
     wayland-scanner
   ]
   ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
@@ -81,12 +75,10 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "BUILD_ICD" false)
     # vulkaninfo loads libvulkan using dlopen, so we have to add it manually to RPATH
     (lib.cmakeFeature "CMAKE_INSTALL_RPATH" libraryPath)
-    (lib.cmakeFeature "GLSLANG_INSTALL_DIR" "${glslang}")
     # Hide dev warnings that are useless for packaging
     "-Wno-dev"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    (lib.cmakeFeature "MOLTENVK_REPO_ROOT" "${moltenvk}/share/vulkan/icd.d")
     # Don’t build the cube demo because it requires `ibtool`, which is not available in nixpkgs.
     (lib.cmakeBool "BUILD_CUBE" false)
   ];
