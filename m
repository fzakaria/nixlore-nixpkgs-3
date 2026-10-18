From: "Loong" <git@loongw.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] maa-assistant-arknights: 5.24.2 -> 6.20.0
Date: Sun, 18 Oct 2026 21:40:20 +0000
Message-ID: <575756.patch.35de3e442444@nixpkgs.nixlore.dev>
In-Reply-To: <575756@nixpkgs.nixlore.dev>
References: <575756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575756/commits/35de3e44244447434ca3a8de03a4fde07784b817
X-GitHub-Login: wangl-cc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261018214020.j3nd1hP-SdoIg4OMh6yCBH_eiDjkrZ16NdC4PKmx5Vo@z>

Use system dependencies after upstream's MaaDeps build changes. Fetch the
release's MaaUtils revision and align FastDeploy with MaaDeps v2.14.1.
Update the source refresher to pin MaaUtils alongside the main source.

Adapt Boost.Process, OpenCV linkage, libc++ and platform-specific provider
detection. Retain warnings without -Werror and add installed core version
and resource loading checks, validated in a sandboxed x86_64-linux build.

https://github.com/MaaAssistantArknights/MaaAssistantArknights/releases/tag/v6.20.0

Assisted-by: OpenAI Codex (GPT-6)
---
 .../boost-process-v1.patch                    | 17 +++++
 .../fastdeploy-ppocr.nix                      | 28 ++++++--
 .../missing-unordered-map-include.patch       | 10 +++
 .../ma/maa-assistant-arknights/package.nix    | 72 ++++++++++++++++---
 .../ma/maa-assistant-arknights/pin.json       | 16 +++--
 .../ma/maa-assistant-arknights/update.sh      | 45 ++++++------
 .../use-system-dependencies.patch             | 71 ++++++++++++++++++
 7 files changed, 217 insertions(+), 42 deletions(-)
 create mode 100644 pkgs/by-name/ma/maa-assistant-arknights/boost-process-v1.patch
 create mode 100644 pkgs/by-name/ma/maa-assistant-arknights/missing-unordered-map-include.patch
 create mode 100644 pkgs/by-name/ma/maa-assistant-arknights/use-system-dependencies.patch

