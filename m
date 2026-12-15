From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] neothesia: add darwin support
Date: Tue, 15 Dec 2026 11:19:11 +0000
Message-ID: <602727.patch.411f9f9af0f0@nixpkgs.nixlore.dev>
In-Reply-To: <602727@nixpkgs.nixlore.dev>
References: <602727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602727/commits/411f9f9af0f07f20f1423cd1a141138b5a20f204
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ne/neothesia/package.nix | 48 +++++++++++++++++----------
 1 file changed, 30 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/ne/neothesia/package.nix b/pkgs/by-name/ne/neothesia/package.nix
index 8409021ab071..cfe01f737e8d 100644
--- a/pkgs/by-name/ne/neothesia/package.nix
+++ b/pkgs/by-name/ne/neothesia/package.nix
@@ -2,6 +2,7 @@
   rustPlatform,
   fetchFromGitHub,
   lib,
+  stdenv,
   ffmpeg,
   pkg-config,
   alsa-lib,
@@ -29,6 +30,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [
     ffmpeg
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
     alsa-lib
   ];
 
@@ -45,30 +48,39 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--package=neothesia-cli"
   ];
 
-  postInstall = ''
-    wrapProgram $out/bin/neothesia --prefix LD_LIBRARY_PATH : "${
-      lib.makeLibraryPath [
-        wayland
-        libxkbcommon
-        vulkan-loader
-        libx11
-        libxcursor
-        libxi
-        libxrender
-      ]
-    }"
+  postInstall =
+    lib.optionalString stdenv.hostPlatform.isLinux ''
+      wrapProgram $out/bin/neothesia --prefix LD_LIBRARY_PATH : "${
+        lib.makeLibraryPath [
+          wayland
+          libxkbcommon
+          vulkan-loader
+          libx11
+          libxcursor
+          libxi
+          libxrender
+        ]
+      }"
 
-    install -Dm 644 flatpak/com.github.polymeilex.neothesia.desktop $out/share/applications/com.github.polymeilex.neothesia.desktop
-    install -Dm 644 flatpak/com.github.polymeilex.neothesia.png $out/share/icons/hicolor/256x256/apps/com.github.polymeilex.neothesia.png
-    install -Dm 644 default.sf2 $out/share/neothesia/default.sf2
-    install -Dm 644 flatpak/com.github.polymeilex.neothesia.metainfo.xml -t $out/share/metainfo
-  '';
+      install -Dm 644 flatpak/com.github.polymeilex.neothesia.desktop $out/share/applications/com.github.polymeilex.neothesia.desktop
+      install -Dm 644 flatpak/com.github.polymeilex.neothesia.png $out/share/icons/hicolor/256x256/apps/com.github.polymeilex.neothesia.png
+      install -Dm 644 default.sf2 $out/share/neothesia/default.sf2
+      install -Dm 644 flatpak/com.github.polymeilex.neothesia.metainfo.xml -t $out/share/metainfo
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      # Upstream's app bundle, with default.sf2 and settings.ron in Resources
+      app=$out/Applications/Neothesia.app
+      mkdir -p $app/Contents/MacOS
+      cp -r .github/app/Neothesia.app/Contents/{Info.plist,Resources} $app/Contents
+      mv $out/bin/neothesia $app/Contents/MacOS
+      makeWrapper $app/Contents/MacOS/neothesia $out/bin/neothesia
+    '';
 
   meta = {
     description = "Flashy Synthesia Like Software For Linux, Windows and macOS";
     homepage = "https://github.com/PolyMeilex/Neothesia";
     license = lib.licenses.gpl3;
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
     mainProgram = "neothesia";
     maintainers = [
       lib.maintainers.naxdy
