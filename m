From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] deluge: 1.3.15 -> 2.0.3
Date: Thu, 22 Aug 2019 16:08:51 +0000
Message-ID: <67264.patch.58a0d84f9130@nixpkgs.nixlore.dev>
In-Reply-To: <67264@nixpkgs.nixlore.dev>
References: <67264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67264/commits/58a0d84f91305231a4076b20b2adbfab4f631388
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/p2p/deluge/default.nix         | 56 +++++++++++--------
 pkgs/top-level/all-packages.nix               |  4 +-
 2 files changed, 33 insertions(+), 27 deletions(-)

diff --git a/pkgs/applications/networking/p2p/deluge/default.nix b/pkgs/applications/networking/p2p/deluge/default.nix
index f58f7e04e00b..f173ca33b8d8 100644
--- a/pkgs/applications/networking/p2p/deluge/default.nix
+++ b/pkgs/applications/networking/p2p/deluge/default.nix
@@ -1,39 +1,47 @@
-{ stdenv, fetchurl, fetchpatch, intltool, libtorrentRasterbar, pythonPackages }:
+{ stdenv, lib, fetchgit, intltool, python3Packages
+, libtorrentRasterbar
+, withGui ? true, gobject-introspection ? null, gtk3 ? null
+, libappindicator-gtk3 ? null, librsvg ? null, libnotify ? null, wrapGAppsHook ? null
+}:
 
-pythonPackages.buildPythonPackage rec {
-  name = "deluge-${version}";
-  version = "1.3.15";
+python3Packages.buildPythonApplication rec {
+  pname = "deluge";
+  version = "2.0.3";
 
-  src = fetchurl {
-    url = "http://download.deluge-torrent.org/source/${name}.tar.bz2";
-    sha256 = "1467b9hmgw59gf398mhbf40ggaka948yz3afh6022v753c9j7y6w";
+  src = fetchgit {
+    url = "https://git.deluge-torrent.org/deluge/";
+    sha256 = "0zav045bp3z3hrp6jni6wr9ryihgf1ngvgrn9vgbbwrhgdf3d3yg";
+    rev = "deluge-${version}";
   };
 
-  patches = [
-    # Fix preferences when built against libtorrent >=0.16
-    (fetchpatch {
-      url = "https://git.deluge-torrent.org/deluge/patch/?id=38d7b7cdfde3c50d6263602ffb03af92fcbfa52e";
-      sha256 = "0la3i0lkj6yv4725h4kbd07mhfwcb34w7prjl9gxg12q7px6c31d";
-    })
-  ];
+  postPatch = ''
+    echo ${version} > RELEASE-VERSION
+  '';
+
+  buildInputs = lib.optionals withGui [ gobject-introspection gtk3 libnotify librsvg ];
+
+  propagatedBuildInputs = with python3Packages; [
+    dbus-python geoip2 pillow rencode setproctitle six
+    twisted Mako chardet pyxdg pyopenssl service-identity
+    (libtorrentRasterbar.override { inherit (python3Packages) python; }).python
+  ] ++ lib.optionals withGui [ distro libappindicator-gtk3 pycairo pygobject3 ];
 
-  propagatedBuildInputs = with pythonPackages; [
-    pyGtkGlade twisted Mako chardet pyxdg pyopenssl service-identity
-    libtorrentRasterbar.dev libtorrentRasterbar.python
-  ];
+  nativeBuildInputs = [ intltool ]
+    ++ lib.optional withGui wrapGAppsHook
+    ++ [ python3Packages.slimit ];
 
-  nativeBuildInputs = [ intltool ];
+  # there are tests but we don't have the prereqs in nixpkgs
+  doCheck = false;
 
   postInstall = ''
-     mkdir -p $out/share/applications
-     cp -R deluge/data/pixmaps $out/share/
-     cp -R deluge/data/icons $out/share/
-     cp deluge/data/share/applications/deluge.desktop $out/share/applications
+     install -Dm644 -t $out/share/applications deluge/ui/data/share/applications/deluge.desktop
+     install -Dm444 -t $out/lib/systemd/user   packaging/systemd/*.service
+     cp -R deluge/ui/data/{icons,pixmaps} $out/share/
   '';
 
   meta = with stdenv.lib; {
-    homepage = https://deluge-torrent.org;
     description = "Torrent client";
+    homepage = "https://deluge-torrent.org";
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ domenkozar ebzzry ];
     platforms = platforms.all;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b3ea05b72d68..16ea00f6e184 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2560,9 +2560,7 @@ in
 
   ddrutility = callPackage ../tools/system/ddrutility { };
 
-  deluge = callPackage ../applications/networking/p2p/deluge {
-    pythonPackages = python2Packages;
-  };
+  deluge = callPackage ../applications/networking/p2p/deluge { };
 
   desktop-file-utils = callPackage ../tools/misc/desktop-file-utils { };
 