diff --git a/pkgs/by-name/ma/maa-assistant-arknights/boost-process-v1.patch b/pkgs/by-name/ma/maa-assistant-arknights/boost-process-v1.patch
new file mode 100644
index 000000000000..8088166d7353
--- /dev/null
+++ b/pkgs/by-name/ma/maa-assistant-arknights/boost-process-v1.patch
@@ -0,0 +1,17 @@
+--- a/src/MaaUtils/include/MaaUtils/IOStream/BoostIO.hpp
++++ b/src/MaaUtils/include/MaaUtils/IOStream/BoostIO.hpp
+@@ -1,10 +1,11 @@
+ #pragma once
+ 
+ #define BOOST_PROCESS_USE_STD_FS 1
++#define BOOST_PROCESS_VERSION 1
+ 
+ #include <boost/asio.hpp>
+-#include <boost/process.hpp>
++#include <boost/process/v1.hpp>
+ #ifdef _WIN32
+-#include <boost/process/extend.hpp>
+-#include <boost/process/windows.hpp>
++#include <boost/process/v1/extend.hpp>
++#include <boost/process/v1/windows.hpp>
+ #endif
diff --git a/pkgs/by-name/ma/maa-assistant-arknights/fastdeploy-ppocr.nix b/pkgs/by-name/ma/maa-assistant-arknights/fastdeploy-ppocr.nix
index 16343ec424a5..801fbfde26dd 100644
--- a/pkgs/by-name/ma/maa-assistant-arknights/fastdeploy-ppocr.nix
+++ b/pkgs/by-name/ma/maa-assistant-arknights/fastdeploy-ppocr.nix
@@ -16,14 +16,14 @@ let
 in
 effectiveStdenv.mkDerivation (finalAttrs: {
   pname = "fastdeploy-ppocr";
-  version = "0-unstable-2023-10-09";
+  version = "0-unstable-2025-08-12";
 
   src = fetchFromGitHub {
-    owner = "MaaAssistantArknights";
+    owner = "MaaXYZ";
     repo = "FastDeploy";
-    # follows but not fully follows https://github.com/MaaAssistantArknights/MaaDeps/blob/master/vcpkg-overlay/ports/maa-fastdeploy/portfile.cmake#L4
-    rev = "0db6000aaac250824266ac37451f43ce272d80a3";
-    hash = "sha256-5TItnPDc5WShpZAgBYeqgI9KKkk3qw/M8HPMlq/H4BM=";
+    # Match MaaDeps v2.14.1, used by MAA 6.20.0.
+    rev = "e962983da6daba7d0c12f6bf5f8ff7173be70982";
+    hash = "sha256-T20WhXE1toEgeXbMlQn9EnLXoz5vepUca4p7C2tQK44=";
   };
 
   outputs = [
@@ -33,11 +33,11 @@ effectiveStdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
-    eigen
   ]
   ++ lib.optionals cudaSupport [ cudaPackages.cuda_nvcc ];
 
   buildInputs = [
+    eigen
     onnxruntime
     opencv
   ]
@@ -58,11 +58,25 @@ effectiveStdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [
     (lib.cmakeBool "BUILD_SHARED_LIBS" true)
+    (lib.cmakeBool "WITH_CUDA" cudaSupport)
   ]
   ++ lib.optionals cudaSupport [
+    (lib.cmakeFeature "CUDA_DIRECTORY" "${lib.getDev cudaPackages.cuda_cudart}")
     (lib.cmakeFeature "CMAKE_CUDA_ARCHITECTURES" cudaPackages.flags.cmakeCudaArchitecturesString)
   ];
 
+  # Export installed headers and use CMake's CUDA architecture selection.
+  postPatch = ''
+    substituteInPlace fastdeploy/runtime/backends/ort/ort_backend.cc \
+      --replace-fail '#if defined(WITH_COREML) && __has_include(<coreml_provider_factory.h>)' '#if defined(__APPLE__) && defined(WITH_COREML) && __has_include(<coreml_provider_factory.h>)'
+    # libc++ also rejects these std:: trait specializations on Darwin.
+    substituteInPlace fastdeploy/core/float16.h \
+      --replace-fail '#if defined(__linux__) && !defined(__ANDROID__) && defined(_LIBCPP_VERSION)' '#if defined(_LIBCPP_VERSION)'
+    substituteInPlace CMakeLists.txt \
+      --replace-fail '$<INSTALL_INTERFACE:''${CMAKE_INSTALL_INCLUDE}>' '$<INSTALL_INTERFACE:include>' \
+      --replace-fail 'include(cmake/cuda.cmake)' ""
+  '';
+
   postInstall = ''
     mkdir $cmake
     install -Dm644 ${finalAttrs.src}/cmake/Findonnxruntime.cmake $cmake/
@@ -70,7 +84,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "MaaAssistantArknights stripped-down version of FastDeploy";
-    homepage = "https://github.com/MaaAssistantArknights/FastDeploy";
+    homepage = "https://github.com/MaaXYZ/FastDeploy";
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
     license = lib.licenses.asl20;
     broken = cudaSupport && stdenv.hostPlatform.system != "x86_64-linux";
diff --git a/pkgs/by-name/ma/maa-assistant-arknights/missing-unordered-map-include.patch b/pkgs/by-name/ma/maa-assistant-arknights/missing-unordered-map-include.patch
new file mode 100644
index 000000000000..9e2e7a628f40
--- /dev/null
+++ b/pkgs/by-name/ma/maa-assistant-arknights/missing-unordered-map-include.patch
@@ -0,0 +1,10 @@
+--- a/src/MaaCore/Config/Roguelike/RoguelikeMapConfig.h
++++ b/src/MaaCore/Config/Roguelike/RoguelikeMapConfig.h
+@@ -1,5 +1,7 @@
+ #pragma once
+ 
++#include <unordered_map>
++
+ #include "Config/AbstractConfig.h"
+ 
+ namespace asst
diff --git a/pkgs/by-name/ma/maa-assistant-arknights/package.nix b/pkgs/by-name/ma/maa-assistant-arknights/package.nix
index 14cc604059bc..7c67957883a5 100644
--- a/pkgs/by-name/ma/maa-assistant-arknights/package.nix
+++ b/pkgs/by-name/ma/maa-assistant-arknights/package.nix
@@ -4,33 +4,42 @@
   callPackage,
   stdenv,
   fetchFromGitHub,
-  asio,
+  boost,
   cmake,
-  libcpr,
+  nlohmann_json,
+  python3,
   onnxruntime,
   opencv,
+  zlib,
   isBeta ? false,
   cudaSupport ? config.cudaSupport,
   cudaPackages ? { },
 }:
 
 let
-  fastdeploy = callPackage ./fastdeploy-ppocr.nix { };
+  fastdeploy = callPackage ./fastdeploy-ppocr.nix {
+    inherit cudaSupport cudaPackages;
+  };
   sources = lib.importJSON ./pin.json;
+  source = if isBeta then sources.beta else sources.stable;
+  maaUtils = fetchFromGitHub {
+    owner = "MaaXYZ";
+    repo = "MaaUtils";
+    inherit (source.maaUtils) rev hash;
+  };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "maa-assistant-arknights" + lib.optionalString isBeta "-beta";
-  version = if isBeta then sources.beta.version else sources.stable.version;
+  version = source.version;
 
   src = fetchFromGitHub {
     owner = "MaaAssistantArknights";
     repo = "MaaAssistantArknights";
     rev = "v${finalAttrs.version}";
-    hash = if isBeta then sources.beta.hash else sources.stable.hash;
+    hash = source.hash;
   };
 
   nativeBuildInputs = [
-    asio
     cmake
     fastdeploy.cmake
   ]
@@ -38,9 +47,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     fastdeploy
-    libcpr
+    boost
+    nlohmann_json
     onnxruntime
     opencv
+    zlib
   ]
   ++ lib.optionals cudaSupport (
     with cudaPackages;
@@ -57,19 +68,60 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeBuildType = "None";
 
+  doInstallCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+  nativeInstallCheckInputs = [ python3 ];
+  installCheckPhase = ''
+    runHook preInstallCheck
+    python3 - <<'PYTHON'
+    import ctypes
+    import os
+
+    out = os.environ["out"]
+    core = ctypes.CDLL(f"{out}/lib/libMaaCore${stdenv.hostPlatform.extensions.sharedLibrary}")
+    core.AsstGetVersion.restype = ctypes.c_char_p
+    assert core.AsstGetVersion().decode() == "v${finalAttrs.version}"
+    core.AsstSetUserDir.argtypes = [ctypes.c_char_p]
+    core.AsstSetUserDir.restype = ctypes.c_bool
+    assert core.AsstSetUserDir(os.fsencode(os.environ["TMPDIR"]))
+    core.AsstLoadResource.argtypes = [ctypes.c_char_p]
+    core.AsstLoadResource.restype = ctypes.c_bool
+    assert core.AsstLoadResource(os.fsencode(f"{out}/share/${finalAttrs.pname}"))
+    PYTHON
+    runHook postInstallCheck
+  '';
+
   cmakeFlags = [
     (lib.cmakeBool "BUILD_SHARED_LIBS" true)
     (lib.cmakeBool "INSTALL_FLATTEN" false)
     (lib.cmakeBool "INSTALL_PYTHON" true)
     (lib.cmakeBool "INSTALL_RESOURCE" true)
-    (lib.cmakeBool "USE_MAADEPS" false)
-    (lib.cmakeFeature "MAA_VERSION" "v${finalAttrs.version}")
+    (lib.cmakeBool "WITH_RPATH_LIBRARY" false)
+    (lib.cmakeFeature "MAA_HASH_VERSION" "v${finalAttrs.version}")
+  ];
+
+  postUnpack = ''
+    mkdir -p "$sourceRoot/src/MaaUtils"
+    cp -r --no-preserve=mode ${maaUtils}/. "$sourceRoot/src/MaaUtils/"
+  '';
+
+  patches = [
+    ./use-system-dependencies.patch
+    ./boost-process-v1.patch
+    ./missing-unordered-map-include.patch
   ];
 
   passthru.updateScript = ./update.sh;
 
   postPatch = ''
-    cp -v ${fastdeploy.cmake}/Findonnxruntime.cmake cmake/
+    substituteInPlace src/MaaCore/Config/OnnxSessions.cpp \
+      --replace-fail '#if __has_include(<onnxruntime/coreml_provider_factory.h>)' '#if defined(__APPLE__) && __has_include(<onnxruntime/coreml_provider_factory.h>)'
+    substituteInPlace src/MaaUtils/cmake/config.cmake \
+      --replace-fail '-Werror;' ""
+    cp ${fastdeploy.cmake}/Findonnxruntime.cmake src/MaaUtils/cmake/modules/
+    substituteInPlace src/MaaUtils/MaaUtils.cmake \
+      --replace-fail 'find_package(ONNXRuntime REQUIRED)' 'find_package(onnxruntime REQUIRED)'
+    substituteInPlace src/MaaCore/CMakeLists.txt \
+      --replace-fail 'ONNXRuntime::ONNXRuntime' 'onnxruntime::onnxruntime'
   '';
 
   postInstall = ''
diff --git a/pkgs/by-name/ma/maa-assistant-arknights/pin.json b/pkgs/by-name/ma/maa-assistant-arknights/pin.json
index 2d95c6347a78..a1e1e409ab93 100644
--- a/pkgs/by-name/ma/maa-assistant-arknights/pin.json
+++ b/pkgs/by-name/ma/maa-assistant-arknights/pin.json
@@ -1,10 +1,18 @@
 {
   "stable": {
-    "version": "5.24.2",
-    "hash": "sha256-wZRC/GnAodyzVh7+hKwwF3oobYmkWQb3sD1TL80YGgY="
+    "version": "6.20.0",
+    "hash": "sha256-zZH4c/tuFyK5UsSKkJxbRalYsnjzfYXPzau0FC6RDKk=",
+    "maaUtils": {
+      "rev": "6e9ba33f6ad835418097d9324c01c44a82825a2b",
+      "hash": "sha256-g6FoqD3EBldHwgULILmxxR9rJajBP5fm6YJynUA8TFY="
+    }
   },
   "beta": {
-    "version": "5.24.2",
-    "hash": "sha256-wZRC/GnAodyzVh7+hKwwF3oobYmkWQb3sD1TL80YGgY="
+    "version": "6.20.0",
+    "hash": "sha256-zZH4c/tuFyK5UsSKkJxbRalYsnjzfYXPzau0FC6RDKk=",
+    "maaUtils": {
+      "rev": "6e9ba33f6ad835418097d9324c01c44a82825a2b",
+      "hash": "sha256-g6FoqD3EBldHwgULILmxxR9rJajBP5fm6YJynUA8TFY="
+    }
   }
 }
diff --git a/pkgs/by-name/ma/maa-assistant-arknights/update.sh b/pkgs/by-name/ma/maa-assistant-arknights/update.sh
index 50cff9d38d78..fff4fe377f41 100755
--- a/pkgs/by-name/ma/maa-assistant-arknights/update.sh
+++ b/pkgs/by-name/ma/maa-assistant-arknights/update.sh
@@ -2,27 +2,30 @@
 
 set -euo pipefail
 
-directory="$(dirname $0 | xargs realpath)"
-
-version_stable="$(curl "https://api.github.com/repos/MaaAssistantArknights/MaaAssistantArknights/releases/latest" | jq -r '.tag_name')"
-
-hash_stable=$(nix-prefetch-github MaaAssistantArknights MaaAssistantArknights --rev ${version_stable} -v | jq -r .hash)
-
-version_beta="$(curl "https://api.github.com/repos/MaaAssistantArknights/MaaAssistantArknights/releases?per_page=1" | jq -r '.[0].tag_name')"
+directory="$(dirname "$0" | xargs realpath)"
+repo="MaaAssistantArknights/MaaAssistantArknights"
+
+prefetch_source() {
+    local version="$1" hash maa_utils_rev maa_utils_hash
+    hash=$(nix-prefetch-github MaaAssistantArknights MaaAssistantArknights --rev "$version" -v | jq -er .hash) || return
+    maa_utils_rev=$(curl -fsSL "https://api.github.com/repos/$repo/contents/src/MaaUtils?ref=$version" | jq -er .sha) || return
+    maa_utils_hash=$(nix-prefetch-github MaaXYZ MaaUtils --rev "$maa_utils_rev" -v | jq -er .hash) || return
+
+    jq -n --arg version "${version#v}" --arg hash "$hash" \
+        --arg rev "$maa_utils_rev" --arg utilsHash "$maa_utils_hash" \
+        '{version: $version, hash: $hash, maaUtils: {rev: $rev, hash: $utilsHash}}'
+}
 
-hash_beta=$(nix-prefetch-github MaaAssistantArknights MaaAssistantArknights --rev ${version_beta} -v | jq -r .hash)
+version_stable=$(curl -fsSL "https://api.github.com/repos/$repo/releases/latest" | jq -er .tag_name)
+version_beta=$(curl -fsSL "https://api.github.com/repos/$repo/releases?per_page=1" | jq -er '.[0].tag_name')
 
-cat > $directory/pin.json << EOF
-{
-  "stable": {
-    "version": "${version_stable#*v}",
-    "hash": "$hash_stable"
-  },
-  "beta": {
-    "version": "${version_beta#*v}",
-    "hash": "$hash_beta"
-  }
-}
-EOF
+stable=$(prefetch_source "$version_stable")
+if [[ "$version_beta" == "$version_stable" ]]; then
+    beta="$stable"
+else
+    beta=$(prefetch_source "$version_beta")
+fi
 
-cat $directory/pin.json
+jq -n --argjson stable "$stable" --argjson beta "$beta" \
+    '{stable: $stable, beta: $beta}' > "$directory/pin.json"
+cat "$directory/pin.json"
diff --git a/pkgs/by-name/ma/maa-assistant-arknights/use-system-dependencies.patch b/pkgs/by-name/ma/maa-assistant-arknights/use-system-dependencies.patch
new file mode 100644
index 000000000000..1aa4c195e863
--- /dev/null
+++ b/pkgs/by-name/ma/maa-assistant-arknights/use-system-dependencies.patch
@@ -0,0 +1,71 @@
+--- a/src/MaaUtils/MaaUtils.cmake
++++ b/src/MaaUtils/MaaUtils.cmake
+@@ -15,8 +15,6 @@
+ set(MAAUTILS_DIR ${CMAKE_CURRENT_LIST_DIR})
+ 
+ list(APPEND CMAKE_MODULE_PATH "${MAAUTILS_DIR}/cmake/modules")
+-set(MAADEPS_DIR ${MAAUTILS_DIR}/MaaDeps)
+-include(${MAADEPS_DIR}/maadeps.cmake)
+ 
+ # Basic compile and link configuration
+ include(${MAAUTILS_DIR}/cmake/config.cmake)
+@@ -24,7 +22,7 @@
+ include(${MAAUTILS_DIR}/cmake/version.cmake)
+ 
+ find_package(OpenCV REQUIRED COMPONENTS core imgproc imgcodecs)
+-find_package(Boost REQUIRED CONFIG COMPONENTS system regex)
++find_package(Boost REQUIRED CONFIG COMPONENTS regex)
+ find_package(ZLIB REQUIRED)
+ find_package(fastdeploy_ppocr REQUIRED)
+ find_package(ONNXRuntime REQUIRED)
+--- a/src/MaaUtils/cmake/utils.cmake
++++ b/src/MaaUtils/cmake/utils.cmake
+@@ -40,7 +40,3 @@
+     set(CMAKE_OSX_DEPLOYMENT_TARGET 13.3) # for to_chars
+     get_osx_architecture()
+ endif(APPLE)
+-
+-if(NOT DEFINED MAADEPS_TRIPLET)
+-    detect_maadeps_triplet(MAADEPS_TRIPLET)
+-endif()
+--- a/src/MaaUtils/source/CMakeLists.txt
++++ b/src/MaaUtils/source/CMakeLists.txt
+@@ -3,7 +3,7 @@
+ 
+ add_library(MaaUtils SHARED ${maa_utils_src} ${maa_utils_header})
+ target_include_directories(MaaUtils PRIVATE ${MAAUTILS_DIR}/include ${CMAKE_CURRENT_SOURCE_DIR})
+-target_link_libraries(MaaUtils PUBLIC Boost::regex PRIVATE Boost::system ${OpenCV_LIBS})
++target_link_libraries(MaaUtils PUBLIC Boost::regex PRIVATE Boost::headers ${OpenCV_LIBS})
+ 
+ if(WIN32)
+     target_link_libraries(MaaUtils PRIVATE d3d12 dxgi Cfgmgr32)
+--- a/src/MaaCore/CMakeLists.txt
++++ b/src/MaaCore/CMakeLists.txt
+@@ -1,3 +1,5 @@
++find_package(OpenCV REQUIRED COMPONENTS core imgproc imgcodecs features2d calib3d videoio OPTIONAL_COMPONENTS xfeatures2d)
++
+ file(GLOB_RECURSE maa_src *.h *.hpp *.cpp)
+ 
+ # Exclude the platform-specific OCR implementation that is not needed on this target
+@@ -40,11 +42,11 @@
+         HeaderOnlyLibraries MaaUtils ${OpenCV_LIBS}
+         ncnn
+         polyclipping::polyclipping
+-        ONNXRuntime::ONNXRuntime ZLIB::ZLIB Boost::system)
++        ONNXRuntime::ONNXRuntime ZLIB::ZLIB Boost::headers)
+     set_property(TARGET MaaCore PROPERTY NO_SYSTEM_FROM_IMPORTED TRUE)
+     target_compile_options(MaaCore PRIVATE -Wno-c11-extensions)
+ else()
+-    target_link_libraries(MaaCore HeaderOnlyLibraries MaaUtils ${OpenCV_LIBS} fastdeploy_ppocr ONNXRuntime::ONNXRuntime ZLIB::ZLIB Boost::system)
++    target_link_libraries(MaaCore HeaderOnlyLibraries MaaUtils ${OpenCV_LIBS} fastdeploy_ppocr ONNXRuntime::ONNXRuntime ZLIB::ZLIB Boost::headers)
+ endif()
+ 
+ if(WIN32)
+@@ -133,7 +135,6 @@
+     set_target_properties(MaaCore PROPERTIES INSTALL_RPATH "$ORIGIN/")
+ endif()
+ 
+-maadeps_install(.)
+ install(TARGETS MaaUtils ${MaaCore_install_flatten_args})
+ install(TARGETS MaaCore ${MaaCore_install_flatten_args})
+ 
