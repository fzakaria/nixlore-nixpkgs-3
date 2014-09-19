From: "(cdep)illabout" <cdep.illabout@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Adding roxterm package.
Date: Fri, 19 Sep 2014 14:16:53 +0000
Message-ID: <4167.patch.62e4bf2716e3@nixpkgs.nixlore.dev>
In-Reply-To: <4167@nixpkgs.nixlore.dev>
References: <4167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4167/commits/62e4bf2716e3f927ca24232b82a28e4a68495c51
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/roxterm/builder.sh  | 23 ++++++++++++
 pkgs/applications/misc/roxterm/default.nix | 42 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  5 +++
 3 files changed, 70 insertions(+)
 create mode 100644 pkgs/applications/misc/roxterm/builder.sh
 create mode 100644 pkgs/applications/misc/roxterm/default.nix

diff --git a/pkgs/applications/misc/roxterm/builder.sh b/pkgs/applications/misc/roxterm/builder.sh
new file mode 100644
index 000000000000..d752ba69f52f
--- /dev/null
+++ b/pkgs/applications/misc/roxterm/builder.sh
@@ -0,0 +1,23 @@
+
+# Fix up python path so the lockfile library is on it.
+# TODO: This probably shouldn't hardcode python2.7.
+for path in $pythonPath; do
+	echo $path
+	PYTHONPATH="${PYTHONPATH}${path}/lib/python2.7/site-packages:"
+done
+export PYTHONPATH
+
+# Fix up the LD_LIBRARY_PATH so that expat is on it
+export LD_LIBRARY_PATH="$LD_LIBRARY_PATH:$ldLibraryPath"
+
+source $stdenv/setup
+
+unpackPhase
+cd "$name"
+
+python mscript.py configure --prefix="$out"
+python mscript.py build
+python mscript.py install
+
+wrapProgram "$out/bin/roxterm" \
+	--prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH"
diff --git a/pkgs/applications/misc/roxterm/default.nix b/pkgs/applications/misc/roxterm/default.nix
new file mode 100644
index 000000000000..51ce333fc247
--- /dev/null
+++ b/pkgs/applications/misc/roxterm/default.nix
@@ -0,0 +1,42 @@
+{ stdenv, fetchurl, docbook_xsl, dbus_libs, dbus_glib, expat, gettext, gsettings_desktop_schemas, gdk_pixbuf, gtk2, gtk3, hicolor_icon_theme, imagemagick, itstool, librsvg, libtool, libxslt, lockfile, makeWrapper, pkgconfig, pythonFull, pythonPackages, vte }:
+
+# TODO: Still getting following warning:
+# Gtk-WARNING **: Error loading icon from file '/nix/store/36haql12nc3c91jqf0w8nz29zrwxd2gl-roxterm-2.9.4/share/icons/hicolor/scalable/apps/roxterm.svg':
+# Couldn't recognize the image file format for file '/nix/store/36haql12nc3c91jqf0w8nz29zrwxd2gl-roxterm-2.9.4/share/icons/hicolor/scalable/apps/roxterm.svg'
+
+stdenv.mkDerivation rec {
+
+  versionMajor = "2.9";
+  versionMinor = "4";
+
+  name = "roxterm-${versionMajor}.${versionMinor}";
+
+  src = fetchurl {
+    url = "http://downloads.sourceforge.net/roxterm/${name}.tar.bz2";
+    sha256 = "0djfiwfmnqqp6930kswzr2rss0mh40vglcdybwpxrijcw4n8j21x";
+  };
+
+  buildInputs = [ docbook_xsl expat imagemagick itstool librsvg libtool libxslt makeWrapper pkgconfig pythonFull pythonPackages.lockfile ];
+
+  propagatedBuildInputs = [ dbus_libs dbus_glib gdk_pixbuf gettext gsettings_desktop_schemas gtk2 gtk3 hicolor_icon_theme vte ];
+
+  NIX_CFLAGS_COMPILE = [ "-I${dbus_glib}/include/dbus-1.0"
+                         "-I${dbus_libs}/include/dbus-1.0"
+                         "-I${dbus_libs}/lib/dbus-1.0/include" ];
+
+  ldLibraryPath = "${expat}/lib"; # ugly hack for xgettext to work during build
+
+  pythonPath = [ pythonPackages.curses pythonPackages.lockfile ];
+
+  builder = ./builder.sh;
+
+  meta = with stdenv.lib; {
+    homepage = http://roxterm.sourceforge.net/;
+	license = licenses.gpl3;
+	description = "Tabbed, VTE-based terminal emulator";
+	longDescription = ''
+	  Tabbed, VTE-based terminal emulator.  Similar to gnome-terminal without the dependencies on Gnome.
+	'';
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0f6a8ff4eadb..06ab4375beaf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10482,6 +10482,11 @@ let
 
   finalterm = callPackage ../applications/misc/finalterm { };
 
+  roxterm = callPackage ../applications/misc/roxterm {
+    inherit (pythonPackages) lockfile;
+	inherit (gnome3) vte gsettings_desktop_schemas;
+  };
+
   xtrace = callPackage ../tools/X11/xtrace { };
 
   xlaunch = callPackage ../tools/X11/xlaunch { };
