From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rpcs3: add darwin support
Date: Fri, 01 Jan 2027 01:09:50 +0000
Message-ID: <610010.patch.2c8edd3f8035@nixpkgs.nixlore.dev>
In-Reply-To: <610010@nixpkgs.nixlore.dev>
References: <610010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610010/commits/2c8edd3f8035b0099bc2c07a8137a6120a3228f0
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/rp/rpcs3/package.nix | 63 ++++++++++++++++++++++++++++---
 1 file changed, 58 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/rp/rpcs3/package.nix b/pkgs/by-name/rp/rpcs3/package.nix
index 99c4f8cf0283..7209747ac551 100644
--- a/pkgs/by-name/rp/rpcs3/package.nix
+++ b/pkgs/by-name/rp/rpcs3/package.nix
@@ -4,6 +4,9 @@
   fetchFromGitHub,
   nix-update-script,
   cmake,
+  darwinMinVersionHook,
+  makeWrapper,
+  moltenvk,
   pkg-config,
   git,
   qt6Packages,
@@ -28,7 +31,7 @@
   faudioSupport ? true,
   faudio,
   sdl3,
-  waylandSupport ? true,
+  waylandSupport ? stdenv.hostPlatform.isLinux,
   wayland,
   wrapGAppsHook3,
   miniupnpc,
@@ -71,6 +74,23 @@ stdenv.mkDerivation (finalAttrs: {
     ];
   };
 
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # Use our hidapi
+    substituteInPlace 3rdparty/hidapi/CMakeLists.txt \
+      --replace-fail "hidapi-hidraw" "hidapi"
+    substituteInPlace rpcs3/Input/hid_instance.cpp \
+      --replace-fail '"3rdparty/hidapi/hidapi/mac/hidapi_darwin.h"' "<hidapi_darwin.h>"
+
+    # Disable the updater like on Linux, it replaces the app. Only the updater
+    # needs 7zip
+    substituteInPlace 3rdparty/7zip/CMakeLists.txt \
+      --replace-fail "WIN32 OR APPLE" "WIN32"
+    substituteInPlace rpcs3/rpcs3qt/update_manager.cpp \
+      --replace-fail "defined(_WIN32) || defined(__APPLE__)" "defined(_WIN32)" \
+      --replace-fail "#ifdef __linux__" "#ifndef _WIN32" \
+      --replace-fail $'#elif defined(__APPLE__)\n\t// Execute' $'#elif 0\n\t// Execute'
+  '';
+
   preConfigure = ''
     cat > ./rpcs3/git-version.h <<EOF
     #define RPCS3_GIT_VERSION "nixpkgs-${lib.sources.shortRev finalAttrs.src.rev}"
@@ -107,8 +127,21 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "USE_DISCORD_RPC" enableDiscordRpc)
     (lib.cmakeBool "USE_FAUDIO" faudioSupport)
     (lib.cmakeBool "BUNDLE_UDEV_RULES" true)
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    (lib.cmakeBool "USE_LTO" false)
+    (lib.cmakeBool "USE_SYSTEM_MVK" true)
+    # Use our OpenAL instead of Apple's framework
+    (lib.cmakeFeature "OPENAL_INCLUDE_DIR" "${openal}/include/AL")
+    (lib.cmakeFeature "OPENAL_LIBRARY" "${openal}/lib/libopenal.dylib")
+    # macdeployqt would copy Qt into the bundle
+    (lib.cmakeFeature "MACDEPLOYQT_EXECUTABLE" "true")
   ];
 
+  # Crashes with the firmware installed, PPUAnalyser.cpp makes a std::span
+  # that ends before its start
+  hardeningDisable = [ "libcxxhardeningfast" ];
+
   dontWrapGApps = true;
 
   nativeBuildInputs = [
@@ -116,19 +149,22 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     git
     wrapQtAppsHook
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
     wrapGAppsHook3
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    makeWrapper
   ];
 
   buildInputs = [
     qtbase
     qtmultimedia
     openal
-    glew
     vulkan-headers
     vulkan-loader
     libpng
     ffmpeg
-    libevdev
     zlib
     libusb1
     curl
@@ -138,7 +174,6 @@ stdenv.mkDerivation (finalAttrs: {
     protobuf_33
     # Same version as Mesa's, mixing two versions crashes
     llvm
-    libsm
     opencv.cxxdev
     cubeb
     miniupnpc
@@ -149,6 +184,16 @@ stdenv.mkDerivation (finalAttrs: {
     vulkan-memory-allocator
   ]
   ++ lib.optional faudioSupport faudio
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    glew
+    libevdev
+    libsm
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # os_sync_wait_on_address
+    (darwinMinVersionHook "14.4")
+    moltenvk
+  ]
   ++ lib.optionals waylandSupport [
     wayland
     qtwayland
@@ -156,7 +201,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   doInstallCheck = true;
 
-  preFixup = ''
+  # upstream's CMake only installs on Linux
+  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p $out/Applications
+    cp -r bin/rpcs3.app $out/Applications/RPCS3.app
+    makeWrapper $out/Applications/RPCS3.app/Contents/MacOS/rpcs3 $out/bin/rpcs3
+  '';
+
+  preFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
     qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
   '';
 
@@ -188,6 +240,7 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = [
       "x86_64-linux"
       "aarch64-linux"
+      "aarch64-darwin"
     ];
     mainProgram = "rpcs3";
   };
