From: "Gavin Rogers" <gavin.m.rogers@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] added gmpy package
Date: Sat, 20 Dec 2014 21:44:44 +0000
Message-ID: <5418.patch.f2905393ed0d@nixpkgs.nixlore.dev>
In-Reply-To: <5418@nixpkgs.nixlore.dev>
References: <5418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5418/commits/f2905393ed0d03b888e6b612ba73243c879e6174
X-GitHub-Login: gavinrogers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/p2p/tribler/default.nix | 10 ++++------
 pkgs/development/python-modules/gmpy/default.nix     |  6 +++++-
 2 files changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/networking/p2p/tribler/default.nix b/pkgs/applications/networking/p2p/tribler/default.nix
index 75869db5646e..db5fff1b8b08 100644
--- a/pkgs/applications/networking/p2p/tribler/default.nix
+++ b/pkgs/applications/networking/p2p/tribler/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchgit, libtorrentRasterbar, pythonPackages, makeWrapper, nettools
+{ stdenv, fetchgit, libtorrentRasterbar, libav, pythonPackages, makeWrapper, nettools
 , enablePlayer ? false, vlc ? null }:
 
 let ver = "6.4.0"; in
@@ -14,14 +14,15 @@ stdenv.mkDerivation {
   };
 
   buildInputs =
-    [ pythonPackages.python pythonPackages.wrapPython makeWrapper ];
+    [ pythonPackages.python pythonPackages.gmpy pythonPackages.wrapPython makeWrapper
+      libav ];
 
   pythonPath =
     [ pythonPackages.wxPython pythonPackages.curses pythonPackages.apsw
       pythonPackages.setuptools pythonPackages.m2crypto pythonPackages.sqlite3
       pythonPackages.twisted libtorrentRasterbar pythonPackages.pil pythonPackages.pyasn1
       pythonPackages.pycrypto pythonPackages.requests pythonPackages.netifaces
-      pythonPackages.gmpy
+      pythonPackages.gmpy pythonPackages.cherrypy pythonPackages.feedparser
     ];
 
   propogatedBuildInputs =
@@ -29,9 +30,6 @@ stdenv.mkDerivation {
 
   installPhase =
     ''
-      #substituteInPlace Tribler/Core/NATFirewall/guessip.py \
-      #    --replace /bin/netstat ${nettools}/bin/netstat \
-      #    --replace /sbin/ifconfig ${nettools}/sbin/ifconfig
     
       # Nasty hack; call wrapPythonPrograms to set program_PYTHONPATH.
       wrapPythonPrograms
diff --git a/pkgs/development/python-modules/gmpy/default.nix b/pkgs/development/python-modules/gmpy/default.nix
index 40b75884ffe8..dcdf23312c2e 100644
--- a/pkgs/development/python-modules/gmpy/default.nix
+++ b/pkgs/development/python-modules/gmpy/default.nix
@@ -9,7 +9,11 @@ buildPythonPackage rec {
     sha256 = "1kxypdbg77lbkvs0lx018jk88s7rc49z0xg5pkd0m5knv1snxc62";
   };
 
-  propagatedBuildInputs =  [ gmp mpfr mpc ];
+  # I think this it working fine, but I get a warning from tribler
+  # I don't think adding mpc to PYTHONPATH will work either
+  setupPyBuildFlags = [ "--prefix=${mpfr}" "--nompc" ];
+
+  buildInputs =  [ gmp mpfr ];
 
   meta = {
     homepage = "http://www.gmpy.org/";
