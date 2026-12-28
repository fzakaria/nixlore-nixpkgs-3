From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] uzdoom: modernize
Date: Mon, 28 Dec 2026 15:30:13 +0000
Message-ID: <608537.patch.f9e6e78d39f8@nixpkgs.nixlore.dev>
In-Reply-To: <608537@nixpkgs.nixlore.dev>
References: <608537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608537/commits/f9e6e78d39f8db82f212c694d9048e53f6e8e504
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/by-name/uz/uzdoom/package.nix | 37 ++++++++++++++++--------------
 1 file changed, 20 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/uz/uzdoom/package.nix b/pkgs/by-name/uz/uzdoom/package.nix
index 968d749b22ea..15ed8ff4d5d8 100644
--- a/pkgs/by-name/uz/uzdoom/package.nix
+++ b/pkgs/by-name/uz/uzdoom/package.nix
@@ -5,8 +5,6 @@
   alsa-lib,
   bzip2,
   cmake,
-  glib,
-  libGL,
   libsndfile,
   libvpx,
   libwebp,
@@ -22,7 +20,6 @@
   sdl2-compat,
   vulkan-headers,
   vulkan-loader,
-  zlib,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -41,32 +38,27 @@ stdenv.mkDerivation (finalAttrs: {
 
   outputs = [ "out" ] ++ lib.optionals stdenv.hostPlatform.isLinux [ "doc" ];
 
+  # zipdir.py can't parse upstream's timestamp format
   postPatch = ''
-    substituteInPlace cmake/UpdateRevision.cmake \
-      --replace-fail "unknown" "${finalAttrs.src.tag}"
     substituteInPlace cmake/gitinfo.h.in --replace-fail "@Timestamp@" "1980-01-01"
   '';
 
   nativeBuildInputs = [
     cmake
-    makeWrapper
     ninja
     pkg-config
     python3
-  ];
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ makeWrapper ];
 
   buildInputs = [
     bzip2
-    glib
-    libGL
     libsndfile
     libvpx
     libwebp
     mpg123
     openal
     sdl2-compat
-    vulkan-loader
-    zlib
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     alsa-lib
@@ -75,12 +67,18 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     moltenvk
     vulkan-headers
+    vulkan-loader
   ];
 
   cmakeFlags = [
     (lib.cmakeBool "DYN_MPG123" false)
     (lib.cmakeBool "DYN_OPENAL" false)
     (lib.cmakeBool "DYN_SNDFILE" false)
+    (lib.cmakeBool "FORCE_INTERNAL_WEBP" false)
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    (lib.cmakeFeature "INSTALL_PK3_PATH" "share/games/uzdoom")
+    (lib.cmakeBool "SYSTEMINSTALL" true)
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     (lib.cmakeFeature "OPENAL_INCLUDE_DIR" "${openal}/include/AL")
@@ -88,10 +86,10 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "Vulkan_INCLUDE_DIR" "${vulkan-headers}/include")
     (lib.cmakeFeature "Vulkan_MoltenVK_INCLUDE_DIR" "${lib.getDev moltenvk}/include")
     (lib.cmakeFeature "Vulkan_MoltenVK_LIBRARY" "${moltenvk}/lib/libMoltenVK.dylib")
-    (lib.cmakeBool "HAVE_VULKAN" true)
-    (lib.cmakeBool "HAVE_GLES2" false)
   ];
 
+  env.GIT_DESCRIBE = finalAttrs.version;
+
   installPhase = lib.optionalString stdenv.hostPlatform.isDarwin ''
     runHook preInstall
 
@@ -103,10 +101,14 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
-    mv $out/bin/uzdoom $out/share/games/uzdoom/uzdoom
-    makeWrapper $out/share/games/uzdoom/uzdoom $out/bin/uzdoom \
-      --set LD_LIBRARY_PATH ${lib.makeLibraryPath [ vulkan-loader ]}
+  # dlopen'd
+  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+    patchelf $out/bin/uzdoom --add-rpath ${
+      lib.makeLibraryPath [
+        libx11
+        vulkan-loader
+      ]
+    }
   '';
 
   passthru.updateScript = nix-update-script { extraArgs = [ "--version-regex=(^[0-9.]+$)" ]; };
@@ -127,5 +129,6 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     platforms = with lib.platforms; linux ++ darwin;
     mainProgram = "uzdoom";
+    mainDarwinApp = "uzdoom.app";
   };
 })
