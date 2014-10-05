From: "AndersonTorres" <torres.anderson.85@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Batti: adjusting icon paths
Date: Sun, 05 Oct 2014 12:19:49 +0000
Message-ID: <4384.patch.e7f5263456dc@nixpkgs.nixlore.dev>
In-Reply-To: <4384@nixpkgs.nixlore.dev>
References: <4384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4384/commits/e7f5263456dc8e14112ffc86033d0849fc3f0d0f
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/batti/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/misc/batti/default.nix b/pkgs/applications/misc/batti/default.nix
index 0cd8009dbe69..9bf481189e38 100644
--- a/pkgs/applications/misc/batti/default.nix
+++ b/pkgs/applications/misc/batti/default.nix
@@ -1,7 +1,8 @@
 { stdenv, fetchurl
-, pkgconfig, makeWrapper, gettext, python
+, pkgconfig, gettext, python
 , gtk, pygtk, dbus_python
-, upower }:
+, gdk_pixbuf, upower
+, makeWrapper }:
 
 stdenv.mkDerivation rec {
 
@@ -14,7 +15,7 @@ stdenv.mkDerivation rec {
   };
 
   buildInputs = with stdenv.lib;
-  [ pkgconfig makeWrapper gettext python gtk pygtk dbus_python upower ];
+  [ pkgconfig gettext python gtk pygtk dbus_python gdk_pixbuf upower makeWrapper ];
 
   configurePhase = "true";
 
@@ -24,7 +25,10 @@ stdenv.mkDerivation rec {
 
   installPhase = ''
     python setup.py install --prefix $out
-    wrapProgram $out/bin/batti --set PYTHONPATH "$PYTHONPATH:$(toPythonPath $out)"
+    wrapProgram "$out/bin/batti" \
+      --set PYTHONPATH "$PYTHONPATH:$(toPythonPath $out)" \
+      --set GDK_PIXBUF_MODULE_FILE "$GDK_PIXBUF_MODULE_FILE" \
+      --prefix XDG_DATA_DIRS : "$out/share:$XDG_ICON_DIRS:$GSETTINGS_SCHEMAS_PATH"
   '';
 
 
