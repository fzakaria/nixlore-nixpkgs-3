From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] impacto: init at 1.0.0
Date: Thu, 24 Dec 2026 09:17:04 +0000
Message-ID: <606826.patch.62838709d24a@nixpkgs.nixlore.dev>
In-Reply-To: <606826@nixpkgs.nixlore.dev>
References: <606826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606826/commits/62838709d24ac359f2bf682925fb14bafe3eeaa6
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../im/impacto/macos-bundle-icon.patch        |  23 ++
 .../by-name/im/impacto/openal-soft-1.24.patch |  54 +++++
 pkgs/by-name/im/impacto/package.nix           | 221 ++++++++++++++++++
 .../im/impacto/use-nixpkgs-dependencies.patch |  64 +++++
 4 files changed, 362 insertions(+)
 create mode 100644 pkgs/by-name/im/impacto/macos-bundle-icon.patch
 create mode 100644 pkgs/by-name/im/impacto/openal-soft-1.24.patch
 create mode 100644 pkgs/by-name/im/impacto/package.nix
 create mode 100644 pkgs/by-name/im/impacto/use-nixpkgs-dependencies.patch

diff --git a/pkgs/by-name/im/impacto/macos-bundle-icon.patch b/pkgs/by-name/im/impacto/macos-bundle-icon.patch
new file mode 100644
index 000000000000..e256b69b24ca
--- /dev/null
+++ b/pkgs/by-name/im/impacto/macos-bundle-icon.patch
@@ -0,0 +1,23 @@
+From 19fa418b9a1e71f577697e58a5d345dcfee6f67b Mon Sep 17 00:00:00 2001
+From: Gunoshozo <gunoshozo@gmail.com>
+Date: Tue, 22 Dec 2026 02:03:23 +0400
+Subject: [PATCH] Add missing icon for bundle plist
+
+---
+ macos/Impacto.plist.in | 3 +++
+ 1 file changed, 3 insertions(+)
+
+diff --git a/macos/Impacto.plist.in b/macos/Impacto.plist.in
+index 3ad82b3665f3a59089f814d47964810f7bc0ee33..e415454bdc137c13ee7c494513cb05fb653020d8 100644
+--- a/macos/Impacto.plist.in
++++ b/macos/Impacto.plist.in
+@@ -8,6 +8,9 @@
+ 		<key>CFBundleExecutable</key>
+ 		<string>${MACOSX_BUNDLE_EXECUTABLE_NAME}</string>
+ 
++		<key>CFBundleIconFile</key>
++		<string>${MACOSX_BUNDLE_ICON_FILE}</string>
++
+ 		<key>CFBundleGetInfoString</key>
+ 		<string>${MACOSX_BUNDLE_INFO_STRING}</string>
+ 
diff --git a/pkgs/by-name/im/impacto/openal-soft-1.24.patch b/pkgs/by-name/im/impacto/openal-soft-1.24.patch
new file mode 100644
index 000000000000..81902652793b
--- /dev/null
+++ b/pkgs/by-name/im/impacto/openal-soft-1.24.patch
@@ -0,0 +1,54 @@
+diff --git a/src/audio/openal/audiobackend.cpp b/src/audio/openal/audiobackend.cpp
+index 4fe38f06..8cbf4aaf 100644
+--- a/src/audio/openal/audiobackend.cpp
++++ b/src/audio/openal/audiobackend.cpp
+@@ -9,11 +9,11 @@ namespace OpenAL {
+ static ALCdevice* AlcDevice = 0;
+ static ALCcontext* AlcContext = 0;
+ static bool IsReopenSupported = false;
+-#if ALC_SOFT_system_events
++#ifdef ALC_SOFT_system_events
+ static LPALCEVENTCALLBACKSOFT EventCallBackFunc = 0;
+ static LPALCEVENTCONTROLSOFT EventControlFunc = 0;
+ #endif
+-#if ALC_SOFT_reopen_device
++#ifdef ALC_SOFT_reopen_device
+ static LPALCREOPENDEVICESOFT ReopenSoftFunc = 0;
+ #endif
+ void AL_APIENTRY DefaultDeviceChangedEventCallback(
+@@ -46,7 +46,7 @@ bool AudioBackend::Init() {
+ 
+ bool AudioBackend::Reinit() {
+   DeviceChanged = false;
+-#if ALC_SOFT_reopen_device
++#ifdef ALC_SOFT_reopen_device
+   if (IsReopenSupported) {
+     if (ReopenSoftFunc) {
+       return ReopenSoftFunc(AlcDevice, NULL, NULL);
+@@ -82,7 +82,7 @@ void AudioBackend::Shutdown() {
+ bool AudioBackend::DidDeviceChanged() { return DeviceChanged; }
+ 
+ bool AudioBackend::ReopenSupported() {
+-#if ALC_SOFT_reopen_device
++#ifdef ALC_SOFT_reopen_device
+   return IsReopenSupported && ReopenSoftFunc && EventControlFunc &&
+          EventCallBackFunc;
+ #else
+@@ -91,7 +91,7 @@ bool AudioBackend::ReopenSupported() {
+ }
+ 
+ void AudioBackend::InitAlextFunctions() {
+-#if ALC_SOFT_system_events
++#ifdef ALC_SOFT_system_events
+   if (alcIsExtensionPresent(AlcDevice, "ALC_SOFT_system_events") == AL_TRUE) {
+     EventControlFunc = (LPALCEVENTCONTROLSOFT)alcGetProcAddress(
+         AlcDevice, "alcEventControlSOFT");
+@@ -106,7 +106,7 @@ void AudioBackend::InitAlextFunctions() {
+       EventCallBackFunc((ALCEVENTPROCTYPESOFT)DefaultDeviceChangedEventCallback,
+                         &DeviceChanged);
+     }
+-#if ALC_SOFT_reopen_device
++#ifdef ALC_SOFT_reopen_device
+     if (alcIsExtensionPresent(AlcDevice, "ALC_SOFT_reopen_device") ==
+         AL_FALSE) {
+       ImpLog(LogLevel::Error, LogChannel::Audio,
diff --git a/pkgs/by-name/im/impacto/package.nix b/pkgs/by-name/im/impacto/package.nix
new file mode 100644
index 000000000000..4e1208e20555
--- /dev/null
+++ b/pkgs/by-name/im/impacto/package.nix
@@ -0,0 +1,221 @@
+{
+  lib,
+  stdenv,
+  applyPatches,
+  fetchFromGitHub,
+  fetchpatch2,
+  cmake,
+  ninja,
+  pkg-config,
+  makeBinaryWrapper,
+  avcpp,
+  boost,
+  concurrentqueue,
+  dav1d,
+  ffmpeg,
+  fmt,
+  freetype,
+  glm,
+  harfbuzz,
+  libass,
+  libGL,
+  libogg,
+  libopus,
+  libvorbis,
+  libwebp,
+  openal,
+  pugixml,
+  readerwriterqueue,
+  sdl3,
+  toml11,
+  unordered_dense,
+  utf8cpp,
+  vulkan-headers,
+  vulkan-loader,
+  zlib,
+  nix-update-script,
+}:
+
+let
+  dataDir =
+    if stdenv.hostPlatform.isDarwin then
+      "Applications/Impacto.app/Contents/Resources"
+    else
+      "share/impacto";
+  program =
+    if stdenv.hostPlatform.isDarwin then
+      "Applications/Impacto.app/Contents/MacOS/Impacto"
+    else
+      "share/impacto/impacto";
+
+  # Where impacto keeps its config and logs (SDL_GetPrefPath)
+  userDataDir =
+    if stdenv.hostPlatform.isDarwin then
+      ''os.getenv("HOME") .. "/Library/Application Support"''
+    else
+      ''(os.getenv("XDG_DATA_HOME") or (os.getenv("HOME") .. "/.local/share"))'';
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "impacto";
+  version = "1.0.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "CommitteeOfZero";
+    repo = "impacto";
+    tag = finalAttrs.version;
+    hash = "sha256-2I8Jv4HY8Cv+k3Q++I8XSpMi5MFj1/F5Qjk3qQFmI+0=";
+  };
+
+  patches = [
+    # Use nixpkgs' libraries instead of the ones vcpkg provides, and don't
+    # copy them into the package
+    ./use-nixpkgs-dependencies.patch
+    # Create ~/.config/Committee of Zero/Impacto on first start
+    # https://github.com/CommitteeOfZero/impacto/pull/637, remove with the next release
+    (fetchpatch2 {
+      url = "https://github.com/CommitteeOfZero/impacto/commit/89e4cd37a61a8017c088cb5b641d8304b7ff98a6.patch?full_index=1";
+      hash = "sha256-j1iC5nem/H3NLqDdgvZnUDIL8+LftXAb80+lTywcoao=";
+    })
+    # Show the app icon on darwin
+    # https://github.com/CommitteeOfZero/impacto/pull/639, remove once merged and released
+    ./macos-bundle-icon.patch
+    # OpenAL Soft defines these extension macros as empty before 1.25
+    # Remove once openal-soft >= 1.25 reaches master
+    ./openal-soft-1.24.patch
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+    makeBinaryWrapper
+  ];
+
+  buildInputs = [
+    avcpp
+    boost
+    concurrentqueue
+    dav1d
+    ffmpeg
+    fmt
+    freetype
+    glm
+    harfbuzz
+    libass
+    libGL
+    libogg
+    libopus
+    libvorbis
+    libwebp
+    openal
+    pugixml
+    readerwriterqueue
+    sdl3
+    toml11
+    unordered_dense
+    utf8cpp
+    vulkan-headers
+    vulkan-loader
+    zlib
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeFeature "CMAKE_INSTALL_PREFIX" "${placeholder "out"}/share/impacto")
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_LIBATRAC9" "${finalAttrs.passthru.sources.libatrac9}")
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_MAGIC_ENUM" "${finalAttrs.passthru.sources.magic-enum}")
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_IMGUI" "${finalAttrs.passthru.sources.imgui}")
+    (lib.cmakeBool "FETCHCONTENT_FULLY_DISCONNECTED" true)
+    # impacto turns this off for itself, but not for its vendored libraries;
+    # the scanner can't find the C++ headers on darwin
+    (lib.cmakeBool "CMAKE_CXX_SCAN_FOR_MODULES" false)
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # libatrac9 is installed in the bundle's Frameworks, which is on the rpath
+    (lib.cmakeFeature "CMAKE_INSTALL_NAME_DIR" "@rpath")
+  ];
+
+  postInstall =
+    lib.optionalString stdenv.hostPlatform.isDarwin ''
+      # impacto looks for its data in the bundle's Resources on darwin
+      mkdir -p $out/Applications
+      mv $out/share/impacto/Impacto.app $out/Applications/
+      mv $out/share/impacto/{profiles,gamedefinitions.lua} $out/Applications/Impacto.app/Contents/Resources/
+      rm -r $out/share
+    ''
+    + ''
+      # Keep impacto's own files in the store, and game data, patches and saves
+      # next to its config and logs in the user's data directory
+      cat > $out/${dataDir}/basepaths.lua <<EOF
+      local dataDir = ${userDataDir} .. "/Committee of Zero/Impacto"
+      root.BasePaths = {
+        RootInstallDir = "$out/${dataDir}",
+        RootGamedataDir = dataDir .. "/gamedata",
+        RootProfilesDir = "$out/${dataDir}/profiles",
+        RootPatchesDir = dataDir .. "/patches",
+        RootSavesDir = dataDir .. "/saves",
+      };
+      EOF
+
+      makeWrapper $out/${program} $out/bin/impacto
+    '';
+
+  # The program lives next to its data files in share/impacto
+  stripDebugList = [ "share/impacto" ];
+
+  passthru = {
+    # Pinned in impacto's CMakeLists.txt; check them when updating
+    sources = {
+      # FetchContent skips PATCH_COMMAND when the source is given
+      libatrac9 = applyPatches {
+        name = "libatrac9-source";
+        src = fetchFromGitHub {
+          owner = "Thealexbarney";
+          repo = "LibAtrac9";
+          rev = "efca2e3af35562a09a9bb6deed90e45b4b824dc4";
+          hash = "sha256-V919MhVCPG11k1qGJWKp52HZEkbYU/+Ca4qF18ougiA=";
+        };
+        postPatch = ''
+          cp ${finalAttrs.src}/vendor/patches/LibAtrac9/CMakeLists.txt .
+
+          # Copy the header now, since the source is read-only during the build
+          install -Dm644 C/src/libatrac9.h include/libatrac9/libatrac9.h
+          substituteInPlace CMakeLists.txt \
+            --replace-fail "file(COPY C/src/libatrac9.h DESTINATION \''${CMAKE_CURRENT_SOURCE_DIR}/include/libatrac9)" ""
+        '';
+      };
+      magic-enum = fetchFromGitHub {
+        owner = "Neargye";
+        repo = "magic_enum";
+        rev = "591b64351ea8442f8b8fa044ff335d6943e8e6e0";
+        hash = "sha256-oEFNs3IiqjkR5BfwEgfybcTbBxo7YbbQCwIfkeP6AF8=";
+      };
+      imgui = fetchFromGitHub {
+        owner = "ocornut";
+        repo = "imgui";
+        tag = "v1.92.9b-docking";
+        hash = "sha256-PknWLxYuXQ73TCFN+eKOJDNLGbg/ZqKSF6mFxkJG6vI=";
+      };
+    };
+
+    updateScript = nix-update-script {
+      # Skip the nightly 1.0.0-dev.N tags
+      extraArgs = [ "--version-regex=^([0-9.]+)$" ];
+    };
+  };
+
+  meta = {
+    description = "Reimplementation of the MAGES. visual novel engine";
+    homepage = "https://github.com/CommitteeOfZero/impacto";
+    changelog = "https://github.com/CommitteeOfZero/impacto/releases/tag/${finalAttrs.src.tag}";
+    license = with lib.licenses; [
+      isc
+      mit # LibAtrac9, magic_enum, imgui
+    ];
+    maintainers = with lib.maintainers; [ iedame ];
+    mainProgram = "impacto";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
diff --git a/pkgs/by-name/im/impacto/use-nixpkgs-dependencies.patch b/pkgs/by-name/im/impacto/use-nixpkgs-dependencies.patch
new file mode 100644
index 000000000000..8424dfc5c404
--- /dev/null
+++ b/pkgs/by-name/im/impacto/use-nixpkgs-dependencies.patch
@@ -0,0 +1,64 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 3791ccea..8fc1bd76 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -1015,8 +1015,12 @@ else ()
+         "$<IF:$<TARGET_EXISTS:SDL3::SDL3>,SDL3::SDL3,SDL3::SDL3-static>"
+     )
+     find_package(Ogg CONFIG REQUIRED)
+-    find_package(Vorbis CONFIG REQUIRED)
+-    find_package(Opus CONFIG REQUIRED)
++    pkg_check_modules(vorbis REQUIRED IMPORTED_TARGET GLOBAL vorbis)
++    pkg_check_modules(vorbisfile REQUIRED IMPORTED_TARGET GLOBAL vorbisfile)
++    add_library(Vorbis::vorbis ALIAS PkgConfig::vorbis)
++    add_library(Vorbis::vorbisfile ALIAS PkgConfig::vorbisfile)
++    pkg_check_modules(opus REQUIRED IMPORTED_TARGET GLOBAL opus)
++    add_library(Opus::opus ALIAS PkgConfig::opus)
+     find_package(WebP CONFIG REQUIRED)
+ 
+     list(APPEND Impacto_Libs
+@@ -1046,14 +1050,14 @@ list(APPEND Impacto_Include_Dirs ${WebP_INCLUDE_DIRS})
+ 
+ find_package(fmt CONFIG REQUIRED)
+ find_package(glm CONFIG REQUIRED)
+-find_package(Boost REQUIRED COMPONENTS circular_buffer)
++find_package(Boost REQUIRED)
+ find_package(pugixml CONFIG REQUIRED)
+ find_package(unordered_dense CONFIG REQUIRED)
+ find_package(readerwriterqueue CONFIG REQUIRED)
+ find_package(concurrentqueue CONFIG REQUIRED)
+ find_package(utf8cpp CONFIG REQUIRED)
+ find_package(toml11 CONFIG REQUIRED)
+-find_package(Freetype CONFIG REQUIRED)
++find_package(Freetype REQUIRED)
+ find_package(harfbuzz CONFIG REQUIRED)
+ 
+ list(APPEND Impacto_Libs
+@@ -1066,7 +1070,7 @@ list(APPEND Impacto_Libs
+         utf8cpp::utf8cpp
+         concurrentqueue::concurrentqueue
+         readerwriterqueue::readerwriterqueue
+-        Boost::circular_buffer
++        Boost::headers
+         toml11::toml11
+         Freetype::Freetype
+         harfbuzz::harfbuzz
+@@ -1230,7 +1234,8 @@ if (NOT DEFINED IMPACTO_DISABLE_FFMPEG)
+     )
+ 
+ 
+-    find_package(FFMPEG REQUIRED)
++    pkg_check_modules(FFMPEG REQUIRED IMPORTED_TARGET libavcodec libavformat libavutil libswresample libswscale)
++    set(FFMPEG_LIBRARIES PkgConfig::FFMPEG)
+     list(APPEND Impacto_Include_Dirs ${FFMPEG_INCLUDE_DIRS})
+     list(APPEND Impacto_Libs ${FFMPEG_LIBRARIES})
+ 
+@@ -1521,8 +1526,6 @@ else()
+ 
+     LIST(APPEND post_exclude_regexes "^/lib" "^/usr" "^/bin" "libvulkan\\.so(\\..*)?")
+     install(TARGETS impacto atrac9
+-        RUNTIME_DEPENDENCIES
+-        POST_EXCLUDE_REGEXES ${post_exclude_regexes}
+         RUNTIME DESTINATION .
+         LIBRARY DESTINATION ./lib
+         FRAMEWORK DESTINATION ./lib
