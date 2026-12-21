From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] vulkan-tools: modernize
Date: Mon, 21 Dec 2026 12:26:25 +0000
Message-ID: <605492.patch.b388f69d4ec0@nixpkgs.nixlore.dev>
In-Reply-To: <605492@nixpkgs.nixlore.dev>
References: <605492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605492/commits/b388f69d4ec09e6ec1517438c432444f44e8a7c8
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CMake read the wayland-scanner executable path from wayland-scanner.pc,
which pkg-config only finds for the host platform. Cross builds worked
around this by pointing PKG_CONFIG_PATH at the build platform's file.
Patch CMake to find the executable on PATH instead.

wayland-scanner stays in nativeBuildInputs for the executable. It is
also added to buildInputs because CMake still reads the location of
wayland.xml from its pkg-config file.
---
 pkgs/by-name/vu/vulkan-tools/package.nix      | 36 +++++++++++--------
 .../wayland-scanner-find-program.patch        | 13 +++++++
 .../vu/vulkan-tools/wayland-scanner.patch     | 17 ---------
 .../wayland-xml-from-scanner.patch            | 17 +++++++++
 4 files changed, 52 insertions(+), 31 deletions(-)
 create mode 100644 pkgs/by-name/vu/vulkan-tools/wayland-scanner-find-program.patch
 delete mode 100644 pkgs/by-name/vu/vulkan-tools/wayland-scanner.patch
 create mode 100644 pkgs/by-name/vu/vulkan-tools/wayland-xml-from-scanner.patch

diff --git a/pkgs/by-name/vu/vulkan-tools/package.nix b/pkgs/by-name/vu/vulkan-tools/package.nix
index 06e820c6250d..8ab29e4a42b3 100644
--- a/pkgs/by-name/vu/vulkan-tools/package.nix
+++ b/pkgs/by-name/vu/vulkan-tools/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  buildPackages,
   cmake,
   pkg-config,
   python3,
@@ -22,18 +21,29 @@
   moltenvk,
 }:
 
