From: "Sarunas Valaskevicius" <rakatan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deluge: init at 2.0.3
Date: Sun, 26 Jan 2020 09:52:29 +0000
Message-ID: <78523.patch.bb72571029ab@nixpkgs.nixlore.dev>
In-Reply-To: <78523@nixpkgs.nixlore.dev>
References: <78523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78523/commits/bb72571029abd61a0bd2f4062db3544214f71a67
X-GitHub-Login: svalaskevicius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/p2p/deluge/2.nix | 46 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 ++
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/applications/networking/p2p/deluge/2.nix

diff --git a/pkgs/applications/networking/p2p/deluge/2.nix b/pkgs/applications/networking/p2p/deluge/2.nix
new file mode 100644
index 000000000000..a9a0dbbc3daf
--- /dev/null
+++ b/pkgs/applications/networking/p2p/deluge/2.nix
@@ -0,0 +1,46 @@
+{ stdenv, fetchurl, fetchpatch, intltool, python, pythonPackages, libtorrentRasterbar
+, gtk3, pango, gettext, wrapGAppsHook, gdk-pixbuf, gobject-introspection, atk, cairo,
+ hicolor-icon-theme, gnome3
+}:
+
+pythonPackages.buildPythonPackage rec {
+  pname = "deluge";
+  version = "2.0.3";
+
+  src = fetchurl {
+    url = "https://ftp.osuosl.org/pub/deluge/source/2.0/deluge-${version}.tar.xz";
+    sha256 = "14d8kn2pvr1qv8mwqrxmj85jycr73vwfqz12hzag0ararbkfhyky";
+  };
+
+  patches = [
+  ];
+
+  doCheck = false;
+
+  propagatedBuildInputs = with pythonPackages; [
+    gtk3 pango pygobject3 twisted Mako chardet pyxdg pyopenssl service-identity
+    libtorrentRasterbar.dev libtorrentRasterbar.python setuptools
+    pillow rencode setproctitle 
+  ];
+
+  buildInputs = [ gtk3 hicolor-icon-theme gnome3.adwaita-icon-theme ];
+
+  nativeBuildInputs = [ 
+    intltool 
+    gettext wrapGAppsHook pango gdk-pixbuf atk cairo
+    libtorrentRasterbar.dev
+
+    # Temporary fix
+    # See https://github.com/NixOS/nixpkgs/issues/61578
+    # and https://github.com/NixOS/nixpkgs/issues/56943
+    gobject-introspection
+  ];
+
+  meta = with stdenv.lib; {
+    homepage = https://deluge-torrent.org;
+    description = "Torrent client";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ domenkozar ebzzry ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 031ef3c1fdbe..9a85df986534 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2757,6 +2757,10 @@ in
   deluge = callPackage ../applications/networking/p2p/deluge {
     pythonPackages = python2Packages;
   };
+  deluge2 = callPackage ../applications/networking/p2p/deluge/2.nix {
+    pythonPackages = python3Packages;
+    libtorrentRasterbar = callPackage ../development/libraries/libtorrent-rasterbar { python = python3; };
+  };
 
   desktop-file-utils = callPackage ../tools/misc/desktop-file-utils { };
 
