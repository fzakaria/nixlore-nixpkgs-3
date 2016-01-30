From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Use wrapGAppsHook where possible
Date: Sat, 30 Jan 2016 14:44:17 +0000
Message-ID: <12695.patch.f2ef03128a90@nixpkgs.nixlore.dev>
In-Reply-To: <12695@nixpkgs.nixlore.dev>
References: <12695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12695/commits/f2ef03128a9002d7779d3ee0fa8fe74ae3ed1408
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/audio/clementine/default.nix | 17 +++++++----
 pkgs/applications/audio/mopidy/default.nix    |  4 ---
 pkgs/applications/audio/morituri/default.nix  | 11 +++-----
 pkgs/applications/audio/quodlibet/default.nix | 13 +++------
 .../mailreaders/mailnag/default.nix           | 14 ++--------
 .../networking/p2p/transmission/default.nix   | 14 ++++------
 pkgs/applications/video/gnash/default.nix     | 11 ++------
 pkgs/applications/video/kazam/default.nix     | 15 +++++-----
 pkgs/applications/video/miro/default.nix      |  8 ++----
 pkgs/applications/video/pitivi/default.nix    | 20 ++++++-------
 .../video/subtitleeditor/default.nix          | 10 ++-----
 .../gnome-3/3.16/core/sushi/default.nix       | 19 ++++---------
 .../gnome-3/3.16/core/totem/default.nix       | 28 ++++++++++---------
 pkgs/desktops/xfce/applications/parole.nix    | 16 +++++------
 .../xfce/applications/xfce4-mixer.nix         | 16 ++++-------
 .../xfce/applications/xfce4-volumed.nix       | 10 ++-----
 pkgs/desktops/xfce/core/xfce4-panel.nix       | 12 +++-----
 17 files changed, 91 insertions(+), 147 deletions(-)

diff --git a/pkgs/applications/audio/clementine/default.nix b/pkgs/applications/audio/clementine/default.nix
index c9b16b65267d..50712e5b222f 100644
--- a/pkgs/applications/audio/clementine/default.nix
+++ b/pkgs/applications/audio/clementine/default.nix
@@ -1,7 +1,7 @@
 { stdenv, fetchurl, boost, cmake, gettext, gstreamer, gst_plugins_base
 , liblastfm, qt4, taglib, fftw, glew, qjson, sqlite, libgpod, libplist
 , usbmuxd, libmtp, gvfs, libcdio, libspotify, protobuf, qca2, pkgconfig
-, sparsehash, config, makeWrapper, runCommand, gst_plugins }:
+, sparsehash, config, runCommand, gst_plugins, wrapGAppsHook }:
 
 let
   withSpotify = config.clementine.spotify or false;
@@ -71,7 +71,7 @@ let
     '';
     postInstall = ''
       mkdir -p $out/libexec/clementine
-      mv $out/bin/clementine-spotifyblob $out/libexec/clementine
+      mv $out/bin/clementine-spotifyblob $out/libexec/clementine/
       rmdir $out/bin
     '';
     enableParallelBuilding = true;
