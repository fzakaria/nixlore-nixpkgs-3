From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] vulkan-tools: remove unused deps
Date: Mon, 21 Dec 2026 12:26:26 +0000
Message-ID: <605492.patch.06243db70ce0@nixpkgs.nixlore.dev>
In-Reply-To: <605492@nixpkgs.nixlore.dev>
References: <605492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605492/commits/06243db70ce04ca9861c231f76d094dc349c1375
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
---
 pkgs/by-name/vu/vulkan-tools/package.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/by-name/vu/vulkan-tools/package.nix b/pkgs/by-name/vu/vulkan-tools/package.nix
index aa72d792babf..a22c601f3333 100644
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
@@ -81,7 +75,6 @@ stdenv.mkDerivation (finalAttrs: {
     "-DBUILD_ICD=OFF"
     # vulkaninfo loads libvulkan using dlopen, so we have to add it manually to RPATH
     "-DCMAKE_INSTALL_RPATH=${libraryPath}"
-    "-DGLSLANG_INSTALL_DIR=${glslang}"
     # Hide dev warnings that are useless for packaging
     "-Wno-dev"
   ]
