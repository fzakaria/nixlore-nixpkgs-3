From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] deluge: remove use of deprecated alias
Date: Sun, 19 Apr 2020 07:03:15 +0000
Message-ID: <85536.patch.fee776aae47b@nixpkgs.nixlore.dev>
In-Reply-To: <85536@nixpkgs.nixlore.dev>
References: <85536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85536/commits/fee776aae47b4a99748ed984334555bfb379832c
X-GitHub-Login: asheshambasta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/p2p/deluge/2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/p2p/deluge/2/default.nix b/pkgs/applications/networking/p2p/deluge/2/default.nix
index 4603f0bd715a..755ef4cc33b5 100644
--- a/pkgs/applications/networking/p2p/deluge/2/default.nix
+++ b/pkgs/applications/networking/p2p/deluge/2/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchurl, intltool, libtorrentRasterbar, pythonPackages
-, gtk3, gobjectIntrospection, librsvg, wrapGAppsHook }:
+, gtk3, gobject-introspection, librsvg, wrapGAppsHook }:
 
 pythonPackages.buildPythonPackage rec {
   pname = "deluge";
@@ -15,7 +15,7 @@ pythonPackages.buildPythonPackage rec {
     libtorrentRasterbar.dev libtorrentRasterbar.python setuptools
     setproctitle pillow rencode six zope_interface
     dbus-python pygobject3 pycairo
-    gtk3 gobjectIntrospection librsvg
+    gtk3 gobject-introspection librsvg
   ];
 
   nativeBuildInputs = [ intltool wrapGAppsHook ];
