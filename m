From: "JohnMolotov" <johnmolotov@cryptolab.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] fastflowlm: init at 1.0.16
Date: Mon, 27 Apr 2026 01:42:14 +0000
Message-ID: <513841.patch.d70e4119b533@nixpkgs.nixlore.dev>
In-Reply-To: <513841@nixpkgs.nixlore.dev>
References: <513841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513841/commits/d70e4119b53319ed910a6324a7775f330e118dbd
X-GitHub-Login: JohnMolotov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/fa/fastflowlm/package.nix        | 141 +++++++++++
 .../fastflowlm/use-external-tokenizers.patch  |  36 +++
 .../fa/fastflowlm/use-system-codecs.patch     | 222 ++++++++++++++++++
 3 files changed, 399 insertions(+)
 create mode 100644 pkgs/by-name/fa/fastflowlm/package.nix
 create mode 100644 pkgs/by-name/fa/fastflowlm/use-external-tokenizers.patch
 create mode 100644 pkgs/by-name/fa/fastflowlm/use-system-codecs.patch

diff --git a/pkgs/by-name/fa/fastflowlm/package.nix b/pkgs/by-name/fa/fastflowlm/package.nix
new file mode 100644
index 000000000000..a1d457c72bb3
--- /dev/null
+++ b/pkgs/by-name/fa/fastflowlm/package.nix
@@ -0,0 +1,141 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+
+  # nativeBuildInputs
+  autoPatchelfHook,
+  cmake,
+  ninja,
+  pkg-config,
+
+  # buildInputs
+  boost,
+  curl,
+  dlpack,
+  libdrm,
+  libedit,
+  libjpeg_turbo,
+  libogg,
+  libopus,
+  libuuid,
+  libvorbis,
+  libwebp,
+  oniguruma,
+  tokenizers-cpp,
+  xrt,
+
+  # runtimeDependencies
+  ffmpeg_8,
+
+  versionCheckHook,
+}:
+
+let
+  # Grammar engine for constrained decoding, vendored by upstream as a git submodule
+  # (`third_party/xgrammar`). Its own submodules are not needed: dlpack comes from nixpkgs.
+  xgrammar-src = fetchFromGitHub {
+    owner = "mlc-ai";
+    repo = "xgrammar";
+    tag = "v0.2.8";
+    hash = "sha256-NZt+oWDS06KxszKg7WbmOGXb6PUSjU3W59UnTCKJbPc=";
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "fastflowlm";
+  version = "1.0.16";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "ROCm";
+    repo = "FastFlowLM";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-P/kM95oSmREyn72s5RyDSbOoNvi5ES18G4UeRCoajdI=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/src";
+
+  patches = [
+    # Link against the tokenizers-cpp package
+    ./use-external-tokenizers.patch
+    # Upstream downloads and builds static libjpeg-turbo, libwebp, opus, ogg and vorbis at build
+    # time through ExternalProject. Use the nixpkgs libraries instead.
+    ./use-system-codecs.patch
+  ];
+
+  postPatch = ''
+    substituteInPlace common/chat/chat_sources.cmake \
+      --replace-fail \
+        '"''${CMAKE_CURRENT_LIST_DIR}/../../../third_party/xgrammar"' \
+        '"${xgrammar-src}"'
+  '';
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    cmake
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    boost
+    curl
+    dlpack
+    libdrm
+    libedit
+    libjpeg_turbo
+    libogg
+    libopus
+    libuuid
+    libvorbis
+    libwebp
+    oniguruma
+    tokenizers-cpp
+    xrt.xdna
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeFeature "TOKENIZERS_CPP_LIB_PATH" "${lib.getLib tokenizers-cpp}/lib/libtokenizers_cpp.a")
+    (lib.cmakeFeature "TOKENIZERS_CPP_INCLUDE_PATH" "${lib.getDev tokenizers-cpp}/include")
+    (lib.cmakeFeature "TOKENIZERS_C_LIB_PATH" "${lib.getLib tokenizers-cpp.tokenizers-c}/lib/libtokenizers_c.a")
+    (lib.cmakeFeature "FLM_VERSION" finalAttrs.version)
+    # Required by CMake, only used on Windows
+    (lib.cmakeFeature "NPU_VERSION" "32.0.203.304")
+  ];
+
+  # Video inputs are decoded by dlopen-ing FFmpeg 6, 7 or 8 (libavformat.so.62 & co.)
+  runtimeDependencies = [
+    (lib.getLib ffmpeg_8)
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  meta = {
+    description = "High-performance LLM inference engine for AMD Ryzen AI NPUs";
+    homepage = "https://fastflowlm.com";
+    downloadPage = "https://github.com/ROCm/FastFlowLM";
+    changelog = "https://github.com/ROCm/FastFlowLM/releases/tag/${finalAttrs.src.tag}";
+    license = with lib.licenses; [
+      mit
+      unfreeRedistributable
+    ];
+    maintainers = with lib.maintainers; [
+      anthonyroussel
+      JohnMolotov
+    ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "flm";
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      # Prebuilt model engines (`lib/*.so`)
+      binaryNativeCode
+      # Prebuilt NPU kernels (`share/flm/xclbins/*/*.xclbin`)
+      binaryFirmware
+    ];
+  };
+})
diff --git a/pkgs/by-name/fa/fastflowlm/use-external-tokenizers.patch b/pkgs/by-name/fa/fastflowlm/use-external-tokenizers.patch
new file mode 100644
index 000000000000..dfdc25c7ce81
--- /dev/null
+++ b/pkgs/by-name/fa/fastflowlm/use-external-tokenizers.patch
@@ -0,0 +1,36 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index bdf6a471..33b514ed 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -193,16 +193,24 @@ else()
+ endif()
+ 
+ # ———————————————————————————————————————————————
+-# Add tokenizers-cpp subproject
++# Add tokenizers-cpp pre-built package
+ # ———————————————————————————————————————————————
+-# Ensure C++17 is available for tokenizers-cpp
+-if(CMAKE_CXX_STANDARD LESS 17)
+-    set(CMAKE_CXX_STANDARD 17)
++if(NOT DEFINED TOKENIZERS_CPP_LIB_PATH)
++    message(FATAL_ERROR "TOKENIZERS_CPP_LIB_PATH must be set to the path of the pre-built libtokenizers_cpp.a")
++endif()
++if(NOT DEFINED TOKENIZERS_CPP_INCLUDE_PATH)
++    message(FATAL_ERROR "TOKENIZERS_CPP_INCLUDE_PATH must be set to the tokenizers-cpp include directory")
+ endif()
++if(NOT DEFINED TOKENIZERS_C_LIB_PATH)
++    message(FATAL_ERROR "TOKENIZERS_C_LIB_PATH must be set to the path of the pre-built libtokenizers_c.a")
++endif()
+ 
+-add_subdirectory(${CMAKE_SOURCE_DIR}/../third_party/tokenizers-cpp
+-                 ${CMAKE_BINARY_DIR}/tokenizers-cpp
+-                 EXCLUDE_FROM_ALL)
++add_library(tokenizers_cpp STATIC IMPORTED)
++set_target_properties(tokenizers_cpp PROPERTIES
++    IMPORTED_LOCATION ${TOKENIZERS_CPP_LIB_PATH}
++    INTERFACE_INCLUDE_DIRECTORIES ${TOKENIZERS_CPP_INCLUDE_PATH}
++    INTERFACE_LINK_LIBRARIES "${TOKENIZERS_C_LIB_PATH};onig"
++)
+ 
+ # JPEG/PNG decoding for ImageReader: static libjpeg-turbo + vendored lodepng.
+ include(${CMAKE_SOURCE_DIR}/cmake/FlmImageCodecs.cmake)
diff --git a/pkgs/by-name/fa/fastflowlm/use-system-codecs.patch b/pkgs/by-name/fa/fastflowlm/use-system-codecs.patch
new file mode 100644
index 000000000000..071ea848b45f
--- /dev/null
+++ b/pkgs/by-name/fa/fastflowlm/use-system-codecs.patch
@@ -0,0 +1,222 @@
+diff --git a/cmake/FlmAudioCodecs.cmake b/cmake/FlmAudioCodecs.cmake
+index c593c98..03fbe63 100644
+--- a/cmake/FlmAudioCodecs.cmake
++++ b/cmake/FlmAudioCodecs.cmake
+@@ -9,93 +9,10 @@
+ # Defines the INTERFACE target flm_audio_codecs. Link it from anything that
+ # compiles audio_decoder.cpp.
+ include_guard(GLOBAL)
+-include(ExternalProject)
+-
+-set(_flm_audio_prefix ${CMAKE_BINARY_DIR}/audio-codecs)
+-if(MSVC)
+-    set(_flm_lib_prefix "")
+-    set(_flm_lib_suffix ".lib")
+-else()
+-    set(_flm_lib_prefix "lib")
+-    set(_flm_lib_suffix ".a")
+-endif()
+-foreach(_lib opus ogg vorbis vorbisfile)
+-    set(_flm_${_lib}_lib ${_flm_audio_prefix}/lib/${_flm_lib_prefix}${_lib}${_flm_lib_suffix})
+-endforeach()
+-
+-set(_flm_audio_args
+-    -DCMAKE_INSTALL_PREFIX=<INSTALL_DIR>
+-    -DCMAKE_INSTALL_LIBDIR=lib
+-    -DCMAKE_PREFIX_PATH=${_flm_audio_prefix}
+-    -DCMAKE_BUILD_TYPE=Release
+-    -DCMAKE_POSITION_INDEPENDENT_CODE=ON
+-    -DBUILD_SHARED_LIBS=OFF
+-    -DBUILD_TESTING=OFF)
+-if(CMAKE_C_COMPILER)
+-    list(APPEND _flm_audio_args -DCMAKE_C_COMPILER=${CMAKE_C_COMPILER})
+-endif()
+-
+-# Short working directories keep MSBuild under Windows' 260-char MAX_PATH on
+-# CI runners with deep work directories (see FlmImageCodecs.cmake). `urls` is
+-# a list of mirrors tried in order; the SHA-256 pins the exact tarball.
+-function(_flm_audio_project name urls sha256 byproduct)
+-    set(_work ${CMAKE_BINARY_DIR}/ac/${name})
+-    ExternalProject_Add(flm_${name}
+-        URL ${urls}
+-        URL_HASH SHA256=${sha256}
+-        DOWNLOAD_EXTRACT_TIMESTAMP TRUE
+-        EXCLUDE_FROM_ALL TRUE
+-        PREFIX ${_work}
+-        DOWNLOAD_DIR ${_work}/dl
+-        SOURCE_DIR ${_work}/s
+-        BINARY_DIR ${_work}/b
+-        STAMP_DIR ${_work}/st
+-        TMP_DIR ${_work}/t
+-        INSTALL_DIR ${_flm_audio_prefix}
+-        CMAKE_ARGS ${_flm_audio_args} ${ARGN}
+-        BUILD_BYPRODUCTS ${byproduct})
+-endfunction()
+-
+-# xiph/opus has no GitHub release asset for 1.6.1, and downloads.xiph.org
+-# redirects to ftp.osuosl.org, whose certificate's revocation server Windows
+-# (schannel) cannot always reach (CRYPT_E_REVOCATION_OFFLINE). The extra
+-# mirrors serve the identical tarball under certificates from other CAs.
+-_flm_audio_project(opus
+-    "https://downloads.xiph.org/releases/opus/opus-1.6.1.tar.gz;https://ftp.osuosl.org/pub/xiph/releases/opus/opus-1.6.1.tar.gz;https://mirror.csclub.uwaterloo.ca/xiph/releases/opus/opus-1.6.1.tar.gz;https://distfiles.gentoo.org/distfiles/cb/opus-1.6.1.tar.gz"
+-    6ffcb593207be92584df15b32466ed64bbec99109f007c82205f0194572411a1
+-    ${_flm_opus_lib}
+-    -DOPUS_BUILD_PROGRAMS=OFF
+-    -DOPUS_INSTALL_PKG_CONFIG_MODULE=OFF
+-    -DOPUS_INSTALL_CMAKE_CONFIG_MODULE=OFF)
+-_flm_audio_project(ogg
+-    "https://github.com/xiph/ogg/releases/download/v1.3.6/libogg-1.3.6.tar.gz;https://downloads.xiph.org/releases/ogg/libogg-1.3.6.tar.gz;https://ftp.osuosl.org/pub/xiph/releases/ogg/libogg-1.3.6.tar.gz"
+-    83e6704730683d004d20e21b8f7f55dcb3383cdf84c0daedf30bde175f774638
+-    ${_flm_ogg_lib}
+-    -DINSTALL_DOCS=OFF)
+-# libvorbis 1.3.7 declares cmake_minimum_required(VERSION 2.8.12), which
+-# CMake 4 rejects; let it configure under 3.5 policies (older CMake ignores
+-# this variable).
+-_flm_audio_project(vorbis
+-    "https://github.com/xiph/vorbis/releases/download/v1.3.7/libvorbis-1.3.7.tar.gz;https://downloads.xiph.org/releases/vorbis/libvorbis-1.3.7.tar.gz;https://ftp.osuosl.org/pub/xiph/releases/vorbis/libvorbis-1.3.7.tar.gz"
+-    0e982409a9c3fc82ee06e08205b1355e5c6aa4c36bca58146ef399621b0ce5ab
+-    "${_flm_vorbis_lib};${_flm_vorbisfile_lib}"
+-    -DCMAKE_POLICY_VERSION_MINIMUM=3.5)
+-ExternalProject_Add_StepDependencies(flm_vorbis configure flm_ogg)
+-
+-# The include directory must exist at configure time for the imported targets.
+-file(MAKE_DIRECTORY ${_flm_audio_prefix}/include)
++find_package(PkgConfig REQUIRED)
++pkg_check_modules(flm_audio_libs REQUIRED IMPORTED_TARGET GLOBAL vorbisfile vorbis ogg opus)
+ add_library(flm_audio_codecs INTERFACE)
+-foreach(_lib vorbisfile vorbis ogg opus)
+-    add_library(flm_${_lib}_imported STATIC IMPORTED GLOBAL)
+-    set_target_properties(flm_${_lib}_imported PROPERTIES
+-        IMPORTED_LOCATION ${_flm_${_lib}_lib}
+-        INTERFACE_INCLUDE_DIRECTORIES ${_flm_audio_prefix}/include)
+-    target_link_libraries(flm_audio_codecs INTERFACE flm_${_lib}_imported)
+-endforeach()
+-add_dependencies(flm_vorbisfile_imported flm_vorbis)
+-add_dependencies(flm_vorbis_imported flm_vorbis)
+-add_dependencies(flm_ogg_imported flm_ogg)
+-add_dependencies(flm_opus_imported flm_opus)
++target_link_libraries(flm_audio_codecs INTERFACE PkgConfig::flm_audio_libs)
+ 
+ # The decoders do wrapping integer arithmetic on corrupt input (e.g. FLAC LPC
+ # prediction); make signed overflow defined there instead of undefined.
+diff --git a/cmake/FlmImageCodecs.cmake b/cmake/FlmImageCodecs.cmake
+index ef1831f..8cea237 100644
+--- a/cmake/FlmImageCodecs.cmake
++++ b/cmake/FlmImageCodecs.cmake
+@@ -13,112 +13,10 @@
+ # Defines the INTERFACE target flm_image_codecs. Link it from anything that
+ # compiles image_reader.cpp.
+ include_guard(GLOBAL)
+-include(ExternalProject)
+-
+-set(FLM_LIBJPEG_TURBO_VERSION 3.2.0)
+-set(_flm_ljt_prefix ${CMAKE_BINARY_DIR}/libjpeg-turbo)
+-if(MSVC)
+-    set(_flm_ljt_lib ${_flm_ljt_prefix}/lib/jpeg-static.lib)
+-else()
+-    set(_flm_ljt_lib ${_flm_ljt_prefix}/lib/libjpeg.a)
+-endif()
+-
+-set(_flm_ljt_args
+-    -DCMAKE_INSTALL_PREFIX=<INSTALL_DIR>
+-    -DCMAKE_INSTALL_LIBDIR=lib
+-    -DCMAKE_BUILD_TYPE=Release
+-    -DCMAKE_POSITION_INDEPENDENT_CODE=ON
+-    -DENABLE_SHARED=OFF
+-    -DENABLE_STATIC=ON
+-    -DWITH_TURBOJPEG=OFF
+-    -DWITH_TOOLS=OFF
+-    -DWITH_TESTS=OFF
+-    # MSVC: use the C runtime DLL, like flm, instead of libjpeg-turbo's static default.
+-    -DWITH_CRT_DLL=ON)
+-if(CMAKE_C_COMPILER)
+-    list(APPEND _flm_ljt_args -DCMAKE_C_COMPILER=${CMAKE_C_COMPILER})
+-endif()
+-
+-# Short working directories: the default <name>-prefix/src/<name>-build layout
+-# plus CMake's try-compile and MSBuild's .tlog paths exceeds Windows' 260-char
+-# MAX_PATH on CI runners with deep work directories.
+-set(_flm_ljt_work ${CMAKE_BINARY_DIR}/ljt)
+-ExternalProject_Add(flm_libjpeg_turbo
+-    URL https://github.com/libjpeg-turbo/libjpeg-turbo/releases/download/${FLM_LIBJPEG_TURBO_VERSION}/libjpeg-turbo-${FLM_LIBJPEG_TURBO_VERSION}.tar.gz
+-    URL_HASH SHA256=6f30092cef9fb839779646608f4ee14ae3cbac989c47fa05e841b0841f09878e
+-    DOWNLOAD_EXTRACT_TIMESTAMP TRUE
+-    EXCLUDE_FROM_ALL TRUE
+-    PREFIX ${_flm_ljt_work}
+-    DOWNLOAD_DIR ${_flm_ljt_work}/dl
+-    SOURCE_DIR ${_flm_ljt_work}/s
+-    BINARY_DIR ${_flm_ljt_work}/b
+-    STAMP_DIR ${_flm_ljt_work}/st
+-    TMP_DIR ${_flm_ljt_work}/t
+-    INSTALL_DIR ${_flm_ljt_prefix}
+-    CMAKE_ARGS ${_flm_ljt_args}
+-    BUILD_BYPRODUCTS ${_flm_ljt_lib})
+-
+-# The include directory must exist at configure time for the imported target.
+-file(MAKE_DIRECTORY ${_flm_ljt_prefix}/include)
+-add_library(flm_libjpeg STATIC IMPORTED GLOBAL)
+-set_target_properties(flm_libjpeg PROPERTIES
+-    IMPORTED_LOCATION ${_flm_ljt_lib}
+-    INTERFACE_INCLUDE_DIRECTORIES ${_flm_ljt_prefix}/include)
+-add_dependencies(flm_libjpeg flm_libjpeg_turbo)
+-
+-set(FLM_LIBWEBP_VERSION 1.6.0)
+-set(_flm_webp_prefix ${CMAKE_BINARY_DIR}/libwebp)
+-if(MSVC)
+-    set(_flm_webp_lib ${_flm_webp_prefix}/lib/libwebpdecoder.lib)
+-else()
+-    set(_flm_webp_lib ${_flm_webp_prefix}/lib/libwebpdecoder.a)
+-endif()
+-set(_flm_webp_args
+-    -DCMAKE_INSTALL_PREFIX=<INSTALL_DIR>
+-    -DCMAKE_INSTALL_LIBDIR=lib
+-    -DCMAKE_BUILD_TYPE=Release
+-    -DCMAKE_POSITION_INDEPENDENT_CODE=ON
+-    -DBUILD_SHARED_LIBS=OFF
+-    -DWEBP_USE_THREAD=OFF
+-    -DWEBP_BUILD_ANIM_UTILS=OFF
+-    -DWEBP_BUILD_CWEBP=OFF
+-    -DWEBP_BUILD_DWEBP=OFF
+-    -DWEBP_BUILD_GIF2WEBP=OFF
+-    -DWEBP_BUILD_IMG2WEBP=OFF
+-    -DWEBP_BUILD_VWEBP=OFF
+-    -DWEBP_BUILD_WEBPINFO=OFF
+-    -DWEBP_BUILD_LIBWEBPMUX=OFF
+-    -DWEBP_BUILD_WEBPMUX=OFF
+-    -DWEBP_BUILD_EXTRAS=OFF
+-    # MSVC: the C runtime DLL, like flm (and libjpeg-turbo above)
+-    -DCMAKE_MSVC_RUNTIME_LIBRARY=MultiThreadedDLL
+-    -DCMAKE_POLICY_DEFAULT_CMP0091=NEW)
+-if(CMAKE_C_COMPILER)
+-    list(APPEND _flm_webp_args -DCMAKE_C_COMPILER=${CMAKE_C_COMPILER})
+-endif()
+-set(_flm_webp_work ${CMAKE_BINARY_DIR}/wbp)
+-ExternalProject_Add(flm_libwebp
+-    URL https://storage.googleapis.com/downloads.webmproject.org/releases/webp/libwebp-${FLM_LIBWEBP_VERSION}.tar.gz
+-    URL_HASH SHA256=e4ab7009bf0629fd11982d4c2aa83964cf244cffba7347ecd39019a9e38c4564
+-    DOWNLOAD_EXTRACT_TIMESTAMP TRUE
+-    EXCLUDE_FROM_ALL TRUE
+-    PREFIX ${_flm_webp_work}
+-    DOWNLOAD_DIR ${_flm_webp_work}/dl
+-    SOURCE_DIR ${_flm_webp_work}/s
+-    BINARY_DIR ${_flm_webp_work}/b
+-    STAMP_DIR ${_flm_webp_work}/st
+-    TMP_DIR ${_flm_webp_work}/t
+-    INSTALL_DIR ${_flm_webp_prefix}
+-    CMAKE_ARGS ${_flm_webp_args}
+-    BUILD_BYPRODUCTS ${_flm_webp_lib})
+-
+-file(MAKE_DIRECTORY ${_flm_webp_prefix}/include)
+-add_library(flm_libwebpdecoder STATIC IMPORTED GLOBAL)
+-set_target_properties(flm_libwebpdecoder PROPERTIES
+-    IMPORTED_LOCATION ${_flm_webp_lib}
+-    INTERFACE_INCLUDE_DIRECTORIES ${_flm_webp_prefix}/include)
+-add_dependencies(flm_libwebpdecoder flm_libwebp)
++find_package(PkgConfig REQUIRED)
++pkg_check_modules(flm_libjpeg REQUIRED IMPORTED_TARGET GLOBAL libjpeg)
++pkg_check_modules(flm_libwebpdecoder REQUIRED IMPORTED_TARGET GLOBAL libwebpdecoder)
+ 
+ add_library(flm_image_codecs INTERFACE)
+ target_sources(flm_image_codecs INTERFACE ${CMAKE_CURRENT_LIST_DIR}/../include/lodepng/lodepng.cpp)
+-target_link_libraries(flm_image_codecs INTERFACE flm_libjpeg flm_libwebpdecoder)
++target_link_libraries(flm_image_codecs INTERFACE PkgConfig::flm_libjpeg PkgConfig::flm_libwebpdecoder)
