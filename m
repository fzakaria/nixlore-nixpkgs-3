From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] obs-studio: clean up and modernise
Date: Wed, 16 Dec 2026 06:31:35 +0000
Message-ID: <603079.patch.1ac0eec54b90@nixpkgs.nixlore.dev>
In-Reply-To: <603079@nixpkgs.nixlore.dev>
References: <603079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603079/commits/1ac0eec54b90543df4f04601397c87bdb062ce83
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- enable strictDeps and structuredAttrs, and AJA support
- move the runtime libraries from LD_LIBRARY_PATH in the wrapper to the
  RUNPATH of OBS's libraries and modules: libobs-opengl, which libobs
  opens from $out/lib, libvlc and libGL
- always add the driver's runpath with autoAddDriverRunpath, so NVENC
  and CUDA are found without cudaSupport, which now only warns
- take every file of CEF out of fixup and link it back, instead of a
  fixed list
- add jackSupport and vlcSupport
- add passthru.plugins (obs-studio-plugins built against this OBS),
  passthru.withPlugins, and tests: the NixOS test and OBS with every
  plugin for the platform
---
 pkgs/by-name/ob/obs-studio/package.nix | 144 ++++++++++++++-----------
 pkgs/by-name/ob/obs-studio/wrapper.nix |   6 +-
 2 files changed, 86 insertions(+), 64 deletions(-)

diff --git a/pkgs/by-name/ob/obs-studio/package.nix b/pkgs/by-name/ob/obs-studio/package.nix
index 8ae1a48c0883..e48c72396122 100644
--- a/pkgs/by-name/ob/obs-studio/package.nix
+++ b/pkgs/by-name/ob/obs-studio/package.nix
@@ -1,5 +1,4 @@
 {
-  config,
   uthash,
   lib,
   stdenv,
@@ -8,25 +7,25 @@
   nv-codec-headers-12,
   fetchFromGitHub,
   fetchurl,
-  addDriverRunpath,
   autoAddDriverRunpath,
-  cudaSupport ? config.cudaSupport,
+  # Deprecated: OBS's libraries and modules now always find the driver's
+  # libraries (CUDA, NVENC).
+  cudaSupport ? null,
   cmake,
   fdk_aac,
   ffmpeg,
   jansson,
+  jackSupport ? stdenv.hostPlatform.isLinux,
   libjack2,
   libxkbcommon,
-  libpthread-stubs,
-  libxdmcp,
   qt6,
   speex,
   libv4l,
   x264,
   curl,
   wayland,
-  libx11,
   pkg-config,
+  vlcSupport ? stdenv.hostPlatform.isLinux,
   libvlc,
   libGL,
   mbedtls,
@@ -39,7 +38,7 @@
   alsa-lib,
   pulseaudioSupport ? stdenv.hostPlatform.isLinux,
   libpulseaudio,
-  browserSupport ? true,
+  browserSupport ? (lib.importJSON ./cef.json).systems ? ${stdenv.hostPlatform.system},
   cef-binary,
   pciutils,
   pipewireSupport ? stdenv.hostPlatform.isLinux,
@@ -53,6 +52,8 @@
   nlohmann_json,
   websocketpp,
   asio,
+  ajaSupport ? stdenv.hostPlatform.isLinux,
+  libajantv2,
   decklinkSupport ? false,
   blackmagic-desktop-video,
   libdatachannel,
@@ -69,6 +70,9 @@
   lndir,
   makeBinaryWrapper,
   darwin,
+  nixosTests,
+  wrapOBS,
+  obs-studio-plugins,
 }:
 
 let
@@ -98,9 +102,20 @@ let
         inherit (cefInfo) version;
         src = cefSrc;
       };
