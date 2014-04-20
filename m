From: "Luca Bruno" <lucabru@src.gnome.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uzbl: fix gsettings schemas, fix uzbl-tabbed. Closes #2332
Date: Sun, 20 Apr 2014 15:04:15 +0000
Message-ID: <2334.patch.977faece0515@nixpkgs.nixlore.dev>
In-Reply-To: <2334@nixpkgs.nixlore.dev>
References: <2334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2334/commits/977faece051544e4cc997defaca661a99f8e60ae
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/uzbl/default.nix          | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/networking/browsers/uzbl/default.nix b/pkgs/applications/networking/browsers/uzbl/default.nix
index ba9c8bde37a2..81b4f5c01d9a 100644
--- a/pkgs/applications/networking/browsers/uzbl/default.nix
+++ b/pkgs/applications/networking/browsers/uzbl/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, pkgconfig, python, makeWrapper
+{ stdenv, fetchurl, pkgconfig, python, makeWrapper, pygtk
 , webkit, glib_networking, gsettings_desktop_schemas
 }:
 
@@ -24,13 +24,16 @@ stdenv.mkDerivation rec {
     makeFlags="$makeFlags PYINSTALL_EXTRA=--prefix=$out"
   '';
 
-  postInstall = ''
-    wrapProgram $out/bin/uzbl-core \
-      --prefix GIO_EXTRA_MODULES : "${glib_networking}/lib/gio/modules" \
-      --prefix XDG_DATA_DIRS : "${gsettings_desktop_schemas}/share:$out/share"
+  preFixup = ''
+    for f in $out/bin/*; do
+      wrapProgram $f \
+        --prefix GIO_EXTRA_MODULES : "${glib_networking}/lib/gio/modules" \
+        --prefix PYTHONPATH : "$PYTHONPATH" \
+        --prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH:$out/share"
+    done
   '';
 
   nativeBuildInputs = [ pkgconfig python makeWrapper ];
 
-  buildInputs = [ webkit ];
+  buildInputs = [ webkit pygtk ];
 }