-stdenv.mkDerivation rec {
+let
+  libraryPath = lib.strings.makeLibraryPath [ vulkan-loader ];
+in
+stdenv.mkDerivation (finalAttrs: {
   pname = "vulkan-tools";
   version = "1.4.363.0";
 
   src = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "Vulkan-Tools";
-    rev = "vulkan-sdk-${version}";
+    tag = "vulkan-sdk-${finalAttrs.version}";
     hash = "sha256-N0N4ORT1gNe3SWu28498j/UzACBxgkVujTADhegBWIs=";
   };
 
-  patches = [ ./wayland-scanner.patch ];
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  patches = [
+    # https://github.com/KhronosGroup/Vulkan-Tools/pull/1304
+    ./wayland-scanner-find-program.patch
+    # https://github.com/KhronosGroup/Vulkan-Tools/pull/1305
+    ./wayland-xml-from-scanner.patch
+  ];
 
   nativeBuildInputs = [
     cmake
@@ -47,6 +57,7 @@ stdenv.mkDerivation rec {
     vulkan-headers
     vulkan-loader
     vulkan-volk
+    wayland-scanner
   ]
   ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
     libffi
@@ -63,25 +74,21 @@ stdenv.mkDerivation rec {
     moltenvk.dev
   ];
 
-  libraryPath = lib.strings.makeLibraryPath [ vulkan-loader ];
-
   dontPatchELF = true;
 
-  env.PKG_CONFIG_PATH = "${lib.getDev buildPackages.wayland-scanner}/lib/pkgconfig";
-
   cmakeFlags = [
     # Don't build the mock ICD as it may get used instead of other drivers, if installed
-    "-DBUILD_ICD=OFF"
+    (lib.cmakeBool "BUILD_ICD" false)
     # vulkaninfo loads libvulkan using dlopen, so we have to add it manually to RPATH
-    "-DCMAKE_INSTALL_RPATH=${libraryPath}"
-    "-DGLSLANG_INSTALL_DIR=${glslang}"
+    (lib.cmakeFeature "CMAKE_INSTALL_RPATH" libraryPath)
+    (lib.cmakeFeature "GLSLANG_INSTALL_DIR" "${glslang}")
     # Hide dev warnings that are useless for packaging
     "-Wno-dev"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    "-DMOLTENVK_REPO_ROOT=${moltenvk}/share/vulkan/icd.d"
+    (lib.cmakeFeature "MOLTENVK_REPO_ROOT" "${moltenvk}/share/vulkan/icd.d")
     # Don’t build the cube demo because it requires `ibtool`, which is not available in nixpkgs.
-    "-DBUILD_CUBE=OFF"
+    (lib.cmakeBool "BUILD_CUBE" false)
   ];
 
   meta = {
@@ -92,8 +99,9 @@ stdenv.mkDerivation rec {
       use of the Vulkan API.
     '';
     homepage = "https://github.com/KhronosGroup/Vulkan-Tools";
+    changelog = "https://github.com/KhronosGroup/Vulkan-Tools/releases/tag/${finalAttrs.src.tag}";
     platforms = lib.platforms.unix;
     license = lib.licenses.asl20;
     maintainers = [ lib.maintainers.ralith ];
   };
-}
+})
diff --git a/pkgs/by-name/vu/vulkan-tools/wayland-scanner-find-program.patch b/pkgs/by-name/vu/vulkan-tools/wayland-scanner-find-program.patch
new file mode 100644
index 000000000000..96d7fa7236ec
--- /dev/null
+++ b/pkgs/by-name/vu/vulkan-tools/wayland-scanner-find-program.patch
@@ -0,0 +1,13 @@
+diff --git a/cube/CMakeLists.txt b/cube/CMakeLists.txt
+index 7c9b778..b715b53 100644
+--- a/cube/CMakeLists.txt
++++ b/cube/CMakeLists.txt
+@@ -100,7 +100,7 @@ if (CMAKE_SYSTEM_NAME MATCHES "Linux|BSD|GNU")
+         pkg_get_variable(WAYLAND_INCLUDE_DIRS wayland-client includedir)
+ 
+         pkg_check_modules(WAYLAND_SCANNER REQUIRED wayland-scanner)
+-        pkg_get_variable(WAYLAND_SCANNER_EXECUTABLE wayland-scanner wayland_scanner)
++        find_program(WAYLAND_SCANNER_EXECUTABLE wayland-scanner REQUIRED)
+         message(DEBUG "WAYLAND_SCANNER_EXECUTABLE = ${WAYLAND_SCANNER_EXECUTABLE}")
+ 
+         pkg_get_variable(WAYLAND_CLIENT_PATH wayland-client pkgdatadir)
diff --git a/pkgs/by-name/vu/vulkan-tools/wayland-scanner.patch b/pkgs/by-name/vu/vulkan-tools/wayland-scanner.patch
deleted file mode 100644
index cd5b56c10d04..000000000000
--- a/pkgs/by-name/vu/vulkan-tools/wayland-scanner.patch
+++ /dev/null
@@ -1,17 +0,0 @@
-diff --git a/cube/CMakeLists.txt b/cube/CMakeLists.txt
-index 4ecd3e36..17dc3f2e 100644
---- a/cube/CMakeLists.txt
-+++ b/cube/CMakeLists.txt
-@@ -96,9 +96,9 @@ if (CMAKE_SYSTEM_NAME MATCHES "Linux|BSD|GNU")
-         pkg_get_variable(WAYLAND_SCANNER_EXECUTABLE wayland-scanner wayland_scanner)
-         message(DEBUG "WAYLAND_SCANNER_EXECUTABLE = ${WAYLAND_SCANNER_EXECUTABLE}")
-
--        pkg_get_variable(WAYLAND_CLIENT_PATH wayland-client pkgdatadir)
--        message(DEBUG "WAYLAND_CLIENT_PATH = ${WAYLAND_CLIENT_PATH}")
--        set(WAYLAND_CODE_PROTOCOL ${WAYLAND_CLIENT_PATH}/wayland.xml)
-+        pkg_get_variable(WAYLAND_SCANNER_PATH wayland-scanner pkgdatadir)
-+        message(DEBUG "WAYLAND_SCANNER_PATH = ${WAYLAND_SCANNER_PATH}")
-+        set(WAYLAND_CODE_PROTOCOL ${WAYLAND_SCANNER_PATH}/wayland.xml)
-
-         pkg_get_variable(WAYLAND_PROTOCOLS_PATH wayland-protocols pkgdatadir)
-         message(DEBUG "WAYLAND_PROTOCOLS_PATH = ${WAYLAND_PROTOCOLS_PATH}")
diff --git a/pkgs/by-name/vu/vulkan-tools/wayland-xml-from-scanner.patch b/pkgs/by-name/vu/vulkan-tools/wayland-xml-from-scanner.patch
new file mode 100644
index 000000000000..a26cd986c210
--- /dev/null
+++ b/pkgs/by-name/vu/vulkan-tools/wayland-xml-from-scanner.patch
@@ -0,0 +1,17 @@
+diff --git a/cube/CMakeLists.txt b/cube/CMakeLists.txt
+index b715b53..b7f01d8 100644
+--- a/cube/CMakeLists.txt
++++ b/cube/CMakeLists.txt
+@@ -103,9 +103,9 @@ if (CMAKE_SYSTEM_NAME MATCHES "Linux|BSD|GNU")
+         find_program(WAYLAND_SCANNER_EXECUTABLE wayland-scanner REQUIRED)
+         message(DEBUG "WAYLAND_SCANNER_EXECUTABLE = ${WAYLAND_SCANNER_EXECUTABLE}")
+ 
+-        pkg_get_variable(WAYLAND_CLIENT_PATH wayland-client pkgdatadir)
+-        message(DEBUG "WAYLAND_CLIENT_PATH = ${WAYLAND_CLIENT_PATH}")
+-        set(WAYLAND_CODE_PROTOCOL ${WAYLAND_CLIENT_PATH}/wayland.xml)
++        pkg_get_variable(WAYLAND_SCANNER_PATH wayland-scanner pkgdatadir)
++        message(DEBUG "WAYLAND_SCANNER_PATH = ${WAYLAND_SCANNER_PATH}")
++        set(WAYLAND_CODE_PROTOCOL ${WAYLAND_SCANNER_PATH}/wayland.xml)
+ 
+         pkg_check_modules(WAYLAND_PROTOCOLS REQUIRED wayland-protocols)
+         pkg_get_variable(WAYLAND_PROTOCOLS_PATH wayland-protocols pkgdatadir)
