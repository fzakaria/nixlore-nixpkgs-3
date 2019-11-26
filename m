From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/73] feat: more package fixes
Date: Tue, 26 Nov 2019 03:10:29 +0000
Message-ID: <74242.patch.a9d09476d504@nixpkgs.nixlore.dev>
In-Reply-To: <74242@nixpkgs.nixlore.dev>
References: <74242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74242/commits/a9d09476d5043b088a790180b1da071839430e67
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cinnamon-old/cinnamon-settings-daemon.nix | 53 -------------------
 .../cinnamon-old/cinnamon-translations.nix    | 28 ----------
 .../cinnamon/cinnamon-session/default.nix     |  4 +-
 .../cinnamon-settings-daemon/default.nix      |  2 -
 .../cinnamon-translations/default.nix         | 28 ++++++++++
 pkgs/desktops/cinnamon/default.nix            |  3 +-
 pkgs/desktops/cinnamon/xapps/default.nix      |  2 +-
 7 files changed, 33 insertions(+), 87 deletions(-)
 delete mode 100644 pkgs/desktops/cinnamon-old/cinnamon-settings-daemon.nix
 delete mode 100644 pkgs/desktops/cinnamon-old/cinnamon-translations.nix
 create mode 100644 pkgs/desktops/cinnamon/cinnamon-translations/default.nix

diff --git a/pkgs/desktops/cinnamon-old/cinnamon-settings-daemon.nix b/pkgs/desktops/cinnamon-old/cinnamon-settings-daemon.nix
deleted file mode 100644
index 550a7acaf62e..000000000000
--- a/pkgs/desktops/cinnamon-old/cinnamon-settings-daemon.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-
-{ stdenv, fetchurl, pkgconfig, autoreconfHook, glib, gettext, gnome_common, cinnamon-desktop, intltool, gtk3,
-libnotify, lcms2, libxklavier, libgnomekbd, libcanberra, libpulseaudio, upower, libcanberra_gtk3, colord,
-systemd, libxslt, docbook_xsl, makeWrapper, gsettings_desktop_schemas}:
-
-let
-  version = "2.0.10";
-in
-stdenv.mkDerivation {
-  name = "cinnamon-settings-daemon-${version}";
-
-  src = fetchurl {
-    url = "http://github.com/linuxmint/cinnamon-settings-daemon/archive/${version}.tar.gz";
-    sha256 = "10r75xsngb7ipv9fy07dyfb256bqybzcxbwny60sgjhrksk3v9mg";
-  };
-
-  NIX_CFLAGS_COMPILE = "-I${glib}/include/gio-unix-2.0";
-
-  configureFlags = "--enable-systemd" ;
-
-  patches = [ ./systemd-support.patch ./automount-plugin.patch ./dpms.patch];
-
-  buildInputs = [
-    pkgconfig autoreconfHook
-    glib gettext gnome_common
-    intltool gtk3 libnotify lcms2
-    libgnomekbd libxklavier colord
-    libcanberra libpulseaudio upower
-    libcanberra_gtk3 cinnamon-desktop
-    systemd libxslt docbook_xsl makeWrapper
-    gsettings_desktop_schemas
-   ];
-
-  preBuild = "patchShebangs ./scripts";
-
-  #ToDo: missing org.cinnamon.gschema.xml, probably not packaged yet
-  postFixup  = ''
-    for f in "$out/libexec/"*; do
-      wrapProgram "$f" --prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH"
-    done
-  '';
-
-
-  meta = {
-    homepage = "http://cinnamon.linuxmint.com";
-    description = "The cinnamon session files" ;
-
-    platforms = stdenv.lib.platforms.linux;
-    maintainers = [ stdenv.lib.maintainers.roelof ];
-
-    broken = true;
-  };
-}
diff --git a/pkgs/desktops/cinnamon-old/cinnamon-translations.nix b/pkgs/desktops/cinnamon-old/cinnamon-translations.nix
deleted file mode 100644
index 91a7acdef82b..000000000000
--- a/pkgs/desktops/cinnamon-old/cinnamon-translations.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{ stdenv, fetchurl }:
-let
-  version = "2.0.3";
-in
-stdenv.mkDerivation {
-  name = "cinnamon-translations-${version}";
-
-  src = fetchurl {
-    url = "http://github.com/linuxmint/cinnamon-translations/archive/${version}.tar.gz";
-    sha256 = "07w3v118xrfp8r4dkbdiyd1vr9ah7f3bm2zw9wag9s8l8x0zfxgc";
-  };
-
-  installPhase =
-    ''
-      mkdir -pv $out/share/cinnamon/locale
-      cp -av "mo-export/"* $out/share/cinnamon/locale/
-    '';
-
-  meta = {
-    homepage = "http://cinnamon.linuxmint.com";
-    description = "Translations files for the Cinnamon desktop" ;
-
-    platforms = stdenv.lib.platforms.linux;
-    maintainers = [ stdenv.lib.maintainers.roelof ];
-
-    broken = true;
-  };
-}
diff --git a/pkgs/desktops/cinnamon/cinnamon-session/default.nix b/pkgs/desktops/cinnamon/cinnamon-session/default.nix
index 4fa29c8ec5b0..3723d481f010 100644
--- a/pkgs/desktops/cinnamon/cinnamon-session/default.nix
+++ b/pkgs/desktops/cinnamon/cinnamon-session/default.nix
@@ -1,4 +1,4 @@
-{ cinnamon-desktop, cinnamon-settings-daemon, dbus-glib, docbook_xsl, docbook_xml_dtd_412, fetchFromGitHub, gconf, glib, gsettings_desktop_schemas, gtk3, libcanberra, libxslt, makeWrapper, meson, ninja, pkgconfig, python3, stdenv, systemd, wrapGAppsHook, xapps, xmlto, xorg }:
+{ cinnamon-desktop, cinnamon-settings-daemon, dbus-glib, docbook_xsl, docbook_xml_dtd_412, fetchFromGitHub, glib, gsettings_desktop_schemas, gtk3, libcanberra, libxslt, makeWrapper, meson, ninja, pkgconfig, python3, stdenv, systemd, wrapGAppsHook, xapps, xmlto, xorg }:
 
 stdenv.mkDerivation rec {
   pname = "cinnamon-session";
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
     sha256 = "1jrwjnrcmp5m9vlp42ql79bxic5nrs37kkgcvgyhvvvskvdwpyfw";
   };
 
