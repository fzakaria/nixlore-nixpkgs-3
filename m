From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/73] fix: more fixes
Date: Tue, 26 Nov 2019 03:10:34 +0000
Message-ID: <74242.patch.7e2a7325d5b3@nixpkgs.nixlore.dev>
In-Reply-To: <74242@nixpkgs.nixlore.dev>
References: <74242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74242/commits/7e2a7325d5b3c1b23e753cb654ae3a051b02e837
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cinnamon-control-center/default.nix       | 16 ++++++++------
 .../cinnamon/cinnamon-menus/default.nix       | 22 ++++++++++++++-----
 .../cinnamon/cinnamon-session/default.nix     | 12 ++++++----
 pkgs/desktops/cinnamon/cinnamon/default.nix   |  6 ++---
 pkgs/desktops/cinnamon/xapps/default.nix      |  2 ++
 5 files changed, 38 insertions(+), 20 deletions(-)

diff --git a/pkgs/desktops/cinnamon/cinnamon-control-center/default.nix b/pkgs/desktops/cinnamon/cinnamon-control-center/default.nix
index 9c5beffbfdfb..0fa9514c95a8 100644
--- a/pkgs/desktops/cinnamon/cinnamon-control-center/default.nix
+++ b/pkgs/desktops/cinnamon/cinnamon-control-center/default.nix
@@ -1,6 +1,6 @@
 { stdenv, fetchFromGitHub, pkgconfig, autoreconfHook, glib, gettext, cinnamon-desktop, intltool, libxslt, gtk3, libnotify,
 gnome-menus, libxml2, systemd, upower, cinnamon-settings-daemon, colord, polkit, ibus, libcanberra_gtk3, libpulseaudio, isocodes, kerberos,
-libxkbfile}:
+libxkbfile, cinnamon-menus }:
 
 stdenv.mkDerivation rec {
   pname = "cinnamon-control-center";
@@ -17,12 +17,14 @@ stdenv.mkDerivation rec {
 
  # patches = [ ./region.patch ];
 
- buildInputs = [
-    glib gtk3 cinnamon-desktop
-    libnotify gnome-menus libxml2 systemd
-    upower cinnamon-settings-daemon colord
-    polkit ibus libcanberra_gtk3 libpulseaudio
-    isocodes kerberos libxkbfile ];
+ buildInputs = [ gtk3 glib cinnamon-desktop libnotify cinnamon-menus ];
+
+ #buildInputs = [
+  #  glib gtk3 cinnamon-desktop
+  #  libnotify gnome-menus libxml2 systemd
+  #  upower cinnamon-settings-daemon colord
+  #  polkit ibus libcanberra_gtk3 libpulseaudio
+  #  isocodes kerberos libxkbfile ];
 
   nativeBuildInputs = [ pkgconfig autoreconfHook gettext /*gnome_common*/ intltool libxslt ];
 
diff --git a/pkgs/desktops/cinnamon/cinnamon-menus/default.nix b/pkgs/desktops/cinnamon/cinnamon-menus/default.nix
index c03e97ca4db9..64c5dcb1996b 100644
--- a/pkgs/desktops/cinnamon/cinnamon-menus/default.nix
+++ b/pkgs/desktops/cinnamon/cinnamon-menus/default.nix
@@ -1,21 +1,31 @@
-{ fetchFromGitHub, glib, gobjectIntrospection, meson, ninja, pkgconfig, stdenv, wrapGAppsHook }:
+{ fetchFromGitHub, glib, gobjectIntrospection, meson, ninja, pkgconfig, stdenv, wrapGAppsHook, libxml2, cmake }:
 
 stdenv.mkDerivation rec {
   pname = "cinnamon-menus";
-  version = "4.2.0";
+  version = "4.4.0";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "${pname}";
     rev = "${version}";
-    sha256 = "0x7zwymyk72wv1g142iyva0bnz6fgyn32zzlxkcnxwbsr71q7fi7";
+    sha256 = "0q4qj28swi2y93fj7pfil68l2cf9gmhbk6jmr8d70l54xf7sigsh";
   };
 
-  NIX_CFLAGS_COMPILE = "-I${glib.dev}/include/gio-unix-2.0";
+  NIX_CFLAGS_COMPILE = [ "-I${glib.dev}/include/gio-unix-2.0" "-I${libxml2.dev}/include/libxml2" ];
 
-  buildInputs = [ glib gobjectIntrospection pkgconfig ];
-  nativeBuildInputs = [ meson ninja wrapGAppsHook ];
+  configureFlags = [ "--with-libxml=${libxml2.dev}" ];
+
+  buildInputs = [ glib gobjectIntrospection pkgconfig libxml2 ];
+  nativeBuildInputs = [ meson ninja wrapGAppsHook cmake ];
 
   postPatch = ''
   '';
+
+  meta = {
+    homepage = "http://cinnamon.linuxmint.com";
+    description = "The cinnamon-menu library";
+
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.mkg20001 ];
+  };
 }
