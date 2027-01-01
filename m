From: "Ellyse" <ellyse@ellyxir.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vice: add darwin support
Date: Fri, 01 Jan 2027 22:50:29 +0000
Message-ID: <610341.patch.390fd912d24e@nixpkgs.nixlore.dev>
In-Reply-To: <610341@nixpkgs.nixlore.dev>
References: <610341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610341/commits/390fd912d24ee731f8419e76f6d28f495fdc89e8
X-GitHub-Login: ellyxir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vice/package.nix | 29 ++++++++++++++++++++++-------
 1 file changed, 22 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/vi/vice/package.nix b/pkgs/by-name/vi/vice/package.nix
index 4c31f3938f2b..6bb4d6ad68f0 100644
--- a/pkgs/by-name/vi/vice/package.nix
+++ b/pkgs/by-name/vi/vice/package.nix
@@ -25,6 +25,7 @@
   libevdev,
   pulseaudio,
   desktop-file-utils,
+  adwaita-icon-theme,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -52,30 +53,39 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    alsa-lib
     curl
     giflib
     glew
     gtk3
-    libevdev
     libGL
     libGLU
     libpng
-    pulseaudio
     readline
     SDL
     SDL_image
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    alsa-lib
+    libevdev
+    pulseaudio
   ];
 
   configureFlags = [
-    "--enable-sdl2ui"
     "--enable-gtk3ui"
-    "--enable-desktop-files"
     "--disable-pdf-docs"
     "--with-gif"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    "--enable-sdl2ui"
+    "--enable-desktop-files"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    "--disable-arch"
   ];
 
-  env.LIBS = "-lGL";
+  env = lib.optionalAttrs stdenv.hostPlatform.isLinux {
+    LIBS = "-lGL";
+  };
 
   preConfigure = ''
     patchShebangs .
@@ -98,11 +108,16 @@ stdenv.mkDerivation (finalAttrs: {
     done
   '';
 
+  # macOS has no system-wide GTK icon theme
+  preFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    gappsWrapperArgs+=(--prefix XDG_DATA_DIRS : "${adwaita-icon-theme}/share")
+  '';
+
   meta = {
     description = "Emulators for a variety of 8-bit Commodore computers";
     homepage = "https://vice-emu.sourceforge.io/";
     license = lib.licenses.gpl2Plus;
     maintainers = [ lib.maintainers.nekowinston ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 })
