From: "codyopel" <codyopel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qbittorrent: add gui & webui optionals
Date: Sun, 15 Feb 2015 22:45:58 +0000
Message-ID: <6359.patch.e9c0bdb93ede@nixpkgs.nixlore.dev>
In-Reply-To: <6359@nixpkgs.nixlore.dev>
References: <6359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6359/commits/e9c0bdb93edeaf8acd1a80464c63bf81d3296f83
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/p2p/qbittorrent/default.nix    | 35 ++++++++++++-------
 1 file changed, 23 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/networking/p2p/qbittorrent/default.nix b/pkgs/applications/networking/p2p/qbittorrent/default.nix
index 51c43771bcf7..f0e5a1c13e14 100644
--- a/pkgs/applications/networking/p2p/qbittorrent/default.nix
+++ b/pkgs/applications/networking/p2p/qbittorrent/default.nix
@@ -1,31 +1,42 @@
-{ stdenv, fetchurl, qt4, which, dbus_libs, boost, libtorrentRasterbar
-, pkgconfig }:
+{ stdenv, fetchurl, pkgconfig, which
+, boost, libtorrentRasterbar, qt4
+, debugSupport ? false # Debugging
+, guiSupport ? true, dbus_libs ? null # GUI (disable to run headless)
+, webuiSupport ? true # WebUI
+}:
 
+assert guiSupport -> (dbus_libs != null);
+
+with stdenv.lib;
 stdenv.mkDerivation rec {
-  name = "qbittorrent-3.1.11";
+  name = "qbittorrent-${version}";
+  version = "3.1.11";
 
   src = fetchurl {
     url = "mirror://sourceforge/qbittorrent/${name}.tar.xz";
     sha256 = "0qvz8ifk01b9sw9x5yh3b5kmssx5yi026zvgvabdvfaqkvcmw43i";
   };
 
-  buildInputs = [
-    qt4 which dbus_libs boost libtorrentRasterbar pkgconfig
-  ];
+  nativeBuildInputs = [ pkgconfig which ];
+
+  buildInputs = [ boost libtorrentRasterbar qt4 ]
+    ++ optional guiSupport dbus_libs;
 
   configureFlags = [
     "--with-libboost-lib=${boost.lib}/lib"
     "--with-libboost-inc=${boost.dev}/include"
-  ];
+    (if guiSupport then "" else "--disable-gui")
+    (if webuiSupport then "" else "--disable-webui")
+  ] ++ optional debugSupport "--enable-debug";
 
   # https://github.com/qbittorrent/qBittorrent/issues/1992 
-  #enableParallelBuilding = true;
+  enableParallelBuilding = false;
 
-  meta = with stdenv.lib; {
+  meta = {
     description = "Free Software alternative to µtorrent";
-    homepage = http://www.qbittorrent.org/;
-    license = licenses.gpl2;
+    homepage    = http://www.qbittorrent.org/;
+    license     = licenses.gpl2;
     maintainers = with maintainers; [ viric ];
-    platforms = platforms.linux;
+    platforms   = platforms.linux;
   };
 }
