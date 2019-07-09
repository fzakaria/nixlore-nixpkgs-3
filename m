From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] deluge: remove use of deprecated alias
Date: Tue, 09 Jul 2019 19:47:18 +0000
Message-ID: <64542.patch.9f85479566d2@nixpkgs.nixlore.dev>
In-Reply-To: <64542@nixpkgs.nixlore.dev>
References: <64542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64542/commits/9f85479566d2ed16470cc6f2249f1a0154fd05dc
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/p2p/deluge/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/p2p/deluge/default.nix b/pkgs/applications/networking/p2p/deluge/default.nix
index 3aa4f593a6c4..d330b89625bd 100644
--- a/pkgs/applications/networking/p2p/deluge/default.nix
+++ b/pkgs/applications/networking/p2p/deluge/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchurl, fetchpatch, intltool, libtorrentRasterbar, pythonPackages
-, gtk3, gobjectIntrospection, librsvg, wrapGAppsHook }:
+, gtk3, gobject-introspection, librsvg, wrapGAppsHook }:
 
 pythonPackages.buildPythonPackage rec {
   pname = "deluge";
@@ -15,7 +15,7 @@ pythonPackages.buildPythonPackage rec {
     libtorrentRasterbar.dev libtorrentRasterbar.python
     setproctitle pillow rencode six zope_interface
     dbus-python pygobject3 pycairo
-    gtk3 gobjectIntrospection librsvg
+    gtk3 gobject-introspection librsvg
   ];
 
   nativeBuildInputs = [ intltool wrapGAppsHook ];
