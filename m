From: "VuiMuich" <vuimuich@quantentunnel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] tlrender: 0.10.0 -> 0.29.0
Date: Fri, 18 Dec 2026 12:16:18 +0000
Message-ID: <604187.patch.8f035f42d513@nixpkgs.nixlore.dev>
In-Reply-To: <604187@nixpkgs.nixlore.dev>
References: <604187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604187/commits/8f035f42d513c5e03f076264926f5ed3f9f0c766
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218121618.OVvYHMP0bJSqxQTzPBIF7clWYbldzIU_q-qV6ZN5Z-I@z>

---
 pkgs/by-name/tl/tlrender/minizip-ng-4.patch | 95 ---------------------
 pkgs/by-name/tl/tlrender/package.nix        | 44 +++-------
 2 files changed, 11 insertions(+), 128 deletions(-)
 delete mode 100644 pkgs/by-name/tl/tlrender/minizip-ng-4.patch

diff --git a/pkgs/by-name/tl/tlrender/minizip-ng-4.patch b/pkgs/by-name/tl/tlrender/minizip-ng-4.patch
deleted file mode 100644
index 2df1ed4d460f..000000000000
--- a/pkgs/by-name/tl/tlrender/minizip-ng-4.patch
+++ /dev/null
@@ -1,95 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 95a03bbd..9ce32264 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -123,7 +123,7 @@ set_property(GLOBAL PROPERTY USE_FOLDERS ON)
- find_package(Imath REQUIRED)
- find_package(nlohmann_json REQUIRED)
- find_package(ZLIB REQUIRED)
--find_package(minizip REQUIRED)
-+find_package(minizip-ng REQUIRED)
- find_package(OpenTimelineIO REQUIRED)
- 
- # OpenColorIO dependencies
-diff --git a/etc/SuperBuild/tests/OpenColorIOTest/CMakeLists.txt b/etc/SuperBuild/tests/OpenColorIOTest/CMakeLists.txt
-index 513e7351..2db48491 100644
---- a/etc/SuperBuild/tests/OpenColorIOTest/CMakeLists.txt
-+++ b/etc/SuperBuild/tests/OpenColorIOTest/CMakeLists.txt
-@@ -1,10 +1,10 @@
- find_package(ZLIB REQUIRED)
--find_package(minizip REQUIRED)
-+find_package(minizip-ng REQUIRED)
- find_package(OpenColorIO REQUIRED)
- 
- set(source main.cpp)
- 
- add_executable(OpenColorIOTest ${header} ${source})
--target_link_libraries(OpenColorIOTest OpenColorIO::OpenColorIO MINIZIP::minizip ZLIB::ZLIB)
-+target_link_libraries(OpenColorIOTest OpenColorIO::OpenColorIO MINIZIP::minizip-ng ZLIB::ZLIB)
- 
- add_test(OpenColorIOTest OpenColorIOTest)
-diff --git a/lib/tlCore/CMakeLists.txt b/lib/tlCore/CMakeLists.txt
-index d02fa96a..877c8462 100644
---- a/lib/tlCore/CMakeLists.txt
-+++ b/lib/tlCore/CMakeLists.txt
-@@ -40,7 +40,7 @@ else()
- endif()
- 
- set(LIBRARIES tlResource feather-tk::feather-tk-core OTIO::opentimelineio Imath::Imath nlohmann_json::nlohmann_json)
--set(LIBRARIES_PRIVATE Freetype::Freetype MINIZIP::minizip ZLIB::ZLIB)
-+set(LIBRARIES_PRIVATE Freetype::Freetype MINIZIP::minizip-ng ZLIB::ZLIB)
- if(TLRENDER_OCIO)
-     list(APPEND LIBRARIES OpenColorIO::OpenColorIO)
- endif()
-diff --git a/lib/tlTimeline/CMakeLists.txt b/lib/tlTimeline/CMakeLists.txt
-index ad384749..82a6aacb 100644
---- a/lib/tlTimeline/CMakeLists.txt
-+++ b/lib/tlTimeline/CMakeLists.txt
-@@ -49,7 +49,7 @@ set(SOURCE
-     Video.cpp)
- 
- add_library(tlTimeline ${HEADERS} ${PRIVATE_HEADERS} ${SOURCE})
--target_link_libraries(tlTimeline tlIO)
-+target_link_libraries(tlTimeline tlIO MINIZIP::minizip-ng)
- set_target_properties(tlTimeline PROPERTIES FOLDER lib)
- set_target_properties(tlTimeline PROPERTIES PUBLIC_HEADER "${HEADERS}")
- 
-diff --git a/lib/tlTimeline/TimelineCreate.cpp b/lib/tlTimeline/TimelineCreate.cpp
-index 9596ab21..c8884435 100644
---- a/lib/tlTimeline/TimelineCreate.cpp
-+++ b/lib/tlTimeline/TimelineCreate.cpp
-@@ -99,7 +99,7 @@ namespace tl
-         public:
-             ZipReader(const std::string& fileName)
-             {
--                mz_zip_reader_create(&reader);
-+                reader = mz_zip_reader_create();
-                 if (!reader)
-                 {
-                     throw std::runtime_error(feather_tk::Format(
-diff --git a/lib/tlTimeline/Util.cpp b/lib/tlTimeline/Util.cpp
-index 611f02ad..338df840 100644
---- a/lib/tlTimeline/Util.cpp
-+++ b/lib/tlTimeline/Util.cpp
-@@ -662,7 +662,7 @@ namespace tl
-                 }
- 
-                 // Open the output file.
--                mz_zip_writer_create(&_writer);
-+                _writer = mz_zip_writer_create();
-                 if (!_writer)
-                 {
-                     throw std::runtime_error(feather_tk::Format("Cannot create writer: \"{0}\"").arg(fileName));
-diff --git a/tlRenderConfig.cmake.in b/tlRenderConfig.cmake.in
-index 11312d32..e6ec1184 100644
---- a/tlRenderConfig.cmake.in
-+++ b/tlRenderConfig.cmake.in
-@@ -9,7 +9,7 @@ include(CMakeFindDependencyMacro)
- find_package(Imath REQUIRED)
- find_package(nlohmann_json REQUIRED)
- find_package(ZLIB REQUIRED)
--find_package(minizip REQUIRED)
-+find_package(minizip-ng REQUIRED)
- find_package(OpenTimelineIO REQUIRED)
- 
- # OpenColorIO dependencies
diff --git a/pkgs/by-name/tl/tlrender/package.nix b/pkgs/by-name/tl/tlrender/package.nix
index 6166378057dd..28b3fd0aa255 100644
--- a/pkgs/by-name/tl/tlrender/package.nix
+++ b/pkgs/by-name/tl/tlrender/package.nix
@@ -7,7 +7,7 @@
 
   bzip2,
   feather-tk,
-  ffmpeg_7,
+  ffmpeg,
   freetype,
   glfw,
   imath,
@@ -26,7 +26,6 @@
   opentimelineio,
   openusd,
   plutovg,
-  SDL2,
   sdl3,
   xz,
   zlib,
@@ -35,8 +34,6 @@
   # optional dependencies
   enableNet ? false,
   enableOcio ? true,
-  enableSdl2 ? true,
-  enableSdl3 ? false,
   enableJpeg ? true,
   enableTiff ? true,
   enableStb ? true,
@@ -49,44 +46,28 @@
   enableShared ? !stdenv.hostPlatform.isStatic,
   enableProgram ? true,
   enableExamples ? false,
+  subprocess-h,
+  openimageio,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tlrender";
-  version = "0.10.0";
+  version = "0.29.0";
 
   src = fetchFromGitHub {
     owner = "grizzlypeak3d";
     repo = "tlRender";
     tag = finalAttrs.version;
-    hash = "sha256-TxiDZtMvNmrV1FKXZnekCZHnr/eCWZlsP6VJRnaoWg4=";
+    hash = "sha256-nnYTQZCoH4N/k7HCWZ3ilAg6p9xticVpm4iylgc+Wog=";
   };
 
-  patches = [
-    # Minizip-ng 4 support: https://github.com/grizzlypeak3d/tlRender/pull/145
-    ./minizip-ng-4.patch
-  ];
-
-  postPatch = ''
-    substituteInPlace CMakeLists.txt \
-      --replace-fail "include(Package)" ""
-
-    substituteInPlace lib/tlCore/CMakeLists.txt \
-      --replace-fail "SDL2::SDL2-static" "SDL2::SDL2" \
-      --replace-fail "SDL3::SDL3-static" "SDL3::SDL3" \
-
-    substituteInPlace lib/tlIO/CMakeLists.txt \
-      --replace-fail \
-        "list(APPEND LIBRARIES_PRIVATE libjpeg-turbo::turbojpeg-static)" \
-        "list(APPEND LIBRARIES_PRIVATE libjpeg-turbo::jpeg libjpeg-turbo::turbojpeg)"
-  '';
-
   nativeBuildInputs = [
     cmake
     pkg-config
   ];
 
   buildInputs = [
+    sdl3
     bzip2 # required by minizip-ng
     feather-tk
     freetype # required by feather-tk
@@ -99,30 +80,26 @@ stdenv.mkDerivation (finalAttrs: {
     nlohmann_json
     openssl # required by minizip-ng
     opentimelineio
+    opencolorio
+    openimageio
     plutovg # required by feather-tk -> lunasvg
     xz # libLZMA, required by minizip-ng
     zlib # required by minizip-ng
     zstd # required by minizip-ng
+    subprocess-h
   ]
   ++ lib.optionals enableNet [ nasm ]
   ++ lib.optionals enableOcio [ opencolorio ]
-  ++ lib.optionals enableSdl2 [ SDL2 ]
-  ++ lib.optionals enableSdl3 [ sdl3 ]
   ++ lib.optionals enableJpeg [ libjpeg ]
   ++ lib.optionals enableTiff [ libtiff ]
   ++ lib.optionals enablePng [ libpng ]
   ++ lib.optionals enableOpenexr [ openexr ]
-  ++ lib.optionals enableFfmpeg [ ffmpeg_7 ]
+  ++ lib.optionals enableFfmpeg [ ffmpeg ]
   ++ lib.optionals enableUsd [ openusd ];
 
   cmakeFlags = [
-    # Match the upstream SuperBuild; GCC 16's default C++20 breaks u8string() conversions.
-    (lib.cmakeFeature "CMAKE_CXX_STANDARD" "17")
-
     (lib.cmakeBool "TLRENDER_NET" enableNet)
     (lib.cmakeBool "TLRENDER_OCIO" enableOcio)
-    (lib.cmakeBool "TLRENDER_SDL2" enableSdl2)
-    (lib.cmakeBool "TLRENDER_SDL3" enableSdl3)
     (lib.cmakeBool "TLRENDER_JPEG" enableJpeg)
     (lib.cmakeBool "TLRENDER_TIFF" enableTiff)
     (lib.cmakeBool "TLRENDER_STB" enableStb)
@@ -130,6 +107,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "TLRENDER_EXR" enableOpenexr)
     (lib.cmakeBool "TLRENDER_FFMPEG" enableFfmpeg)
     (lib.cmakeBool "TLRENDER_USD" enableUsd)
+    (lib.cmakeBool "TLRENDER_FTK_PACKAGE" true)
 
     (lib.cmakeBool "BUILD_SHARED_LIBS" enableShared)
     (lib.cmakeBool "TLRENDER_PROGRAMS" enableProgram)
