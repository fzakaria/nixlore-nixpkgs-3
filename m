From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Remove some matplotlib optional backends.
Date: Mon, 22 Dec 2014 17:10:39 +0000
Message-ID: <5437.patch.19e29f987c89@nixpkgs.nixlore.dev>
In-Reply-To: <5437@nixpkgs.nixlore.dev>
References: <5437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5437/commits/19e29f987c899df1ce6401567c35febcabb1441d
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The removed ones are not certain to work at the moment.
---
 .../python-modules/matplotlib/default.nix     | 21 +++----------------
 1 file changed, 3 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/matplotlib/default.nix b/pkgs/development/python-modules/matplotlib/default.nix
index f08301c70817..dd6456b67835 100644
--- a/pkgs/development/python-modules/matplotlib/default.nix
+++ b/pkgs/development/python-modules/matplotlib/default.nix
@@ -2,20 +2,11 @@
 , which, dateutil, nose, numpy, pyparsing, tornado
 , freetype, libpng, pkgconfig, mock, pytz
 , enableGhostscript ? false, ghostscript ? null
-, enableCairo ? false, pycairo ? null
 , enableGtk2 ? false, pygtk ? null
-, enableGtk3 ? false, pygobject3 ? null, gtk3 ? null
-, enableQt4 ? false, pyqt4 ? null
-, enableQt5 ? false, pyqt5 ? null
-, enableWxWidgets ? false, wxPython ? null }:
+}:
 
 assert enableGhostscript -> ghostscript != null;
-assert enableCairo -> pycairo != null;
 assert enableGtk2 -> pygtk != null;
-assert enableGtk3 -> pygobject3 != null && gtk3 != null;
-assert enableQt4 -> pyqt4 != null;
-assert enableQt5 -> pyqt5 != null;
-assert enableWxWidgets -> wxPython != null;
 
 buildPythonPackage rec {
   name = "matplotlib-1.4.2";
@@ -26,19 +17,13 @@ buildPythonPackage rec {
   };
 
   buildInputs = [ python which stdenv ]
-    ++ stdenv.lib.optional enableGhostscript ghostscript
-    ++ stdenv.lib.optional enableGtk3 gtk3;
+    ++ stdenv.lib.optional enableGhostscript ghostscript;
 
   propagatedBuildInputs =
     [ dateutil nose numpy pyparsing tornado freetype
       libpng pkgconfig mock pytz
     ]
-    ++ stdenv.lib.optional enableCairo pycairo
-    ++ stdenv.lib.optional enableGtk2 pygtk
-    ++ stdenv.lib.optional enableGtk3 pygobject3
-    ++ stdenv.lib.optional enableQt4 pyqt4
-    ++ stdenv.lib.optional enableQt5 pyqt5
-    ++ stdenv.lib.optional enableWxWidgets wxPython;
+    ++ stdenv.lib.optional enableGtk2 pygtk;
 
   meta = with stdenv.lib; {
     description = "python plotting library, making publication quality plots";