+
+  # Libraries that OBS opens at runtime: libGL (libobs-opengl), libvlc
+  # (vlc-video, through libobs) and the DeckLink API (decklink).
+  runtimeLibraries = [
+    libGL
+  ]
+  ++ optional vlcSupport libvlc
+  ++ optional decklinkSupport blackmagic-desktop-video;
 in
 stdenv.mkDerivation (finalAttrs: {
-  pname = "obs-studio";
+  pname =
+    lib.warnIf (cudaSupport != null)
+      "obs-studio: cudaSupport is deprecated and does nothing, OBS always finds the driver's libraries"
+      "obs-studio";
   version = "33.0.3";
 
   src = fetchFromGitHub {
@@ -111,6 +126,9 @@ stdenv.mkDerivation (finalAttrs: {
     fetchSubmodules = true;
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   separateDebugInfo = isLinux;
 
   # Build with Ninja instead of Xcode: without its Xcode, SDK and buildspec
@@ -126,7 +144,7 @@ stdenv.mkDerivation (finalAttrs: {
     qt6.wrapQtAppsHook
   ]
   ++ optionals isLinux [
-    addDriverRunpath
+    autoAddDriverRunpath
     wrapGAppsHook3
     kdePackages.extra-cmake-modules
   ]
@@ -136,8 +154,8 @@ stdenv.mkDerivation (finalAttrs: {
     makeBinaryWrapper
     darwin.autoSignDarwinBinariesHook
   ]
-  ++ optional scriptingSupport swig
-  ++ optional cudaSupport autoAddDriverRunpath;
+  # Python's interpreter for SWIG's bindings, and its headers and library below
+  ++ optionals scriptingSupport ([ swig ] ++ optional isLinux python3);
 
   buildInputs = [
     curl
@@ -159,13 +177,9 @@ stdenv.mkDerivation (finalAttrs: {
     uthash
   ]
   ++ optionals isLinux [
-    libjack2
     libv4l
     libxkbcommon
-    libpthread-stubs
-    libxdmcp
     wayland
-    libvlc
     pciutils
     libva
     qt6.qtwayland
@@ -181,12 +195,15 @@ stdenv.mkDerivation (finalAttrs: {
     libiconv
   ]
   ++ optionals scriptingSupport ([ luajit ] ++ optional isLinux python3)
+  ++ optional jackSupport libjack2
+  ++ optional vlcSupport libvlc
   ++ optional alsaSupport alsa-lib
   ++ optional pulseaudioSupport libpulseaudio
   ++ optionals pipewireSupport [
     pipewire
     libdrm
   ]
+  ++ optional ajaSupport libajantv2
   ++ optional browserSupport cef
   ++ optional withFdk fdk_aac;
 
@@ -209,16 +226,21 @@ stdenv.mkDerivation (finalAttrs: {
     # Module search paths are built from it relative to the executable
     (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
     "-Wno-dev" # kill dev warnings that are useless for packaging
-    (lib.cmakeBool "ENABLE_JACK" isLinux)
-    (lib.cmakeBool "ENABLE_WEBRTC" true)
+    (lib.cmakeBool "ENABLE_JACK" jackSupport)
+    (lib.cmakeBool "ENABLE_VLC" vlcSupport)
     (lib.cmakeBool "ENABLE_QSV11" (isLinux && stdenv.hostPlatform.isx86_64))
     (lib.cmakeBool "ENABLE_LIBFDK" withFdk)
     (lib.cmakeBool "ENABLE_SCRIPTING" scriptingSupport)
     (lib.cmakeBool "ENABLE_ALSA" alsaSupport)
     (lib.cmakeBool "ENABLE_PULSEAUDIO" pulseaudioSupport)
     (lib.cmakeBool "ENABLE_PIPEWIRE" pipewireSupport)
-    (lib.cmakeBool "ENABLE_AJA" false) # TODO: fix linking against libajantv2
+    (lib.cmakeBool "ENABLE_AJA" ajaSupport)
     (lib.cmakeBool "ENABLE_BROWSER" browserSupport)
+    (lib.cmakeBool "CMAKE_COMPILE_WARNING_AS_ERROR" false)
+  ]
+  ++ optionals isLinux [
+    # ECM is a build-time tool, so strictDeps hides it from find_package
+    (lib.cmakeFeature "ECM_DIR" "${kdePackages.extra-cmake-modules}/share/ECM/cmake")
   ]
   ++ optionals isDarwin [
     (lib.cmakeFeature "CMAKE_OSX_ARCHITECTURES" stdenv.hostPlatform.darwinArch)
@@ -229,26 +251,16 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "CMAKE_OBJC_COMPILER" "${stdenv.cc}/bin/clang")
     (lib.cmakeFeature "CMAKE_OBJCXX_COMPILER" "${stdenv.cc}/bin/clang++")
     (lib.cmakeBool "CMAKE_CXX_SCAN_FOR_MODULES" false)
-    (lib.cmakeBool "CMAKE_COMPILE_WARNING_AS_ERROR" false)
     # For prebuilt plugins, which link Qt through the rpath.
     (lib.cmakeFeature "CMAKE_INSTALL_RPATH" "${qt6.qtbase}/lib;${qt6.qtsvg}/lib")
     (lib.cmakeFeature "SPARKLE_APPCAST_URL" "")
     (lib.cmakeFeature "SPARKLE_PUBLIC_KEY" "")
     (lib.cmakeBool "ENABLE_VIRTUALCAM" false)
     (lib.cmakeBool "ENABLE_SYPHON" false)
-    (lib.cmakeBool "ENABLE_VLC" false)
     (lib.cmakeBool "ENABLE_SCRIPTING_PYTHON" false)
   ]
   ++ lib.optional browserSupport (lib.cmakeFeature "CEF_ROOT_DIR" "${cef}");
 
-  env.NIX_CFLAGS_COMPILE = toString (
-    [
-      "-Wno-error=deprecated-declarations"
-      "-Wno-error=sign-compare" # https://github.com/obsproject/obs-studio/issues/10200
-    ]
-    ++ optional isLinux "-Wno-error=stringop-overflow="
-  );
-
   # What Xcode would embed in the bundle: OBS's frameworks, libraries and
   # plugins, Lua's module, CEF and its helpers, and Qt's plugins, where the
   # bundle's qt.conf has Qt look for them.
@@ -293,56 +305,66 @@ stdenv.mkDerivation (finalAttrs: {
   dontWrapQtApps = isDarwin;
   dontWrapGApps = true;
   preFixup = lib.optionalString isLinux (
-    let
-      wrapperLibraries = [
-        libx11
-        libvlc
-        libGL
-      ]
-      ++ optionals decklinkSupport [ blackmagic-desktop-video ];
-    in
     ''
-      qtWrapperArgs+=(
-        --prefix LD_LIBRARY_PATH : "$out/lib:${lib.makeLibraryPath wrapperLibraries}"
-        ''${gappsWrapperArgs[@]}
-      )
+      qtWrapperArgs+=(''${gappsWrapperArgs[@]})
     ''
+    # CEF's files are copied from cef-binary, which has already patched them:
+    # take them out of fixup and link them back afterwards.
     + lib.optionalString browserSupport ''
-      # Remove cef components before patchelf, otherwise it will fail
-      rm $out/lib/obs-modules/core/libcef.so
-      rm $out/lib/obs-modules/core/libEGL.so
-      rm $out/lib/obs-modules/core/libGLESv2.so
-      rm $out/lib/obs-modules/core/libvk_swiftshader.so
-      rm $out/lib/obs-modules/core/libvulkan.so.1
-      rm $out/lib/obs-modules/core/chrome-sandbox
+      for file in ${cef}/${cef.buildType}/*; do
+        rm -rf "$out/lib/obs-modules/core/''${file##*/}"
+      done
     ''
   );
 
+  # libobs opens its graphics module (libobs-opengl) from $out/lib. The
+  # driver's libraries come first, from autoAddDriverRunpath.
   postFixup = lib.optionalString isLinux (
-    lib.concatStrings [
-      ''
-        addDriverRunpath $out/lib/lib*.so
-        addDriverRunpath $out/lib/obs-modules/core/*.so
-      ''
-
-      (lib.optionalString browserSupport ''
-        # Link cef components again after patchelfing other libs
-        ln -sf ${cef}/${cef.buildType}/* $out/lib/obs-modules/core/
-      '')
-    ]
+    ''
+      find $out/lib -maxdepth 1 -name 'lib*.so*' -type f -print0 \
+        | xargs -0 patchelf --add-rpath "$out/lib:${lib.makeLibraryPath runtimeLibraries}"
+      find $out/lib/obs-modules/core -name '*.so' -type f -print0 \
+        | xargs -0 patchelf --add-rpath "$out/lib:${lib.makeLibraryPath runtimeLibraries}"
+    ''
+    + lib.optionalString browserSupport ''
+      ln -s ${cef}/${cef.buildType}/* $out/lib/obs-modules/core/
+    ''
   );
 
   passthru = {
     inherit cef;
     updateScript = ./update.sh;
+
+    # obs-studio-plugins, built against this OBS
+    plugins = obs-studio-plugins.override (prev: {
+      callPackage = path: args: prev.callPackage path ({ obs-studio = finalAttrs.finalPackage; } // args);
+    });
+
+    # OBS with plugins from its plugin set, as
+    # obs-studio.withPlugins (plugins: [ plugins.wlrobs ])
+    withPlugins =
+      f:
+      wrapOBS.override { obs-studio = finalAttrs.finalPackage; } {
+        plugins = f finalAttrs.passthru.plugins;
+      };
+
+    tests = {
+      nixos = nixosTests.obs-studio;
+      # Every plugin for this platform
+      wrapped = finalAttrs.finalPackage.withPlugins (
+        plugins:
+        lib.filter (plugin: lib.isDerivation plugin && lib.meta.availableOn stdenv.hostPlatform plugin) (
+          lib.attrValues plugins
+        )
+      );
+    };
   };
 
   meta = {
     description = "Free and open source software for video recording and live streaming";
     longDescription = ''
-      This project is a rewrite of what was formerly known as "Open Broadcaster
-      Software", software originally designed for recording and streaming live
-      video content, efficiently
+      OBS Studio is a rewrite of what was formerly known as Open Broadcaster
+      Software, software for efficiently recording and streaming live video.
     '';
     homepage = "https://obsproject.com";
     changelog = "https://github.com/obsproject/obs-studio/releases/tag/${finalAttrs.version}";
diff --git a/pkgs/by-name/ob/obs-studio/wrapper.nix b/pkgs/by-name/ob/obs-studio/wrapper.nix
index 47c8e7d8bb04..664e196aa14d 100644
--- a/pkgs/by-name/ob/obs-studio/wrapper.nix
+++ b/pkgs/by-name/ob/obs-studio/wrapper.nix
@@ -14,7 +14,7 @@
 
 let
   # Some plugins needs extra environment, see obs-gstreamer for an example.
-  pluginArguments = lib.lists.concatMap (plugin: plugin.obsWrapperArguments or [ ]) plugins;
+  pluginArguments = lib.concatMap (plugin: plugin.obsWrapperArguments or [ ]) plugins;
 in
 if stdenv.hostPlatform.isDarwin then
   # OBS.app, which starts OBS with the plugins' bundles
@@ -53,7 +53,7 @@ if stdenv.hostPlatform.isDarwin then
         $original/Contents/Info.plist > $app/Contents/Info.plist
       makeBinaryWrapper $app/Contents/MacOS/OBS "$app/Contents/MacOS/OBS Studio" \
         ${lib.concatStringsSep " " (
-          [ "--set OBS_PLUGINS_PATH $out/lib/obs-plugins" ] ++ lib.lists.unique pluginArguments
+          [ "--set OBS_PLUGINS_PATH $out/lib/obs-plugins" ] ++ lib.unique pluginArguments
         )}
       ln -s "../Applications/OBS.app/Contents/MacOS/OBS Studio" $out/bin/obs
 
@@ -88,7 +88,7 @@ else
           ''--set OBS_LEGACY_PLUGINS_PATH "${pluginsJoined}/lib/obs-plugins"''
           ''--set OBS_LEGACY_PLUGINS_DATA_PATH "${pluginsJoined}/share/obs/obs-plugins"''
         ]
-        ++ lib.lists.unique pluginArguments;
+        ++ lib.unique pluginArguments;
       in
       # Plugins in the new layout install lib/obs-modules/plugins/<plugin>.so
       # and share/obs/obs-modules/plugins/<plugin>, but OBS_PLUGINS_PATH
