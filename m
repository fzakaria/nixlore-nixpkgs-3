From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/31] Add propagateEnv for more python deps of picard and arandr
Date: Sun, 12 Apr 2020 20:51:21 +0000
Message-ID: <85103.patch.2ca4dc7d8bb9@nixpkgs.nixlore.dev>
In-Reply-To: <85103@nixpkgs.nixlore.dev>
References: <85103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85103/commits/2ca4dc7d8bb92e21119b69cf8ce005032229e158
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/discid/default.nix  | 7 ++++++-
 pkgs/development/python-modules/mutagen/default.nix | 7 +++++++
 pkgs/development/python-modules/pycairo/default.nix | 8 +++++++-
 pkgs/development/python-modules/pygobject/3.nix     | 5 ++++-
 4 files changed, 24 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/discid/default.nix b/pkgs/development/python-modules/discid/default.nix
index 2684d4a06a91..de5a1af770ac 100644
--- a/pkgs/development/python-modules/discid/default.nix
+++ b/pkgs/development/python-modules/discid/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, libdiscid, buildPythonPackage, fetchPypi }:
+{ stdenv, libdiscid, buildPythonPackage, fetchPypi, python }:
 
 buildPythonPackage rec {
   pname = "discid";
@@ -8,6 +8,11 @@ buildPythonPackage rec {
     inherit pname version;
     sha256 = "1fc6kvnqwaz9lrs2qgsp8wh0nabf49010r0r53wnsmpmafy315nd";
   };
+  passthru = {
+    propagateEnv = {
+      PYTHONPATH = "@out@/${python.sitePackages}";
+    };
+  };
 
   patchPhase =
     let extension = stdenv.hostPlatform.extensions.sharedLibrary; in
diff --git a/pkgs/development/python-modules/mutagen/default.nix b/pkgs/development/python-modules/mutagen/default.nix
index 304aeead76ff..2883ce194940 100644
--- a/pkgs/development/python-modules/mutagen/default.nix
+++ b/pkgs/development/python-modules/mutagen/default.nix
@@ -8,6 +8,7 @@
 , pytest
 , setuptools
 , pkgs
+, python
 }:
 
 buildPythonPackage rec {
@@ -25,6 +26,12 @@ buildPythonPackage rec {
     pkgs.glibcLocales pycodestyle pyflakes pytest hypothesis
   ];
   LC_ALL = "en_US.UTF-8";
+  passthru = {
+    propagateEnv = {
+      PYTHONPATH = "@out@/${python.sitePackages}";
+    };
+  };
+
 
   meta = with lib; {
     description = "Python multimedia tagging library";
diff --git a/pkgs/development/python-modules/pycairo/default.nix b/pkgs/development/python-modules/pycairo/default.nix
index fbefd7efefa6..70de08fe3df3 100644
--- a/pkgs/development/python-modules/pycairo/default.nix
+++ b/pkgs/development/python-modules/pycairo/default.nix
@@ -1,4 +1,4 @@
-{ lib, fetchFromGitHub, meson, ninja, buildPythonPackage, pytest, pkgconfig, cairo, xlibsWrapper, isPy33, isPy3k }:
+{ lib, fetchFromGitHub, meson, ninja, buildPythonPackage, pytest, python, pkgconfig, cairo, xlibsWrapper, isPy33, isPy3k }:
 
 buildPythonPackage rec {
   pname = "pycairo";
@@ -26,6 +26,12 @@ buildPythonPackage rec {
     xlibsWrapper
   ];
 
+  passthru = {
+    propagateEnv = {
+      PYTHONPATH = "@out@/${python.sitePackages}";
+    };
+  };
+
   checkInputs = [ pytest ];
 
   mesonFlags = [ "-Dpython=${if isPy3k then "python3" else "python"}" ];
diff --git a/pkgs/development/python-modules/pygobject/3.nix b/pkgs/development/python-modules/pygobject/3.nix
index 2a1b8bcb4105..4edbc003f08e 100644
--- a/pkgs/development/python-modules/pygobject/3.nix
+++ b/pkgs/development/python-modules/pygobject/3.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, buildPythonPackage, pkgconfig, glib, gobject-introspection,
+{ stdenv, fetchurl, buildPythonPackage, pkgconfig, glib, gobject-introspection, python,
 pycairo, cairo, which, ncurses, meson, ninja, isPy3k, gnome3 }:
 
 buildPythonPackage rec {
@@ -28,6 +28,9 @@ buildPythonPackage rec {
       packageName = pname;
       attrPath = "python3.pkgs.${pname}3";
     };
+    propagateEnv = {
+      PYTHONPATH = "@out@/${python.sitePackages}";
+    };
   };
 
   meta = with stdenv.lib; {
