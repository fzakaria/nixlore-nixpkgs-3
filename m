From: "Philip Lykke Carlsen" <plcplc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Refactored build inputs and wrapped binary with gstreamer paths
Date: Wed, 21 May 2014 19:12:07 +0000
Message-ID: <2713.patch.edfb1a56a11c@nixpkgs.nixlore.dev>
In-Reply-To: <2713@nixpkgs.nixlore.dev>
References: <2713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2713/commits/edfb1a56a11c0a595f6fb91f52790f4d193c1c9a
X-GitHub-Login: plcplc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/subtitleeditor/default.nix            | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/video/subtitleeditor/default.nix b/pkgs/applications/video/subtitleeditor/default.nix
index e0f3e086b2c9..d2505ca7710b 100644
--- a/pkgs/applications/video/subtitleeditor/default.nix
+++ b/pkgs/applications/video/subtitleeditor/default.nix
@@ -1,6 +1,6 @@
 { stdenv, fetchurl, desktop_file_utils, enchant, gnome, gstreamer, gstreamermm,
   gst_plugins_base, gst_plugins_good, intltool, hicolor_icon_theme,
-  libsigcxx, libxmlxx, xdg_utils, pkgconfig } :
+  libsigcxx, libxmlxx, makeWrapper, xdg_utils, pkgconfig } :
 
 let
   ver_maj = "0.41";
@@ -10,14 +10,12 @@ in
 stdenv.mkDerivation rec {
   name = "subtitle-editor-${ver_maj}.${ver_min}";
 
-  propagatedBuildInputs =  [
+  buildInputs =  [
     desktop_file_utils enchant gnome.gtk gnome.gtkmm gstreamer gstreamermm
     gst_plugins_base gst_plugins_good intltool hicolor_icon_theme libsigcxx libxmlxx
-    xdg_utils
+    makeWrapper xdg_utils pkgconfig
   ];
 
-  nativeBuildInputs = [ pkgconfig ];
-
   src = fetchurl {
     url = "http://download.gna.org/subtitleeditor/${ver_maj}/subtitleeditor-${ver_maj}.${ver_min}.tar.gz";
     md5 = "3c21ccd8296001dcb1a02c62396db1b6";
@@ -25,6 +23,12 @@ stdenv.mkDerivation rec {
 
   doCheck = true;
 
+  postInstall = ''
+    wrapProgram "$out/bin/subtitleeditor" --prefix \
+      GST_PLUGIN_SYSTEM_PATH ":" "$GST_PLUGIN_SYSTEM_PATH"                                                     \
+  '';
+
+
   meta = {
     description = "Subtitle Editor is a GTK+2 tool to edit subtitles for GNU/Linux/*BSD.";
     longDescription = ''
@@ -34,9 +38,8 @@ stdenv.mkDerivation rec {
       to synchronise subtitles to voices.
       '';
     homepage = http://home.gna.org/subtitleeditor;
-    license = stdenv.lib.licences.gpl3;
+    license = stdenv.lib.licenses.gpl3;
     maintainers = stdenv.lib.maintainers.plcplc;
     platforms = stdenv.lib.platforms.linux;
   };
-
 }
