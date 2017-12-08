From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] gpredict: fix meta.maintainers attribute
Date: Fri, 08 Dec 2017 04:44:09 +0000
Message-ID: <32436.patch.2577329b6913@nixpkgs.nixlore.dev>
In-Reply-To: <32436@nixpkgs.nixlore.dev>
References: <32436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32436/commits/2577329b69135d4ae39fdbcd475b6973ddc83c1d
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/astronomy/gpredict/default.nix          | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/science/astronomy/gpredict/default.nix b/pkgs/applications/science/astronomy/gpredict/default.nix
index d9445ec6f05e..148963d64c08 100644
--- a/pkgs/applications/science/astronomy/gpredict/default.nix
+++ b/pkgs/applications/science/astronomy/gpredict/default.nix
@@ -1,6 +1,6 @@
-{ stdenv, fetchurl, pkgconfig 
-, gtk2-x11, glib, curl, goocanvas, intltool  
-}: 
+{ stdenv, fetchurl, pkgconfig
+, gtk2-x11, glib, curl, goocanvas, intltool
+}:
 
 let
   version = "1.3";
@@ -13,8 +13,8 @@ stdenv.mkDerivation {
     sha256 = "18ym71r2f5mwpnjcnrpwrk3py2f6jlqmj8hzp89wbcm1ipnvxxmh";
   };
 
-  buildInputs = [ curl glib gtk2-x11 goocanvas intltool ];
-  nativeBuildInputs = [ pkgconfig ];
+  buildInputs = [ curl glib gtk2-x11 goocanvas ];
+  nativeBuildInputs = [ pkgconfig intltool ];
 
   meta = with stdenv.lib; {
     description = "Real time satellite tracking and orbit prediction";
@@ -28,7 +28,6 @@ stdenv.mkDerivation {
     license = licenses.gpl2;
     platforms = platforms.linux;
     homepage = "https://sourceforge.net/projects/gpredict/";
-    maintainers = maintainers.markuskowa;
+    maintainers = [ maintainers.markuskowa ];
   };
 }
-
