From: "Loong" <git@loongw.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] maa-assistant-arknights: 6.20.0 -> 6.22.0
Date: Sun, 18 Oct 2026 21:40:24 +0000
Message-ID: <575756.patch.c64463e66914@nixpkgs.nixlore.dev>
In-Reply-To: <575756@nixpkgs.nixlore.dev>
References: <575756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575756/commits/c64463e669148b6c5d92a7c2fb48864415777335
X-GitHub-Login: wangl-cc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261018214024.f6fZ7Lw4P6--uMHaKfiEnTgA4Z4KQE9unYfBKE_C4VE@z>

Update MaaUtils and FastDeploy to the revisions used by MaaDeps 2.15.1. Drop the missing include, CoreML, Boost.Process v1, libc++ and installed-header fixes now included upstream.

Assisted-by: OpenAI Codex (GPT-6)
---
 .../boost-process-v1.patch                      | 17 -----------------
 .../fastdeploy-ppocr.nix                        | 16 ++++++----------
 .../missing-unordered-map-include.patch         | 10 ----------
 .../ma/maa-assistant-arknights/package.nix      |  4 ----
 .../by-name/ma/maa-assistant-arknights/pin.json |  8 ++++----
 5 files changed, 10 insertions(+), 45 deletions(-)
 delete mode 100644 pkgs/by-name/ma/maa-assistant-arknights/boost-process-v1.patch
 delete mode 100644 pkgs/by-name/ma/maa-assistant-arknights/missing-unordered-map-include.patch

diff --git a/pkgs/by-name/ma/maa-assistant-arknights/boost-process-v1.patch b/pkgs/by-name/ma/maa-assistant-arknights/boost-process-v1.patch
deleted file mode 100644
index 8088166d7353..000000000000
--- a/pkgs/by-name/ma/maa-assistant-arknights/boost-process-v1.patch
+++ /dev/null
@@ -1,17 +0,0 @@
---- a/src/MaaUtils/include/MaaUtils/IOStream/BoostIO.hpp
-+++ b/src/MaaUtils/include/MaaUtils/IOStream/BoostIO.hpp
-@@ -1,10 +1,11 @@
- #pragma once
- 
- #define BOOST_PROCESS_USE_STD_FS 1
-+#define BOOST_PROCESS_VERSION 1
- 
- #include <boost/asio.hpp>
--#include <boost/process.hpp>
-+#include <boost/process/v1.hpp>
- #ifdef _WIN32
--#include <boost/process/extend.hpp>
--#include <boost/process/windows.hpp>
-+#include <boost/process/v1/extend.hpp>
-+#include <boost/process/v1/windows.hpp>
- #endif
diff --git a/pkgs/by-name/ma/maa-assistant-arknights/fastdeploy-ppocr.nix b/pkgs/by-name/ma/maa-assistant-arknights/fastdeploy-ppocr.nix
index 090f846200b2..e4034109d712 100644
--- a/pkgs/by-name/ma/maa-assistant-arknights/fastdeploy-ppocr.nix
+++ b/pkgs/by-name/ma/maa-assistant-arknights/fastdeploy-ppocr.nix
@@ -16,17 +16,17 @@ let
 in
 effectiveStdenv.mkDerivation (finalAttrs: {
   pname = "fastdeploy-ppocr";
-  version = "0-unstable-2025-08-12";
+  version = "0-unstable-2026-09-18";
 
   src = fetchFromGitHub {
     owner = "MaaXYZ";
     repo = "FastDeploy";
     # MAA pins its MaaDeps release here:
-    # https://github.com/MaaAssistantArknights/MaaAssistantArknights/blob/v6.20.0/tools/maadeps-download.py#L13
+    # https://github.com/MaaAssistantArknights/MaaAssistantArknights/blob/v6.22.0/tools/maadeps-download.py#L13
     # Match the FastDeploy REF from that MaaDeps release:
-    # https://github.com/MaaAssistantArknights/MaaDeps/blob/v2.14.1/vcpkg-overlay/ports/maa-fastdeploy/portfile.cmake#L4
-    rev = "e962983da6daba7d0c12f6bf5f8ff7173be70982";
-    hash = "sha256-T20WhXE1toEgeXbMlQn9EnLXoz5vepUca4p7C2tQK44=";
+    # https://github.com/MaaAssistantArknights/MaaDeps/blob/v2.15.1/vcpkg-overlay/ports/maa-fastdeploy/portfile.cmake#L4
+    rev = "e11935e4595360e7038573db1a7ab08dd0e096ec";
+    hash = "sha256-7g0T5TZ2M2I12nIq9Cytbi8qGw60ssxAgYr2o1pAUVU=";
   };
 
   outputs = [
@@ -68,15 +68,11 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "CMAKE_CUDA_ARCHITECTURES" cudaPackages.flags.cmakeCudaArchitecturesString)
   ];
 
-  # Export installed headers and use CMake's CUDA architecture selection.
+  # Use CMake's CUDA architecture selection.
   postPatch = ''
     substituteInPlace fastdeploy/runtime/backends/ort/ort_backend.cc \
       --replace-fail '#if defined(WITH_COREML) && __has_include(<coreml_provider_factory.h>)' '#if defined(__APPLE__) && defined(WITH_COREML) && __has_include(<coreml_provider_factory.h>)'
-    # libc++ also rejects these std:: trait specializations on Darwin.
-    substituteInPlace fastdeploy/core/float16.h \
-      --replace-fail '#if defined(__linux__) && !defined(__ANDROID__) && defined(_LIBCPP_VERSION)' '#if defined(_LIBCPP_VERSION)'
     substituteInPlace CMakeLists.txt \
-      --replace-fail '$<INSTALL_INTERFACE:''${CMAKE_INSTALL_INCLUDE}>' '$<INSTALL_INTERFACE:include>' \
       --replace-fail 'include(cmake/cuda.cmake)' ""
   '';
 
diff --git a/pkgs/by-name/ma/maa-assistant-arknights/missing-unordered-map-include.patch b/pkgs/by-name/ma/maa-assistant-arknights/missing-unordered-map-include.patch
deleted file mode 100644
index 9e2e7a628f40..000000000000
--- a/pkgs/by-name/ma/maa-assistant-arknights/missing-unordered-map-include.patch
+++ /dev/null
@@ -1,10 +0,0 @@
---- a/src/MaaCore/Config/Roguelike/RoguelikeMapConfig.h
-+++ b/src/MaaCore/Config/Roguelike/RoguelikeMapConfig.h
-@@ -1,5 +1,7 @@
- #pragma once
- 
-+#include <unordered_map>
-+
- #include "Config/AbstractConfig.h"
- 
- namespace asst
diff --git a/pkgs/by-name/ma/maa-assistant-arknights/package.nix b/pkgs/by-name/ma/maa-assistant-arknights/package.nix
index a431d644248c..0deee524ef8d 100644
--- a/pkgs/by-name/ma/maa-assistant-arknights/package.nix
+++ b/pkgs/by-name/ma/maa-assistant-arknights/package.nix
@@ -81,15 +81,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     ./use-system-dependencies.patch
-    ./boost-process-v1.patch
-    ./missing-unordered-map-include.patch
   ];
 
   passthru.updateScript = ./update.sh;
 
   postPatch = ''