@@ -92,7 +92,8 @@ with stdenv.lib;
 runCommand "clementine-${version}"
 {
   inherit blob free;
-  buildInputs = [ makeWrapper ] ++ gst_plugins; # for the setup-hooks
+  nativeBuildInputs = [ wrapGAppsHook ];
+  buildInputs = gst_plugins;
   dontPatchELF = true;
   dontStrip = true;
   meta = {
@@ -109,9 +110,13 @@ runCommand "clementine-${version}"
 }
 ''
   mkdir -p $out/bin
-  makeWrapper "$free/bin/${exeName}" "$out/bin/${exeName}" \
-      ${optionalString withSpotify "--set CLEMENTINE_SPOTIFYBLOB \"$blob/libexec/clementine\""} \
-      --prefix GST_PLUGIN_SYSTEM_PATH : "$GST_PLUGIN_SYSTEM_PATH"
+  ln -s "$free/bin/${exeName}" "$out/bin/${exeName}"
+
+  ${optionalString withSpotify ''
+    gappsWrapperArgs+=(--set CLEMENTINE_SPOTIFYBLOB "$blob/libexec/clementine")
+  ''}
+
+  wrapGAppsHook
 
   mkdir -p $out/share
   for dir in applications icons kde4; do
diff --git a/pkgs/applications/audio/mopidy/default.nix b/pkgs/applications/audio/mopidy/default.nix
index ae53008d58c4..43d259b74d13 100644
--- a/pkgs/applications/audio/mopidy/default.nix
+++ b/pkgs/applications/audio/mopidy/default.nix
@@ -23,10 +23,6 @@ pythonPackages.buildPythonPackage rec {
   # There are no tests
   doCheck = false;
 
-  preFixup = ''
-    gappsWrapperArgs+=(--prefix GST_PLUGIN_SYSTEM_PATH : "$GST_PLUGIN_SYSTEM_PATH")
-  '';
-
   meta = with stdenv.lib; {
     homepage = http://www.mopidy.com/;
     description = ''
diff --git a/pkgs/applications/audio/morituri/default.nix b/pkgs/applications/audio/morituri/default.nix
index 2a4ec853cbcf..cfc183a5a7ca 100644
--- a/pkgs/applications/audio/morituri/default.nix
+++ b/pkgs/applications/audio/morituri/default.nix
@@ -1,6 +1,7 @@
 { stdenv, fetchgit, python, pythonPackages, cdparanoia, cdrdao
 , pygobject, gst_python, gst_plugins_base, gst_plugins_good
-, setuptools, utillinux, makeWrapper, substituteAll, autoreconfHook }:
+, setuptools, utillinux, substituteAll, autoreconfHook
+, wrapGAppsHook }:
 
 stdenv.mkDerivation rec {
   name = "morituri-${version}";
@@ -22,7 +23,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ autoreconfHook ];
   buildInputs = [
-    python cdparanoia cdrdao utillinux makeWrapper
+    python cdparanoia cdrdao utillinux wrapGAppsHook
     gst_plugins_base gst_plugins_good
   ] ++ pythonPath;
 
@@ -37,11 +38,7 @@ stdenv.mkDerivation rec {
   dontPatchELF = true;
   dontStrip = true;
 
-  postInstall = ''
-    wrapProgram "$out/bin/rip" \
-      --prefix PYTHONPATH : "$PYTHONPATH" \
-      --prefix GST_PLUGIN_SYSTEM_PATH : "$GST_PLUGIN_SYSTEM_PATH"
-  '';
+  wrapPrefixVariables = "PYTHONPATH";
 
   meta = with stdenv.lib; {
     homepage = http://thomas.apestaart.org/morituri/trac/;
diff --git a/pkgs/applications/audio/quodlibet/default.nix b/pkgs/applications/audio/quodlibet/default.nix
index 38c679d7a3e4..7744d9a93ceb 100644
--- a/pkgs/applications/audio/quodlibet/default.nix
+++ b/pkgs/applications/audio/quodlibet/default.nix
@@ -1,6 +1,7 @@
 { stdenv, fetchurl, python, buildPythonPackage, mutagen, pygtk, pygobject, intltool
-, pythonDBus, gst_python, withGstPlugins ? false, gst_plugins_base ? null
-, gst_plugins_good ? null, gst_plugins_ugly ? null, gst_plugins_bad ? null }:
+, pythonDBus, gst_python, wrapGAppsHook
+, withGstPlugins ? true, gst_plugins_base ? null, gst_plugins_good ? null
+, gst_plugins_ugly ? null, gst_plugins_bad ? null }:
 
 assert withGstPlugins -> gst_plugins_base != null
                          || gst_plugins_good != null
@@ -46,18 +47,12 @@ buildPythonPackage {
 
   buildInputs = stdenv.lib.optionals withGstPlugins [
     gst_plugins_base gst_plugins_good gst_plugins_ugly gst_plugins_bad
-  ];
+  ] ++ stdenv.lib.optionals withGstPlugins [ wrapGAppsHook ];
 
   propagatedBuildInputs = [
     mutagen pygtk pygobject pythonDBus gst_python intltool
   ];
 
-  postInstall = stdenv.lib.optionalString withGstPlugins ''
-    # Wrap quodlibet so it finds the GStreamer plug-ins
-    wrapProgram "$out/bin/quodlibet" --prefix \
-      GST_PLUGIN_SYSTEM_PATH ":" "$GST_PLUGIN_SYSTEM_PATH"                                                     \
-  '';
-
   meta = {
     description = "GTK+-based audio player written in Python, using the Mutagen tagging library";
 
diff --git a/pkgs/applications/networking/mailreaders/mailnag/default.nix b/pkgs/applications/networking/mailreaders/mailnag/default.nix
index 4818de49e42b..14f177506351 100644
--- a/pkgs/applications/networking/mailreaders/mailnag/default.nix
+++ b/pkgs/applications/networking/mailreaders/mailnag/default.nix
@@ -1,5 +1,5 @@
 { stdenv, buildPythonPackage, fetchurl, gettext, gtk3, pythonPackages
-, gdk_pixbuf, libnotify, gst_all_1
+, gdk_pixbuf, libnotify, gst_all_1, wrapGAppsHook
 , libgnome_keyring3 ? null, networkmanager ? null
 }:
 
@@ -17,18 +17,10 @@ buildPythonPackage rec {
     pythonPackages.pyxdg gdk_pixbuf libnotify gst_all_1.gstreamer
     gst_all_1.gst-plugins-base gst_all_1.gst-plugins-good
     gst_all_1.gst-plugins-bad libgnome_keyring3 networkmanager
+    wrapGAppsHook
   ];
 
-  preFixup = ''
-    for script in mailnag mailnag-config; do
-      wrapProgram $out/bin/$script \
-        --set GDK_PIXBUF_MODULE_FILE "$GDK_PIXBUF_MODULE_FILE" \
-        --prefix GI_TYPELIB_PATH : "$GI_TYPELIB_PATH" \
-        --prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0" \
-        --prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH:$out/share" \
-        --prefix PYTHONPATH : "$PYTHONPATH"
-    done
-  '';
+  wrapPrefixVariables = [ "PYTHONPATH" ];
 
   meta = with stdenv.lib; {
     description = "An extensible mail notification daemon";
diff --git a/pkgs/applications/networking/p2p/transmission/default.nix b/pkgs/applications/networking/p2p/transmission/default.nix
index e81ef7a4f9ff..c910b32bb5b0 100644
--- a/pkgs/applications/networking/p2p/transmission/default.nix
+++ b/pkgs/applications/networking/p2p/transmission/default.nix
@@ -1,6 +1,6 @@
-{ stdenv, fetchurl, pkgconfig, intltool, file, makeWrapper
+{ stdenv, fetchurl, pkgconfig, intltool, file, wrapGAppsHook
 , openssl, curl, libevent, inotify-tools, systemd, zlib
-, enableGTK3 ? false, gtk3
+, enableGTK3 ? false, gtk3, hicolor_icon_theme
 }:
 
 let
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
   };
 
   buildInputs = [ pkgconfig intltool file openssl curl libevent inotify-tools zlib ]
-    ++ optionals enableGTK3 [ gtk3 makeWrapper ]
+    ++ optionals enableGTK3 [ gtk3 wrapGAppsHook hicolor_icon_theme ]
     ++ optional stdenv.isLinux systemd;
 
   preConfigure = ''
@@ -28,11 +28,9 @@ stdenv.mkDerivation rec {
   configureFlags = [ "--with-systemd-daemon" ]
     ++ optional enableGTK3 "--with-gtk";
 
-  preFixup = optionalString enableGTK3 /* gsettings schemas for file dialogues */ ''
-    rm "$out/share/icons/hicolor/icon-theme.cache"
-    wrapProgram "$out/bin/transmission-gtk" \
-      --prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH"
-  '';
+#  preFixup = optionalString enableGTK3 /* gsettings schemas for file dialogues */ ''
+#    rm "$out/share/icons/hicolor/icon-theme.cache"
+#  '';
 
   meta = with stdenv.lib; {
     description = "A fast, easy and free BitTorrent client";
diff --git a/pkgs/applications/video/gnash/default.nix b/pkgs/applications/video/gnash/default.nix
index f53ce93328bf..433cd9b0ecb6 100644
--- a/pkgs/applications/video/gnash/default.nix
+++ b/pkgs/applications/video/gnash/default.nix
@@ -5,7 +5,7 @@
 , boost, freetype, agg, dbus, curl, pkgconfig, gettext
 , glib, gtk, gtkglext, pangox_compat, xlibsWrapper, ming, dejagnu, python, perl
 , freefont_ttf, haxe, swftools
-, lib, makeWrapper
+, lib, wrapGAppsHook
 , xulrunner }:
 
 assert stdenv ? glibc;
@@ -56,7 +56,7 @@ stdenv.mkDerivation rec {
     libogg libxml2 libjpeg mesa libpng libungif boost freetype agg
     dbus curl pkgconfig glib gtk gtkglext pangox_compat
     xulrunner
-    makeWrapper
+    wrapGAppsHook
   ]
 
   ++ (stdenv.lib.optionals doCheck [
@@ -91,13 +91,6 @@ stdenv.mkDerivation rec {
   preInstall = ''mkdir -p $out/plugins'';
   postInstall = ''
     make install-plugins
-
-    # Wrap programs so the find the GStreamer plug-ins they need
-    # (e.g., gst-ffmpeg is needed to watch movies such as YouTube's).
-    for prog in "$out/bin/"*
-    do
-      wrapProgram "$prog" --prefix GST_PLUGIN_SYSTEM_PATH ":" "$GST_PLUGIN_SYSTEM_PATH"
-    done
   '';
 
   meta = {
diff --git a/pkgs/applications/video/kazam/default.nix b/pkgs/applications/video/kazam/default.nix
index 17bf282a459a..02ab483f0fa2 100644
--- a/pkgs/applications/video/kazam/default.nix
+++ b/pkgs/applications/video/kazam/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, python3Packages, gst_all_1, makeWrapper, gobjectIntrospection
+{ stdenv, fetchurl, python3Packages, gst_all_1, wrapGAppsHook, gobjectIntrospection
 , gtk3, libwnck3, keybinder, intltool, libcanberra }:
 
 
@@ -16,7 +16,7 @@ python3Packages.buildPythonPackage rec {
   buildInputs = with python3Packages;
     [ pygobject3 pyxdg pycairo gst_all_1.gstreamer gst_all_1.gst-plugins-base
       gst_all_1.gst-plugins-good gobjectIntrospection gtk3 libwnck3 distutils_extra
-      intltool dbus ];
+      intltool dbus wrapGAppsHook ];
 
   # TODO: figure out why PYTHONPATH is not passed automatically for those programs
   pythonPath = with python3Packages;
@@ -32,12 +32,11 @@ python3Packages.buildPythonPackage rec {
   doCheck = false;
 
   preFixup = ''
-    wrapProgram $out/bin/kazam \
-      --prefix GI_TYPELIB_PATH : "$GI_TYPELIB_PATH" \
-      --prefix LD_LIBRARY_PATH ":" "${gtk3}/lib:${gst_all_1.gstreamer}/lib:${keybinder}/lib" \
-      --prefix GST_PLUGIN_SYSTEM_PATH : "$GST_PLUGIN_SYSTEM_PATH" \
-      --prefix XDG_DATA_DIRS : "${gtk3}/share" \
-      --set GST_REGISTRY "/tmp/kazam.gstreamer.registry";
+    gappsWrapperArgs+=(
+      --prefix LD_LIBRARY_PATH ":" "${gtk3}/lib:${gst_all_1.gstreamer}/lib:${keybinder}/lib"
+      --prefix XDG_DATA_DIRS : "${gtk3}/share"
+      --set GST_REGISTRY "/tmp/kazam.gstreamer.registry"
+    )
   '';
 
 
diff --git a/pkgs/applications/video/miro/default.nix b/pkgs/applications/video/miro/default.nix
index 6585306b2898..79a05ab04e0a 100644
--- a/pkgs/applications/video/miro/default.nix
+++ b/pkgs/applications/video/miro/default.nix
@@ -2,7 +2,7 @@
 , pyrex096, ffmpeg, boost, glib, pygobject, gtk2, webkitgtk2, libsoup, pygtk
 , taglib, sqlite, pycurl, mutagen, pycairo, pythonDBus, pywebkitgtk
 , libtorrentRasterbar, glib_networking, gsettings_desktop_schemas
-, gst_python, gst_plugins_base, gst_plugins_good, gst_ffmpeg
+, gst_python, gst_plugins_base, gst_plugins_good, gst_ffmpeg, wrapGAppsHook
 , enableBonjour ? false, avahi ? null
 }:
 
@@ -62,15 +62,11 @@ buildPythonPackage rec {
 
   postInstall = ''
     mv "$out/bin/miro.real" "$out/bin/miro"
-    wrapProgram "$out/bin/miro" \
-      --prefix GST_PLUGIN_SYSTEM_PATH : "$GST_PLUGIN_SYSTEM_PATH" \
-      --prefix GIO_EXTRA_MODULES : "${glib_networking}/lib/gio/modules" \
-      --prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH:$out/share"
   '';
 
   buildInputs = [
     pkgconfig pyrex096 ffmpeg boost glib pygobject gtk2 webkitgtk2 libsoup
-    pygtk taglib gsettings_desktop_schemas sqlite
+    pygtk taglib gsettings_desktop_schemas sqlite glib_networking wrapGAppsHook
   ];
 
   propagatedBuildInputs = [
diff --git a/pkgs/applications/video/pitivi/default.nix b/pkgs/applications/video/pitivi/default.nix
index f135630a9a1b..c3d0876f5d13 100644
--- a/pkgs/applications/video/pitivi/default.nix
+++ b/pkgs/applications/video/pitivi/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, pkgconfig, intltool, itstool, makeWrapper
+{ stdenv, fetchurl, pkgconfig, intltool, itstool, wrapGAppsHook
 , python3Packages, gst, gtk3, hicolor_icon_theme
 , gobjectIntrospection, librsvg, gnome3, libnotify
 }:
@@ -26,11 +26,11 @@ in stdenv.mkDerivation rec {
     maintainers = with maintainers; [ iyzsong ];
   };
 
-  nativeBuildInputs = [ pkgconfig intltool itstool makeWrapper ];
+  nativeBuildInputs = [ pkgconfig intltool itstool wrapGAppsHook ];
 
   buildInputs = [
     gobjectIntrospection gtk3 librsvg gnome3.gnome_desktop
-    gnome3.defaultIconTheme
+    gnome3.defaultIconTheme gnome3.dconf
     gnome3.gsettings_desktop_schemas libnotify
   ] ++ (with gst; [
     gstreamer gst-editing-services
@@ -40,11 +40,11 @@ in stdenv.mkDerivation rec {
     python pygobject3 gst-python pyxdg numpy pycairo sqlite3 matplotlib
   ]);
 
-  preFixup = ''
-    wrapProgram "$out/bin/pitivi" \
-      --set GDK_PIXBUF_MODULE_FILE "$GDK_PIXBUF_MODULE_FILE" \
-      --prefix GI_TYPELIB_PATH : "$GI_TYPELIB_PATH" \
-      --prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0" \
-      --prefix XDG_DATA_DIRS : "$XDG_ICON_DIRS:$out/share:$GSETTINGS_SCHEMAS_PATH"
-  '';
+#  preFixup = ''
+#    wrapProgram "$out/bin/pitivi" \
+#      --set GDK_PIXBUF_MODULE_FILE "$GDK_PIXBUF_MODULE_FILE" \
+#      --prefix GI_TYPELIB_PATH : "$GI_TYPELIB_PATH" \
+#      --prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0" \
+#      --prefix XDG_DATA_DIRS : "$XDG_ICON_DIRS:$out/share:$GSETTINGS_SCHEMAS_PATH"
+#  '';
 }
diff --git a/pkgs/applications/video/subtitleeditor/default.nix b/pkgs/applications/video/subtitleeditor/default.nix
index 7c42aebf2bcf..db900ce122ce 100644
--- a/pkgs/applications/video/subtitleeditor/default.nix
+++ b/pkgs/applications/video/subtitleeditor/default.nix
@@ -1,6 +1,6 @@
 { stdenv, fetchurl, desktop_file_utils, enchant, gnome, gstreamer, gstreamermm,
   gst_plugins_base, gst_plugins_good, intltool, hicolor_icon_theme,
-  libsigcxx, libxmlxx, makeWrapper, xdg_utils, pkgconfig } :
+  libsigcxx, libxmlxx, wrapGAppsHook, xdg_utils, pkgconfig } :
 
 let
   ver_maj = "0.41";
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
   buildInputs =  [
     desktop_file_utils enchant gnome.gtk gnome.gtkmm gstreamer gstreamermm
     gst_plugins_base gst_plugins_good intltool hicolor_icon_theme libsigcxx libxmlxx
-    makeWrapper xdg_utils pkgconfig
+    wrapGAppsHook xdg_utils pkgconfig
   ];
 
   src = fetchurl {
@@ -23,12 +23,6 @@ stdenv.mkDerivation rec {
 
   doCheck = true;
 
-  postInstall = ''
-    wrapProgram "$out/bin/subtitleeditor" --prefix \
-      GST_PLUGIN_SYSTEM_PATH ":" "$GST_PLUGIN_SYSTEM_PATH"                                                     \
-  '';
-
-
   meta = {
     description = "GTK+2 application to edit video subtitles";
     longDescription = ''
diff --git a/pkgs/desktops/gnome-3/3.16/core/sushi/default.nix b/pkgs/desktops/gnome-3/3.16/core/sushi/default.nix
index 8e5a1e21f52b..3f5667b7ae42 100644
--- a/pkgs/desktops/gnome-3/3.16/core/sushi/default.nix
+++ b/pkgs/desktops/gnome-3/3.16/core/sushi/default.nix
@@ -1,6 +1,6 @@
 { stdenv, fetchurl, pkgconfig, file, intltool, gobjectIntrospection, glib
 , clutter_gtk, clutter-gst, gnome3, gtksourceview, libmusicbrainz
-, webkitgtk, libmusicbrainz5, icu, makeWrapper, gst_all_1
+, webkitgtk, libmusicbrainz5, icu, wrapGAppsHook, gst_all_1
 , gdk_pixbuf, librsvg, gtk3 }:
 
 stdenv.mkDerivation rec {
@@ -13,20 +13,13 @@ stdenv.mkDerivation rec {
 
   propagatedUserEnvPkgs = [ gst_all_1.gstreamer gst_all_1.gst-plugins-base gst_all_1.gst-plugins-good ];
 
-  buildInputs = [ pkgconfig file intltool gobjectIntrospection glib gtk3
-                  clutter_gtk clutter-gst gnome3.gjs gtksourceview gdk_pixbuf
-                  librsvg gnome3.defaultIconTheme libmusicbrainz5 webkitgtk
-                  gnome3.evince icu makeWrapper ];
+  nativeBuildInputs = [ pkgconfig file intltool wrapGAppsHook ];
 
-  enableParallelBuilding = true;
+  buildInputs = [ gobjectIntrospection glib gtk3 clutter_gtk clutter-gst gnome3.gjs
+                  gtksourceview gdk_pixbuf librsvg gnome3.defaultIconTheme
+                  libmusicbrainz5 webkitgtk gnome3.evince icu ];
 
-  preFixup = ''
-    wrapProgram $out/libexec/sushi-start \
-      --set GDK_PIXBUF_MODULE_FILE "$GDK_PIXBUF_MODULE_FILE" \
-      --prefix GI_TYPELIB_PATH : "$GI_TYPELIB_PATH" \
-      --prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0" \
-      --prefix XDG_DATA_DIRS : "$XDG_ICON_DIRS:$GSETTINGS_SCHEMAS_PATH"
-  '';
+  enableParallelBuilding = true;
 
   meta = with stdenv.lib; {
     homepage = "http://en.wikipedia.org/wiki/Sushi_(software)";
diff --git a/pkgs/desktops/gnome-3/3.16/core/totem/default.nix b/pkgs/desktops/gnome-3/3.16/core/totem/default.nix
index 41f220ec38b8..6885558ef3e7 100644
--- a/pkgs/desktops/gnome-3/3.16/core/totem/default.nix
+++ b/pkgs/desktops/gnome-3/3.16/core/totem/default.nix
@@ -1,7 +1,7 @@
 { stdenv, intltool, fetchurl, gst_all_1
 , clutter_gtk, clutter-gst, pygobject3, shared_mime_info
 , pkgconfig, gtk3, glib
-, bash, makeWrapper, itstool, libxml2, dbus_glib
+, bash, wrapGAppsHook, itstool, libxml2, dbus_glib
 , gnome3, librsvg, gdk_pixbuf, file }:
 
 stdenv.mkDerivation rec {
@@ -20,22 +20,24 @@ stdenv.mkDerivation rec {
 
   propagatedUserEnvPkgs = [ gnome3.gnome_themes_standard ];
 
-  buildInputs = [ pkgconfig gtk3 glib intltool itstool libxml2 gnome3.grilo
+  nativeBuildInputs = [ pkgconfig intltool wrapGAppsHook file ];
+
+  buildInputs = [ gtk3 glib itstool libxml2 gnome3.grilo
                   clutter_gtk clutter-gst gnome3.totem-pl-parser gnome3.grilo-plugins
                   gst_all_1.gstreamer gst_all_1.gst-plugins-base
-                  gst_all_1.gst-plugins-good gst_all_1.gst-plugins-bad
+                  gst_all_1.gst-plugins-good gst_all_1.gst-plugins-bad gst_all_1.gst-plugins-ugly
                   gnome3.libpeas pygobject3 shared_mime_info dbus_glib
                   gdk_pixbuf gnome3.defaultIconTheme librsvg gnome3.gnome_desktop
-                  gnome3.gsettings_desktop_schemas makeWrapper file ];
-
-  preFixup = ''
-    wrapProgram "$out/bin/totem" \
-      --set GDK_PIXBUF_MODULE_FILE "$GDK_PIXBUF_MODULE_FILE" \
-      --prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0" \
-      --prefix GRL_PLUGIN_PATH : "${gnome3.grilo-plugins}/lib/grilo-0.2" \
-      --prefix XDG_DATA_DIRS : "${gnome3.gnome_themes_standard}/share:$XDG_ICON_DIRS:$GSETTINGS_SCHEMAS_PATH"
-
-  '';
+                  gnome3.gsettings_desktop_schemas ];
+
+#  preFixup = ''
+#    wrapProgram "$out/bin/totem" \
+#      --set GDK_PIXBUF_MODULE_FILE "$GDK_PIXBUF_MODULE_FILE" \
+#      --prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0" \
+#      --prefix GRL_PLUGIN_PATH : "${gnome3.grilo-plugins}/lib/grilo-0.2" \
+#      --prefix XDG_DATA_DIRS : "${gnome3.gnome_themes_standard}/share:$XDG_ICON_DIRS:$GSETTINGS_SCHEMAS_PATH"
+#
+#  '';
 
   meta = with stdenv.lib; {
     homepage = https://wiki.gnome.org/Apps/Videos;
diff --git a/pkgs/desktops/xfce/applications/parole.nix b/pkgs/desktops/xfce/applications/parole.nix
index 598c50380928..d1b34b2dca23 100644
--- a/pkgs/desktops/xfce/applications/parole.nix
+++ b/pkgs/desktops/xfce/applications/parole.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, makeWrapper, pkgconfig, intltool, gst_all_1
+{ stdenv, fetchurl, wrapGAppsHook, pkgconfig, intltool, gst_all_1
 , gtk, dbus_glib, libxfce4ui, libxfce4util, xfconf
 , taglib, libnotify
 , withGstPlugins ? true
@@ -15,21 +15,19 @@ stdenv.mkDerivation rec {
   };
   name = "${p_name}-${ver_maj}.${ver_min}";
 
-  nativeBuildInputs = [ pkgconfig intltool ];
+  nativeBuildInputs = [ pkgconfig intltool wrapGAppsHook ];
 
   buildInputs = [
-    makeWrapper 
     gtk dbus_glib libxfce4ui libxfce4util xfconf
     taglib libnotify
-  ] ++ (with gst_all_1; [ gst-plugins-base gst-plugins-good gst-plugins-bad gst-plugins-ugly gst-libav]);
+  ] ++ (stdenv.lib.optionals withGstPlugins
+    (with gst_all_1; [
+      gst-plugins-base gst-plugins-good gst-plugins-bad
+      gst-plugins-ugly gst-libav
+    ]));
 
   configureFlags = [ "--with-gstreamer=1.0" ];
 
-  postInstall = stdenv.lib.optionalString withGstPlugins ''
-    wrapProgram "$out/bin/parole" --prefix \
-      GST_PLUGIN_SYSTEM_PATH_1_0 ":" "$GST_PLUGIN_SYSTEM_PATH_1_0"
-  '';
-
   meta = {
     homepage = "http://goodies.xfce.org/projects/applications/${p_name}";
     description = "Modern simple media player";
diff --git a/pkgs/desktops/xfce/applications/xfce4-mixer.nix b/pkgs/desktops/xfce/applications/xfce4-mixer.nix
index 78c37771811b..047263547509 100644
--- a/pkgs/desktops/xfce/applications/xfce4-mixer.nix
+++ b/pkgs/desktops/xfce/applications/xfce4-mixer.nix
@@ -1,5 +1,5 @@
-{ stdenv, fetchurl, pkgconfig, intltool, makeWrapper
-, glib, gstreamer, gst_plugins_base, gtk
+{ stdenv, fetchurl, pkgconfig, intltool, wrapGAppsHook
+, glib, gstreamer, gst_plugins_base, gtk, hicolor_icon_theme
 , libxfce4util, libxfce4ui, xfce4panel, xfconf, libunique ? null
 , pulseaudioSupport ? false, gst_plugins_good
 }:
@@ -28,17 +28,13 @@ stdenv.mkDerivation rec {
   };
   name = "${p_name}-${ver_maj}.${ver_min}";
 
+  nativeBuildInputs =
+    [ pkgconfig intltool wrapGAppsHook hicolor_icon_theme ];
+
   buildInputs =
-    [ pkgconfig intltool glib gstreamer gtk
-      libxfce4util libxfce4ui xfce4panel xfconf libunique makeWrapper
+    [ glib gstreamer gtk libxfce4util libxfce4ui xfce4panel xfconf libunique
     ] ++ gst_plugins;
 
-  postInstall =
-    ''
-      wrapProgram "$out/bin/xfce4-mixer" \
-        --prefix GST_PLUGIN_SYSTEM_PATH : "$GST_PLUGIN_SYSTEM_PATH"
-    '';
-
   passthru = { inherit gst_plugins; };
 
   meta = {
diff --git a/pkgs/desktops/xfce/applications/xfce4-volumed.nix b/pkgs/desktops/xfce/applications/xfce4-volumed.nix
index b603229e938d..add069d6255e 100644
--- a/pkgs/desktops/xfce/applications/xfce4-volumed.nix
+++ b/pkgs/desktops/xfce/applications/xfce4-volumed.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, pkgconfig, makeWrapper
+{ stdenv, fetchurl, pkgconfig, wrapGAppsHook
 , gstreamer, gtk2, gst_plugins_base, libnotify
 , keybinder, xfconf
 }:
@@ -28,13 +28,7 @@ stdenv.mkDerivation rec {
       keybinder xfconf libnotify
     ];
 
-  nativeBuildInputs = [ pkgconfig makeWrapper ];
-
-  postInstall =
-    ''
-      wrapProgram "$out/bin/xfce4-volumed" \
-        --prefix GST_PLUGIN_SYSTEM_PATH : "$GST_PLUGIN_SYSTEM_PATH"
-    '';
+  nativeBuildInputs = [ pkgconfig wrapGAppsHook ];
 
   meta = with stdenv.lib; {
     homepage = http://www.xfce.org/projects/xfce4-volumed; # referenced but inactive
diff --git a/pkgs/desktops/xfce/core/xfce4-panel.nix b/pkgs/desktops/xfce/core/xfce4-panel.nix
index 0f9066876c66..743fc053e6c0 100644
--- a/pkgs/desktops/xfce/core/xfce4-panel.nix
+++ b/pkgs/desktops/xfce/core/xfce4-panel.nix
@@ -1,6 +1,6 @@
 { stdenv, fetchurl, pkgconfig, intltool, gtk, libxfce4util, libxfce4ui
 , libxfce4ui_gtk3, libwnck, exo, garcon, xfconf, libstartup_notification
-, makeWrapper, xfce4mixer
+, wrapGAppsHook, xfce4mixer
 , withGtk3 ? false, gtk3
 }:
 
@@ -22,19 +22,15 @@ stdenv.mkDerivation rec {
 
   configureFlags = optional withGtk3 "--enable-gtk3";
 
+  nativeBuildInputs = [ pkgconfig intltool wrapGAppsHook ];
+
   buildInputs =
-    [ pkgconfig intltool gtk libxfce4util exo libwnck
-      garcon xfconf libstartup_notification makeWrapper
+    [ gtk libxfce4util exo libwnck garcon xfconf libstartup_notification
     ] ++ xfce4mixer.gst_plugins
       ++ optional withGtk3 gtk3;
 
   propagatedBuildInputs = [ (if withGtk3 then libxfce4ui_gtk3 else libxfce4ui) ];
 
-  postInstall = ''
-    wrapProgram "$out/bin/xfce4-panel" \
-      --prefix GST_PLUGIN_SYSTEM_PATH : "$GST_PLUGIN_SYSTEM_PATH"
-  '';
-
   preFixup = "rm $out/share/icons/hicolor/icon-theme.cache";
 
   enableParallelBuilding = true;
