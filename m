From: "Klaas van Schelven" <klaas@vanschelven.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xfce.terminal: 0.6.3 -> 0.8.5.1
Date: Wed, 21 Jun 2017 11:11:33 +0000
Message-ID: <26742.patch.5e566d3c8a07@nixpkgs.nixlore.dev>
In-Reply-To: <26742@nixpkgs.nixlore.dev>
References: <26742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26742/commits/5e566d3c8a078f6cd6304e7cf0b409a8260ee71c
X-GitHub-Login: vanschelven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Motivated by 0.6.3 being several years old.
---
 pkgs/desktops/gnome-3/3.22/core/vte/2.91.nix | 42 ++++++++++++++++++++
 pkgs/desktops/gnome-3/3.22/default.nix       |  2 +
 pkgs/desktops/xfce/applications/terminal.nix | 12 +++---
 3 files changed, 50 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/desktops/gnome-3/3.22/core/vte/2.91.nix

diff --git a/pkgs/desktops/gnome-3/3.22/core/vte/2.91.nix b/pkgs/desktops/gnome-3/3.22/core/vte/2.91.nix
new file mode 100644
index 000000000000..d97b89e54415
--- /dev/null
+++ b/pkgs/desktops/gnome-3/3.22/core/vte/2.91.nix
@@ -0,0 +1,42 @@
+{ stdenv, fetchurl, intltool, pkgconfig, gnome3, ncurses, gobjectIntrospection, gnutls, pcre2, vala, gperf, libxml2}:
+
+stdenv.mkDerivation rec {
+  versionMajor = "0.48";
+  versionMinor = "3";
+  moduleName   = "vte";
+
+  name = "${moduleName}-${versionMajor}.${versionMinor}";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/${moduleName}/${versionMajor}/${name}.tar.xz";
+    sha256 = "1hsqc7238862mqnva5qqdfxnhpwq3ak6zx6kbjj95cs04wcgpad3";
+  };
+
+  buildInputs = [ gobjectIntrospection intltool pkgconfig gnome3.glib gnome3.gtk3 ncurses vala gperf libxml2];
+
+  propagatedBuildInputs = [ pcre2 gnutls ];
+
+  configureFlags = [ "--enable-introspection" ];
+
+  enableParallelBuilding = true;
+
+  postInstall = ''
+    substituteInPlace $out/lib/libvte-2.91.la --replace "-lncurses" "-L${ncurses.out}/lib -lncurses"
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = http://www.gnome.org/;
+    description = "A library implementing a terminal emulator widget for GTK+";
+    longDescription = ''
+      VTE is a library (libvte) implementing a terminal emulator widget for
+      GTK+, and a minimal sample application (vte) using that.  Vte is
+      mainly used in gnome-terminal, but can also be used to embed a
+      console/terminal in games, editors, IDEs, etc. VTE supports Unicode and
+      character set conversion, as well as emulating any terminal known to
+      the system's terminfo database.
+    '';
+    license = licenses.lgpl2;
+    maintainers = with maintainers; [ astsmtl antono lethalman ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/desktops/gnome-3/3.22/default.nix b/pkgs/desktops/gnome-3/3.22/default.nix
index b1293cb47ba9..f9e0c317822e 100644
--- a/pkgs/desktops/gnome-3/3.22/default.nix
+++ b/pkgs/desktops/gnome-3/3.22/default.nix
@@ -238,6 +238,8 @@ let
 
   vte_290 = callPackage ./core/vte/2.90.nix { };
 
+  vte_291 = callPackage ./core/vte/2.91.nix { };
+
   vte-ng = callPackage ./core/vte/ng.nix { };
 
   vino = callPackage ./core/vino { };
diff --git a/pkgs/desktops/xfce/applications/terminal.nix b/pkgs/desktops/xfce/applications/terminal.nix
index 1a6b585a22a0..6014e264f460 100644
--- a/pkgs/desktops/xfce/applications/terminal.nix
+++ b/pkgs/desktops/xfce/applications/terminal.nix
@@ -1,19 +1,19 @@
-{ stdenv, fetchurl, pkgconfig, intltool, ncurses, gtk, vte, dbus_glib
-, exo, libxfce4util, libxfce4ui
+{ stdenv, fetchurl, pkgconfig, intltool, ncurses, gnome3, gtk3, dbus_glib
+, exo, libxfce4util, libxfce4ui_gtk3
 }:
 
 stdenv.mkDerivation rec {
   p_name  = "xfce4-terminal";
-  ver_maj = "0.6";
-  ver_min = "3";
+  ver_maj = "0.8";
+  ver_min = "5.1";
 
   src = fetchurl {
     url = "mirror://xfce/src/apps/${p_name}/${ver_maj}/${name}.tar.bz2";
-    sha256 = "023y0lkfijifh05yz8grimxadqpi98mrivr00sl18nirq8b4fbwi";
+    sha256 = "0r70kdi4cx3q5cf6kqiy6k4ik3wkrma2qq44g6ankxmbg27mcd4a";
   };
   name = "${p_name}-${ver_maj}.${ver_min}";
 
-  buildInputs = [ pkgconfig intltool exo gtk vte libxfce4util ncurses dbus_glib libxfce4ui ];
+  buildInputs = [ pkgconfig intltool exo gtk3 gnome3.vte_291 libxfce4util ncurses dbus_glib libxfce4ui_gtk3 ];
 
   meta = {
     homepage = http://www.xfce.org/projects/terminal;