-  buildInputs = [ cinnamon-desktop cinnamon-settings-daemon dbus-glib docbook_xsl docbook_xml_dtd_412 gconf glib gsettings_desktop_schemas gtk3 libcanberra libxslt makeWrapper pkgconfig python3 xapps xmlto xorg.xtrans ];
+  buildInputs = [ cinnamon-desktop cinnamon-settings-daemon dbus-glib docbook_xsl docbook_xml_dtd_412 glib gsettings_desktop_schemas gtk3 libcanberra libxslt makeWrapper pkgconfig python3 xapps xmlto xorg.xtrans ];
   nativeBuildInputs = [ meson ninja wrapGAppsHook ];
 
   NIX_CFLAGS_COMPILE = "-I${glib.dev}/include/gio-unix-2.0";
diff --git a/pkgs/desktops/cinnamon/cinnamon-settings-daemon/default.nix b/pkgs/desktops/cinnamon/cinnamon-settings-daemon/default.nix
index e80282d93e69..d2c3d226445a 100644
--- a/pkgs/desktops/cinnamon/cinnamon-settings-daemon/default.nix
+++ b/pkgs/desktops/cinnamon/cinnamon-settings-daemon/default.nix
@@ -28,7 +28,5 @@ stdenv.mkDerivation rec {
 
     platforms = stdenv.lib.platforms.linux;
     maintainers = [ stdenv.lib.maintainers.mkg20001 ];
-
-    broken = true;
   };
 }
diff --git a/pkgs/desktops/cinnamon/cinnamon-translations/default.nix b/pkgs/desktops/cinnamon/cinnamon-translations/default.nix
new file mode 100644
index 000000000000..7350aca9fdd4
--- /dev/null
+++ b/pkgs/desktops/cinnamon/cinnamon-translations/default.nix
@@ -0,0 +1,28 @@
+{ stdenv, fetchFromGitHub, gettext }:
+stdenv.mkDerivation rec {
+  name = "cinnamon-translations";
+  version = "4.4.0";
+
+  src = fetchFromGitHub {
+    owner = "linuxmint";
+    repo = "${name}";
+    rev = "${version}";
+    sha256 = "0hh6shfj7vc1mw814l38cakfmh135ba8j604h1rmx4zwspwgvgzh";
+  };
+
+  nativeBuildInputs = [ gettext ];
+
+  installPhase =
+    ''
+      mkdir -pv $out/share/cinnamon/locale
+      cp -av "mo-export/"* $out/share/cinnamon/locale/
+    '';
+
+  meta = {
+    homepage = "http://cinnamon.linuxmint.com";
+    description = "Translations files for the Cinnamon desktop" ;
+
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.mkg20001 ];
+  };
+}
diff --git a/pkgs/desktops/cinnamon/default.nix b/pkgs/desktops/cinnamon/default.nix
index b67ffb6b2f7e..c11cfc7367d3 100644
--- a/pkgs/desktops/cinnamon/default.nix
+++ b/pkgs/desktops/cinnamon/default.nix
@@ -7,8 +7,9 @@ let
 
     cinnamon = callPackage ./cinnamon { };
     cinnamon-desktop = callPackage ./cinnamon-desktop { };
+    cinnamon-translations = callPackage ./cinnamon-translations { };
     cinnamon-menus = callPackage ./cinnamon-menus { };
-    cinnamon-session = callPackage ./cinnamon-session { gconf = self.gnome2.GConf; };
+    cinnamon-session = callPackage ./cinnamon-session { };
     cinnamon-settings-daemon = callPackage ./cinnamon-settings-daemon { };
     cjs = callPackage ./cjs { };
     muffin = callPackage ./muffin { };
diff --git a/pkgs/desktops/cinnamon/xapps/default.nix b/pkgs/desktops/cinnamon/xapps/default.nix
index 72630789eaab..2ef094723bea 100644
--- a/pkgs/desktops/cinnamon/xapps/default.nix
+++ b/pkgs/desktops/cinnamon/xapps/default.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
     ./py-override.patch
   ];
 
-  buildInputs = [ glib gobjectIntrospection gtk3 libgnomekbd libxklavier pkgconfig python3Packages.pygobject3 vala wayland ];
+  buildInputs = [ glib gobjectIntrospection gtk3 libgnomekbd libxklavier pkgconfig python3Packages.pygobject3 vala ];
   nativeBuildInputs = [ meson ninja python3 wrapGAppsHook ];
 
    mesonFlags = [
