From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qcm: drop
Date: Sun, 27 Dec 2026 18:39:40 +0000
Message-ID: <608162.patch.2b5b9a0aa425@nixpkgs.nixlore.dev>
In-Reply-To: <608162@nixpkgs.nixlore.dev>
References: <608162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608162/commits/2b5b9a0aa425aa83dfa9f16a23195bf30b9a10cc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
(cherry picked from commit 8e1f4f2bb54806aefae1a22316ea74fcd6b050ce)
---
 pkgs/by-name/qc/qcm/package.nix               | 58 -------------------
 pkgs/by-name/qc/qcm/remove_cubeb_vendor.patch | 33 -----------
 pkgs/top-level/aliases.nix                    |  1 +
 3 files changed, 1 insertion(+), 91 deletions(-)
 delete mode 100644 pkgs/by-name/qc/qcm/package.nix
 delete mode 100644 pkgs/by-name/qc/qcm/remove_cubeb_vendor.patch

diff --git a/pkgs/by-name/qc/qcm/package.nix b/pkgs/by-name/qc/qcm/package.nix
deleted file mode 100644
index 018f14af9890..000000000000
--- a/pkgs/by-name/qc/qcm/package.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  pkg-config,
-  qt6,
-  curl,
-  ffmpeg,
-  cubeb,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "qcm";
-  version = "1.1.2";
-
-  src = fetchFromGitHub {
-    owner = "hypengw";
-    repo = "Qcm";
-    tag = "v${finalAttrs.version}";
-    fetchSubmodules = true;
-    hash = "sha256-41GsG+NKCMw+LuRUf31ilRso/SkKYVV3IrMSviOZdWs=";
-  };
-
-  patches = [
-    ./remove_cubeb_vendor.patch
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    qt6.wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    qt6.qtbase
-    qt6.qtdeclarative
-    qt6.qtsvg
-    qt6.qtwayland
-    curl
-    ffmpeg
-    cubeb
-  ];
-
-  # Correct qml import path
-  postInstall = ''
-    mv $out/lib/qt6 $out/lib/qt-6
-  '';
-
-  meta = {
-    description = "Unofficial Qt client for netease cloud music";
-    homepage = "https://github.com/hypengw/Qcm";
-    license = lib.licenses.gpl2Plus;
-    mainProgram = "Qcm";
-    maintainers = with lib.maintainers; [ aleksana ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/by-name/qc/qcm/remove_cubeb_vendor.patch b/pkgs/by-name/qc/qcm/remove_cubeb_vendor.patch
deleted file mode 100644
index 298424856414..000000000000
--- a/pkgs/by-name/qc/qcm/remove_cubeb_vendor.patch
+++ /dev/null
@@ -1,33 +0,0 @@
-diff --git a/player/CMakeLists.txt b/player/CMakeLists.txt
-index c160e10..62c2611 100644
---- a/player/CMakeLists.txt
-+++ b/player/CMakeLists.txt
-@@ -25,4 +25,4 @@ target_include_directories(
- target_link_libraries(
-   player
-   PUBLIC core error asio_helper PkgConfig::LIBAV
--  PRIVATE ctre cubeb::cubeb)
-+  PRIVATE ctre cubeb)
-diff --git a/third_party/CMakeLists.txt b/third_party/CMakeLists.txt
-index 45345d3..f797b48 100644
---- a/third_party/CMakeLists.txt
-+++ b/third_party/CMakeLists.txt
-@@ -41,10 +41,7 @@ option(USE_SANITIZERS "" OFF)
- set(USE_WINMM
-     OFF
-     CACHE BOOL "")
--add_subdirectory(cubeb EXCLUDE_FROM_ALL)
--set_property(TARGET cubeb PROPERTY MSVC_RUNTIME_LIBRARY
--                                   "MultiThreaded$<$<CONFIG:Debug>:Debug>")
--add_library(cubeb::cubeb ALIAS cubeb)
-+find_package(cubeb REQUIRED)
- 
- option(KDSingleApplication_QT6 "" ON)
- option(KDSingleApplication_STATIC "" ON)
-@@ -55,4 +52,4 @@ add_subdirectory(KDSingleApplication)
- 
- 
- add_library(pegtl INTERFACE)
--target_include_directories(pegtl INTERFACE PEGTL/include)
-\ No newline at end of file
-+target_include_directories(pegtl INTERFACE PEGTL/include)
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index d99f38b8498c..da3f9e155ce2 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2374,6 +2374,7 @@ mapAliases {
   q2pro = throw "'q2pro' has been removed as upstream repository was deleted and no direct active forks were available."; # Added 2025-12-27
   qbz = throw "'qbz' has been removed at the request of the upstream maintainer; the source is no longer available"; # Added 2026-09-18
   qcachegrind = throw "'qcachegrind' has been removed, as it depends on KDE Gear 5, which has reached EOL"; # Added 2025-08-20
+  qcm = throw "'qcm' has been removed due to being unmaintained in nixpkgs"; # Added 2026-12-25
   qes = throw "'qes' has been removed, as it has been merged into shkd"; # Added 2025-12-21
   qflipper = throw "'qflipper' has been renamed to/replaced by 'qFlipper'"; # Converted to throw 2025-10-27
   qgo = throw "'qgo' has been removed because upstream no longer develops it"; # Added 2026-09-02
