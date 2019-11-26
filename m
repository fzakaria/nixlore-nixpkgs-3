From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/73] feat: add nemo
Date: Tue, 26 Nov 2019 03:10:52 +0000
Message-ID: <74242.patch.44b34cd3d558@nixpkgs.nixlore.dev>
In-Reply-To: <74242@nixpkgs.nixlore.dev>
References: <74242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74242/commits/44b34cd3d55849d72c54c4e67bf017183971b294
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../x11/desktop-managers/cinnamon.nix         |  6 ++++
 pkgs/desktops/cinnamon/default.nix            |  1 +
 .../cinnamon/nemo/0001-patch-datadir.patch    | 34 +++++++++++++++++++
 pkgs/desktops/cinnamon/nemo/default.nix       | 32 +++++++++++++++++
 4 files changed, 73 insertions(+)
 create mode 100644 pkgs/desktops/cinnamon/nemo/0001-patch-datadir.patch
 create mode 100644 pkgs/desktops/cinnamon/nemo/default.nix

diff --git a/nixos/modules/services/x11/desktop-managers/cinnamon.nix b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
index 4d5d8c13ace9..f17c29ef3240 100644
--- a/nixos/modules/services/x11/desktop-managers/cinnamon.nix
+++ b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
@@ -27,6 +27,12 @@ in
 
       # session requirements
       cinnamon-screensaver
+      # nemo-autostart: provided by nemo
+      # nm-applet: TODO
+      # cinnamon-killer-daemon: provided by cinnamon-common
+
+      # packages
+      nemo
     ];
 
     environment.pathsToLink = [
diff --git a/pkgs/desktops/cinnamon/default.nix b/pkgs/desktops/cinnamon/default.nix
index 1406ad166f55..ad5297ff0463 100644
--- a/pkgs/desktops/cinnamon/default.nix
+++ b/pkgs/desktops/cinnamon/default.nix
@@ -15,6 +15,7 @@ let
     cinnamon-screensaver = callPackage ./cinnamon-screensaver { };
     cjs = callPackage ./cjs { };
     muffin = callPackage ./muffin { };
+    nemo = callPackage ./nemo { };
     xapps = callPackage ./xapps { };
 
     # basePackages = [
diff --git a/pkgs/desktops/cinnamon/nemo/0001-patch-datadir.patch b/pkgs/desktops/cinnamon/nemo/0001-patch-datadir.patch
new file mode 100644
index 000000000000..1ff313c9993a
--- /dev/null
+++ b/pkgs/desktops/cinnamon/nemo/0001-patch-datadir.patch
@@ -0,0 +1,34 @@
+From f0fe6625fb607f9ecaa86cb2c6ba233b13bb2f25 Mon Sep 17 00:00:00 2001
+From: =?UTF-8?q?Maciej=20Kr=C3=BCger?= <mkg20001@gmail.com>
+Date: Thu, 28 Nov 2019 22:02:09 +0100
+Subject: [PATCH] patch: datadir
+
+---
+ libnemo-extension/meson.build | 4 ++--
+ 1 file changed, 2 insertions(+), 2 deletions(-)
+
+diff --git a/libnemo-extension/meson.build b/libnemo-extension/meson.build
+index a177ed6..a3708c9 100644
+--- a/libnemo-extension/meson.build
++++ b/libnemo-extension/meson.build
+@@ -64,7 +64,7 @@ gnome.generate_gir(nemo_extension_lib,
+   namespace: 'Nemo',
+   includes: [ 'Gtk-3.0', 'Gio-2.0', 'GLib-2.0', ],
+   include_directories: [ rootInclude, ],
+-  install_dir_typelib: join_paths(go_intr.get_pkgconfig_variable('libdir'), 'girepository-1.0'),
++  install_dir_typelib: join_paths(get_option('libdir'), 'girepository-1.0'),
+   install: true,
+ )
+ 
+@@ -76,7 +76,7 @@ if meson.version().version_compare('>=0.41.0')
+     requires: [ 'gio-2.0', 'glib-2.0', 'gtk+-3.0' ],
+     libraries: nemo_extension_lib,
+     subdirs: 'nemo',
+-    variables: 'extensiondir=${libdir}/@0@/@1@'.format('nemo', 'extensions-3.0'),
++    variables: 'extensiondir=/run/current-system/sw/lib/@0@/@1@'.format('nemo', 'extensions-3.0'),
+   )
+ else
+   pc_conf = configuration_data()
+-- 
+2.20.1
+
diff --git a/pkgs/desktops/cinnamon/nemo/default.nix b/pkgs/desktops/cinnamon/nemo/default.nix
new file mode 100644
index 000000000000..a0abccaa72ee
--- /dev/null
+++ b/pkgs/desktops/cinnamon/nemo/default.nix
@@ -0,0 +1,32 @@
+{ fetchFromGitHub, glib, gobject-introspection, meson, ninja, pkgconfig, stdenv, wrapGAppsHook, libxml2, cmake, gtk3, libnotify, cinnamon-desktop, xapps, libexif, exempi, intltool }:
+
+stdenv.mkDerivation rec {
+  pname = "nemo";
+  version = "4.4.1";
+
+  src = fetchFromGitHub {
+    owner = "linuxmint";
+    repo = pname;
+    rev = version;
+    sha256 = "0sskq0rssxvna937md446x1489hkhxys1zq03hvl8asjqa259w2q";
+  };
+
+  patches = [ ./0001-patch-datadir.patch ];
+
+  preInstallPhases = "exportDestdir";
+
+  exportDestdir = "export DESTDIR=$out";
+
+  NIX_CFLAGS_COMPILE = [ "-I${glib.dev}/include/gio-unix-2.0" ];
+
+  buildInputs = [ glib pkgconfig gtk3 libnotify cinnamon-desktop libxml2 xapps libexif exempi ];
+  nativeBuildInputs = [ meson gobject-introspection ninja wrapGAppsHook cmake intltool ];
+
+  meta = with stdenv.lib; {
+    homepage = "https://github.com/linuxmint/nemo";
+    description = "File browser for Cinnamon";
+
+    platforms = platforms.linux;
+    maintainers = [ maintainers.mkg20001 ];
+  };
+}
