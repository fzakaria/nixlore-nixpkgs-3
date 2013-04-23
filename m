From: =?utf-8?q?Llu=C3=ADs_Batlle_i_Rossell?= <viric@viric.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Python-gobject update to 3.0.4, for bluez-simple-agent to work
Date: Tue, 23 Apr 2013 19:45:26 +0000
Message-ID: <486.patch.90ac5518d95f@nixpkgs.nixlore.dev>
In-Reply-To: <486@nixpkgs.nixlore.dev>
References: <486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486/commits/90ac5518d95fab1a21d59ee299037d9ee77fc374
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pygobject/default.nix       | 18 +++++-------------
 pkgs/top-level/python-packages.nix             |  4 ++--
 2 files changed, 7 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/pygobject/default.nix b/pkgs/development/python-modules/pygobject/default.nix
index 8d6a1368d8b0..c19545c41331 100644
--- a/pkgs/development/python-modules/pygobject/default.nix
+++ b/pkgs/development/python-modules/pygobject/default.nix
@@ -1,24 +1,16 @@
-{ stdenv, fetchurl, python, pkgconfig, glib }:
+{ stdenv, fetchurl, python, pkgconfig, glib, gobjectIntrospection, pycairo, cairo }:
 
 stdenv.mkDerivation rec {
-  name = "pygobject-2.28.6";
+  name = "pygobject-3.0.4";
   
   src = fetchurl {
-    url = "http://ftp.gnome.org/pub/GNOME/sources/pygobject/2.28/${name}.tar.xz";
-    sha256 = "1f5dfxjnil2glfwxnqr14d2cjfbkghsbsn8n04js2c2icr7iv2pv";
+    url = "http://ftp.gnome.org/pub/GNOME/sources/pygobject/3.0/${name}.tar.xz";
+    sha256 = "f457b1d7f6b8bfa727593c3696d2b405da66b4a8d34cd7d3362ebda1221f0661";
   };
 
   configureFlags = "--disable-introspection";
 
-  buildInputs = [ python pkgconfig glib ];
-
-  # in a "normal" setup, pygobject and pygtk are installed into the
-  # same site-packages: we need a pth file for both. pygtk.py would be
-  # used to select a specific version, in our setup it should have no
-  # effect, but we leave it in case somebody expects and calls it.
-  postInstall = ''
-    mv $out/lib/${python.libPrefix}/site-packages/{pygtk.pth,${name}.pth}
-  '';
+  buildInputs = [ python pkgconfig glib gobjectIntrospection pycairo cairo ];
 
   meta = {
     homepage = http://live.gnome.org/PyGObject;
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cdb8e964cc7a..bb16518cbbb3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -87,8 +87,8 @@ pythonPackages = python.modules // rec {
   };
 
   pygobject = import ../development/python-modules/pygobject {
-    inherit (pkgs) stdenv fetchurl pkgconfig glib;
-    inherit python;
+    inherit (pkgs) stdenv fetchurl pkgconfig glib gobjectIntrospection cairo;
+    inherit python pycairo;
   };
 
   pygtk = import ../development/python-modules/pygtk {
