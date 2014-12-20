From: "Gavin Rogers" <gavin.m.rogers@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] Updated to version 6.4.3 but gmpy !work
Date: Sat, 20 Dec 2014 21:44:50 +0000
Message-ID: <5418.patch.62f02cff7213@nixpkgs.nixlore.dev>
In-Reply-To: <5418@nixpkgs.nixlore.dev>
References: <5418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5418/commits/62f02cff7213a3027b20f406206801016255a6be
X-GitHub-Login: gavinrogers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Comparing to the last time I had it working, it would seem like the
pythonPath = with pythonPackages; [ gmpy ] is not the same as
pythonPath = [ pythonPackages.gmpy ] but I don't know why.
---
 .../networking/p2p/tribler/default.nix          | 17 +++++++----------
 pkgs/top-level/all-packages.nix                 |  4 +++-
 pkgs/top-level/python-packages.nix              |  4 +++-
 3 files changed, 13 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/networking/p2p/tribler/default.nix b/pkgs/applications/networking/p2p/tribler/default.nix
index fd157160cd6f..1399cd9bd835 100644
--- a/pkgs/applications/networking/p2p/tribler/default.nix
+++ b/pkgs/applications/networking/p2p/tribler/default.nix
@@ -1,15 +1,15 @@
-{ stdenv, fetchgit, libtorrentRasterbar, libav, pythonPackages, makeWrapper, nettools
+{ stdenv, fetchgit, libtorrentRasterbar, libav, sqlite3, gmpy, twisted, pythonPackages, makeWrapper, nettools
 , enablePlayer ? false, vlc ? null }:
 
-let ver = "6.4.0"; in
+let ver = "6.4.3"; in
 
 stdenv.mkDerivation {
   name = "tribler-${ver}";
 
   src = fetchgit {
     url = git://github.com/Tribler/tribler;
-    rev = "v${ver}";
-    sha256 = "c21fe700942df96e2f45f950d2800251e525664f0d5c39bf977a6c24499ec219";
+    rev = "refs/tags/v${ver}";
+    sha256 = "0i7pwqd4yizbv2z6ckz6897dw21parl1mvml4yvn522ry6hgvk3k";
     fetchSubmodules = true;
   };
 
@@ -17,12 +17,9 @@ stdenv.mkDerivation {
     [ pythonPackages.python pythonPackages.gmpy pythonPackages.wrapPython makeWrapper
       libav ];
 
-  pythonPath =
-    [ pythonPackages.wxPython pythonPackages.curses pythonPackages.apsw
-      pythonPackages.setuptools pythonPackages.m2crypto pythonPackages.sqlite3
-      pythonPackages.twisted libtorrentRasterbar pythonPackages.pil pythonPackages.pyasn1
-      pythonPackages.pycrypto pythonPackages.requests pythonPackages.netifaces
-      pythonPackages.gmpy pythonPackages.cherrypy pythonPackages.feedparser
+  pythonPath = with pythonPackages; [
+      wxPython curses apsw setuptools m2crypto gmpy twisted feedparser
+      sqlite3 pil libtorrentRasterbar pyasn1 pycrypto requests netifaces cherrypy
     ];
 
   propogatedBuildInputs =
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 57eba0ebcd56..9ad616fd39bb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11959,7 +11959,9 @@ let
 
   trezor-bridge = callPackage ../applications/networking/browsers/mozilla-plugins/trezor { };
 
-  tribler = callPackage ../applications/networking/p2p/tribler { };
+  tribler = callPackage ../applications/networking/p2p/tribler {
+    inherit (pythonPackages) gmpy sqlite3 twisted;
+  };
 
   tuxguitar = callPackage ../applications/editors/music/tuxguitar { };
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6513064b31af..1cf3e700a871 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2983,7 +2983,9 @@ let
     propagatedBuildInputs = with self; [ gflags iso8601 ipaddr httplib2 google_apputils google_api_python_client ];
   };
 
-  gmpy = callPackage ../development/python-modules/gmpy { };
+  gmpy = callPackage ../development/python-modules/gmpy {
+    mpc = pkgs.mpc;
+  };
 
   gnutls = buildPythonPackage rec {
     name = "python-gnutls";