diff --git a/pkgs/desktops/cinnamon/cinnamon-session/default.nix b/pkgs/desktops/cinnamon/cinnamon-session/default.nix
index 39455d279b0b..d1f30e22992a 100644
--- a/pkgs/desktops/cinnamon/cinnamon-session/default.nix
+++ b/pkgs/desktops/cinnamon/cinnamon-session/default.nix
@@ -1,4 +1,4 @@
-{ cinnamon-desktop, cinnamon-settings-daemon, dbus-glib, docbook_xsl, docbook_xml_dtd_412, fetchFromGitHub, glib, gsettings_desktop_schemas, gtk3, libcanberra, libxslt, makeWrapper, meson, ninja, pkgconfig, python3, stdenv, systemd, wrapGAppsHook, xapps, xmlto, xorg }:
+{ cinnamon-desktop, cinnamon-settings-daemon, dbus-glib, docbook_xsl, docbook_xml_dtd_412, fetchFromGitHub, glib, gsettings_desktop_schemas, gtk3, libcanberra, libxslt, makeWrapper, meson, ninja, pkgconfig, python3, stdenv, systemd, wrapGAppsHook, xapps, xmlto, xorg, gnome2, cmake, libexecinfo }:
 
 stdenv.mkDerivation rec {
   pname = "cinnamon-session";
@@ -11,11 +11,15 @@ stdenv.mkDerivation rec {
     sha256 = "1jrwjnrcmp5m9vlp42ql79bxic5nrs37kkgcvgyhvvvskvdwpyfw";
   };
 
-  buildInputs = [ cinnamon-desktop cinnamon-settings-daemon dbus-glib docbook_xsl docbook_xml_dtd_412 glib gsettings_desktop_schemas gtk3 libcanberra libxslt makeWrapper pkgconfig python3 xapps xmlto xorg.xtrans ];
-  nativeBuildInputs = [ meson ninja wrapGAppsHook ];
+  /* Run-time dependency libelogind found: NO (tried pkgconfig and cmake)
+  Run-time dependency libsystemd-login found: NO (tried pkgconfig and cmake)
+  Run-time dependency libsystemd found: NO (tried pkgconfig and cmake) */
+
+  buildInputs = [ cinnamon-desktop cinnamon-settings-daemon dbus-glib docbook_xsl docbook_xml_dtd_412 glib gsettings_desktop_schemas gtk3 libcanberra libxslt makeWrapper pkgconfig python3 xapps xmlto xorg.xtrans xorg.libXtst gnome2.GConf systemd ];
+  nativeBuildInputs = [ meson ninja wrapGAppsHook cmake libexecinfo ];
 
   NIX_CFLAGS_COMPILE = "-I${glib.dev}/include/gio-unix-2.0";
-  configureFlags = "--enable-systemd";
+  configureFlags = [ "--enable-systemd" ];
 
   postPatch = ''
     chmod +x data/meson_install_schemas.py # patchShebangs requires executable file
diff --git a/pkgs/desktops/cinnamon/cinnamon/default.nix b/pkgs/desktops/cinnamon/cinnamon/default.nix
index 78e7f83a8282..fbd095d3bbbe 100644
--- a/pkgs/desktops/cinnamon/cinnamon/default.nix
+++ b/pkgs/desktops/cinnamon/cinnamon/default.nix
@@ -13,10 +13,10 @@ stdenv.mkDerivation rec {
 
   patches = [ ./disable-docs.patch ];
 
-  buildInputs = [ atk cacert cinnamon-desktop cinnamon-menus cjs dbus_glib gdk_pixbuf glib gobjectIntrospection gtk3 intltool json-glib libcroco libsoup libstartup_notification libXtst muffin networkmanager pkgconfig polkit ];
-  nativeBuildInputs = [ autoreconfHook wrapGAppsHook ];
+  buildInputs = [ atk cacert cinnamon-desktop cinnamon-menus cjs dbus_glib gdk_pixbuf glib gobjectIntrospection gtk3 json-glib libcroco libsoup libstartup_notification libXtst muffin networkmanager pkgconfig polkit ];
+  nativeBuildInputs = [ autoreconfHook wrapGAppsHook intltool ];
 
-  configureFlags = "--disable-static --with-ca-certificates=${cacert}/etc/ssl/certs/ca-bundle.crt";
+  configureFlags = [ "--disable-static" "--with-ca-certificates=${cacert}/etc/ssl/certs/ca-bundle.crt" ];
 
   # Run intltoolize to create po/Makefile.in.in
   preConfigure = ''
diff --git a/pkgs/desktops/cinnamon/xapps/default.nix b/pkgs/desktops/cinnamon/xapps/default.nix
index 5ca857583bf1..5c4c28509428 100644
--- a/pkgs/desktops/cinnamon/xapps/default.nix
+++ b/pkgs/desktops/cinnamon/xapps/default.nix
@@ -11,6 +11,8 @@ stdenv.mkDerivation rec {
     sha256 = "1lxjdr4g9j4y9ssjzgnim611vbq09w9bm3rkk4f28hm12da26jzq";
   };
 
+  NIX_CFLAGS_COMPILE = [ "-I${glib.dev}/include/gio-unix-2.0" ];
+
   patches = [
     ./py-override.patch
   ];
