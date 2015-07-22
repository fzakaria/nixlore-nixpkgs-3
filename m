From: "Remy Goldschmidt" <taktoa@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Update guile-gnome-platform to 2015/01/23 git revision
Date: Wed, 22 Jul 2015 18:01:52 +0000
Message-ID: <8951.patch.e6f9f578528c@nixpkgs.nixlore.dev>
In-Reply-To: <8951@nixpkgs.nixlore.dev>
References: <8951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8951/commits/e6f9f578528c1d3266ac261c4fef27c52dc283a3
X-GitHub-Login: taktoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../guile-modules/guile-gnome/default.nix     | 46 +++++++++++++------
 1 file changed, 33 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/guile-modules/guile-gnome/default.nix b/pkgs/development/guile-modules/guile-gnome/default.nix
index e2392773de7e..96fc4f016d99 100644
--- a/pkgs/development/guile-modules/guile-gnome/default.nix
+++ b/pkgs/development/guile-modules/guile-gnome/default.nix
@@ -1,21 +1,41 @@
 { fetchurl, stdenv, guile, guile_lib, gwrap
 , pkgconfig, gconf, glib, gnome_vfs, gtk
-, libglade, libgnome, libgnomecanvas, libgnomeui, pango, guileCairo }:
+, libglade, libgnome, libgnomecanvas, libgnomeui
+, pango, guileCairo, autoconf, automake, texinfo }:
 
 stdenv.mkDerivation rec {
-  name = "guile-gnome-platform-2.16.1";
-
+  name = "${pkg-name}-platform-20150123";
+  pkgName = "guile-gnome";
+  commit = "0fcbe69797b9501b8f1283a78eb92bf43b08d080";
+  savannah = "http://git.savannah.gnu.org/cgit";
+  
   src = fetchurl {
-    url = "mirror://gnu/guile-gnome/guile-gnome-platform/${name}.tar.gz";
-    sha256 = "0yy5f4c78jlakxi2bwgh3knc2szw26hg68xikyaza2iim39mc22c";
+    url = "${savannah}/${pkgName}.git/snapshot/${pkgName}-${commit}.tar.gz";
+    sha256 = "1jhpgi7hf7pms4hqlgi97zsxsx8q9kn488mz3hjhb56yyyivxlvp";
   };
-
-  buildInputs =
-    [ guile gwrap
-      pkgconfig gconf glib gnome_vfs gtk libglade libgnome libgnomecanvas
-      libgnomeui pango guileCairo
-    ]
-    ++ stdenv.lib.optional doCheck guile_lib;
+  
+  buildInputs = [
+    autoconf
+    automake
+    texinfo
+    guile
+    gwrap
+    pkgconfig
+    gconf
+    glib
+    gnome_vfs
+    gtk
+    libglade
+    libgnome
+    libgnomecanvas
+    libgnomeui
+    pango
+    guileCairo
+  ] ++ stdenv.lib.optional doCheck guile_lib;
+
+  preConfigure = ''
+      ./autogen.sh
+  '';
 
   # The test suite tries to open an X display, which fails.
   doCheck = false;
@@ -35,6 +55,6 @@ stdenv.mkDerivation rec {
 
     license = stdenv.lib.licenses.gpl2Plus;
 
-    maintainers = [ ];
+    maintainers = [ stdenv.lib.maintainers.taktoa ];
   };
 }