-    substituteInPlace src/MaaCore/Config/OnnxSessions.cpp \
-      --replace-fail '#if __has_include(<onnxruntime/coreml_provider_factory.h>)' '#if defined(__APPLE__) && __has_include(<onnxruntime/coreml_provider_factory.h>)'
     substituteInPlace src/MaaUtils/cmake/config.cmake \
       --replace-fail '-Werror;' ""
     cp ${fastdeploy.cmake}/Findonnxruntime.cmake src/MaaUtils/cmake/modules/
diff --git a/pkgs/by-name/ma/maa-assistant-arknights/pin.json b/pkgs/by-name/ma/maa-assistant-arknights/pin.json
index 547e411b9851..af5cdf4b1e1e 100644
--- a/pkgs/by-name/ma/maa-assistant-arknights/pin.json
+++ b/pkgs/by-name/ma/maa-assistant-arknights/pin.json
@@ -1,8 +1,8 @@
 {
-  "version": "6.20.0",
-  "hash": "sha256-zZH4c/tuFyK5UsSKkJxbRalYsnjzfYXPzau0FC6RDKk=",
+  "version": "6.22.0",
+  "hash": "sha256-hWgJu5fjHfG450cRqUmh0iUIKZFb6zKZwB2gsUmZl3U=",
   "maaUtils": {
-    "rev": "6e9ba33f6ad835418097d9324c01c44a82825a2b",
-    "hash": "sha256-g6FoqD3EBldHwgULILmxxR9rJajBP5fm6YJynUA8TFY="
+    "rev": "f093a19d07db89f2a03bf0ec50c2061a49758783",
+    "hash": "sha256-zu8KDAo+VuJ2O6UIAAjgn6PIEV2uQwfXWVDpzw/Oj54="
   }
 }
