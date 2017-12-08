From: "Markus Kowalewski" <markus.kowalewski.uu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] gpredict: Removed identation
Date: Fri, 08 Dec 2017 04:44:08 +0000
Message-ID: <32436.patch.db3b8760d567@nixpkgs.nixlore.dev>
In-Reply-To: <32436@nixpkgs.nixlore.dev>
References: <32436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32436/commits/db3b8760d56787127d65d77426b4a54d053cd194
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/astronomy/gpredict/default.nix    | 50 +++++++++----------
 1 file changed, 25 insertions(+), 25 deletions(-)

diff --git a/pkgs/applications/science/astronomy/gpredict/default.nix b/pkgs/applications/science/astronomy/gpredict/default.nix
index 58a2f1c25620..d9445ec6f05e 100644
--- a/pkgs/applications/science/astronomy/gpredict/default.nix
+++ b/pkgs/applications/science/astronomy/gpredict/default.nix
@@ -1,34 +1,34 @@
 { stdenv, fetchurl, pkgconfig 
 , gtk2-x11, glib, curl, goocanvas, intltool  
-} : 
+}: 
 
 let
   version = "1.3";
-in 
-  stdenv.mkDerivation {
-    name = "gpredict-${version}";
+in
+stdenv.mkDerivation {
+  name = "gpredict-${version}";
 
-    src = fetchurl {
-      url = "https://sourceforge.net/projects/gpredict/files/Gpredict/${version}/gpredict-${version}.tar.gz";
-      sha256 = "18ym71r2f5mwpnjcnrpwrk3py2f6jlqmj8hzp89wbcm1ipnvxxmh";
-    };
+  src = fetchurl {
+    url = "https://sourceforge.net/projects/gpredict/files/Gpredict/${version}/gpredict-${version}.tar.gz";
+    sha256 = "18ym71r2f5mwpnjcnrpwrk3py2f6jlqmj8hzp89wbcm1ipnvxxmh";
+  };
 
-    buildInputs = [ curl glib gtk2-x11 goocanvas intltool ];
-    nativeBuildInputs = [ pkgconfig ];
+  buildInputs = [ curl glib gtk2-x11 goocanvas intltool ];
+  nativeBuildInputs = [ pkgconfig ];
 
-    meta = with stdenv.lib; {
-      description = "Real time satellite tracking and orbit prediction";
-      longDescription = ''
-	      Gpredict is a real time satellite tracking and orbit prediction program
-        written using the Gtk+ widgets. Gpredict is targetted mainly towards ham radio
-        operators but others interested in satellite tracking may find it useful as
-        well. Gpredict uses the SGP4/SDP4 algorithms, which are compatible with the
-        NORAD Keplerian elements.
-      '';
-      license = licenses.gpl2;
-      platforms = platforms.linux;
-      homepage = "https://sourceforge.net/projects/gpredict/";
-      maintainers = maintainers.markuskowa;
-    };
-  }
+  meta = with stdenv.lib; {
+    description = "Real time satellite tracking and orbit prediction";
+    longDescription = ''
+      Gpredict is a real time satellite tracking and orbit prediction program
+      written using the Gtk+ widgets. Gpredict is targetted mainly towards ham radio
+      operators but others interested in satellite tracking may find it useful as
+      well. Gpredict uses the SGP4/SDP4 algorithms, which are compatible with the
+      NORAD Keplerian elements.
+    '';
+    license = licenses.gpl2;
+    platforms = platforms.linux;
+    homepage = "https://sourceforge.net/projects/gpredict/";
+    maintainers = maintainers.markuskowa;
+  };
+}
 
