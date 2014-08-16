From: "Nathaniel Baxter" <nathaniel.baxter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clementine: wrap clementine to stop gst plugin related segfaults clementine: Add libpulse support for playback via pulseaudio clementine: Add gst_plugins_good as a dependancy clementine: Add config options withGstPluginsBad and withGstPluginsUgly to enable relevant gstreamer plugin packages
Date: Sat, 16 Aug 2014 03:52:44 +0000
Message-ID: <3624.patch.51e657e50dee@nixpkgs.nixlore.dev>
In-Reply-To: <3624@nixpkgs.nixlore.dev>
References: <3624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3624/commits/51e657e50dee9e39025f2f3b154bf4c6c8491e7f
X-GitHub-Login: nathanielbaxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/audio/clementine/default.nix | 20 +++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/clementine/default.nix b/pkgs/applications/audio/clementine/default.nix
index 604c35f46ce9..4d6974a33d50 100644
--- a/pkgs/applications/audio/clementine/default.nix
+++ b/pkgs/applications/audio/clementine/default.nix
@@ -1,9 +1,15 @@
 { stdenv, fetchurl, boost, cmake, gettext, gstreamer, gst_plugins_base
 , liblastfm, qt4, taglib, fftw, glew, qjson, sqlite, libgpod, libplist
 , usbmuxd, libmtp, gvfs, libcdio, protobuf, libspotify, qca2, pkgconfig
-, sparsehash, config }:
+, sparsehash, config, makeWrapper, pulseaudio ? null
+, gst_plugins_good, gst_plugins_bad ? null, gst_plugins_ugly ? null }:
+
+assert (config.clementine.withGstPluginsBad or false) -> gst_plugins_bad != null;
+assert (config.clementine.withGstPluginsUgly or false) -> gst_plugins_ugly != null;
 
 let withSpotify = config.clementine.spotify or false;
+    withGstPluginsBad = config.clementine.withGstPluginsBad or false;
+    withGstPluginsUgly = config.clementine.withGstPluginsUgly or false;
 in
 stdenv.mkDerivation {
   name = "clementine-1.2.3";
@@ -22,6 +28,7 @@ stdenv.mkDerivation {
     gettext
     glew
     gst_plugins_base
+    gst_plugins_good
     gstreamer
     gvfs
     libcdio
@@ -38,10 +45,19 @@ stdenv.mkDerivation {
     sqlite
     taglib
     usbmuxd
-  ] ++ stdenv.lib.optional withSpotify libspotify;
+    pulseaudio
+    makeWrapper
+  ] ++ stdenv.lib.optional withSpotify libspotify
+    ++ stdenv.lib.optional withGstPluginsBad gst_plugins_bad
+    ++ stdenv.lib.optional withGstPluginsUgly gst_plugins_ugly;
 
   enableParallelBuilding = true;
 
+  postInstall = ''
+    wrapProgram $out/bin/clementine \
+      --prefix GST_PLUGIN_SYSTEM_PATH : "$GST_PLUGIN_SYSTEM_PATH"
+  '';
+
   meta = with stdenv.lib; {
     homepage = "http://www.clementine-player.org";
     description = "A multiplatform music player";
