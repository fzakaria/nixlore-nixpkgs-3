From: "Lancelot SIX" <lsix@lancelotsix.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pspp: 0.8.3 -> 1.0.1
Date: Wed, 30 Aug 2017 08:04:28 +0000
Message-ID: <28736.patch.e8e0cb193e42@nixpkgs.nixlore.dev>
In-Reply-To: <28736@nixpkgs.nixlore.dev>
References: <28736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28736/commits/e8e0cb193e4296d834face2f2831d3df9e49e3b4
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/math/pspp/default.nix             | 39 +++++++++++++++++++
 .../science/math/pssp/default.nix             | 39 -------------------
 pkgs/top-level/all-packages.nix               |  4 +-
 3 files changed, 41 insertions(+), 41 deletions(-)
 create mode 100644 pkgs/applications/science/math/pspp/default.nix
 delete mode 100644 pkgs/applications/science/math/pssp/default.nix

diff --git a/pkgs/applications/science/math/pspp/default.nix b/pkgs/applications/science/math/pspp/default.nix
new file mode 100644
index 000000000000..e899548217f7
--- /dev/null
+++ b/pkgs/applications/science/math/pspp/default.nix
@@ -0,0 +1,39 @@
+{ stdenv, fetchurl, libxml2, readline, zlib, perl, cairo, gtk3, gsl
+, pkgconfig, gtksourceview, pango, gettext
+}:
+
+stdenv.mkDerivation rec {
+  name = "pspp-1.0.1";
+
+  src = fetchurl {
+    url = "mirror://gnu/pspp/${name}.tar.gz";
+    sha256 = "1r8smr5057993h90nx0mdnff8nxw9x546zzh6qpy4h3xblp1la5s";
+  };
+
+  buildInputs = [ libxml2 readline zlib perl cairo gtk3 gsl pkgconfig
+    gtksourceview pango gettext ];
+
+  doCheck = false;
+
+  enableParallelBuilding = true;
+
+  meta = {
+    homepage = http://www.gnu.org/software/pspp/;
+    description = "A free replacement for SPSS, a program for statistical analysis of sampled data";
+    license = stdenv.lib.licenses.gpl3Plus;
+
+    longDescription = ''
+      PSPP is a program for statistical analysis of sampled data. It is
+      a Free replacement for the proprietary program SPSS.
+
+      PSPP can perform descriptive statistics, T-tests, anova, linear
+      and logistic regression, cluster analysis, factor analysis,
+      non-parametric tests and more. Its backend is designed to perform
+      its analyses as fast as possible, regardless of the size of the
+      input data. You can use PSPP with its graphical interface or the
+      more traditional syntax commands.
+    '';
+
+    platforms = stdenv.lib.platforms.linux;
+  };
+}
diff --git a/pkgs/applications/science/math/pssp/default.nix b/pkgs/applications/science/math/pssp/default.nix
deleted file mode 100644
index 02d24d601b19..000000000000
--- a/pkgs/applications/science/math/pssp/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{ stdenv, fetchurl, libxml2, readline, zlib, perl, cairo, gtk2, gsl
-, pkgconfig, gtksourceview, pango, gettext, libglade
-}:
-
-stdenv.mkDerivation rec {
-  name = "pspp-0.8.3";
-
-  src = fetchurl {
-    url = "mirror://gnu/pspp/${name}.tar.gz";
-    sha256 = "0vri2pzvmm38qaihfvwlry30f40lcnps4blg59ixic4q20ldxf5d";
-  };
-
-  buildInputs = [ libxml2 readline zlib perl cairo gtk2 gsl pkgconfig
-    gtksourceview pango gettext libglade ];
-
-  doCheck = false;
-
-  enableParallelBuilding = true;
-
-  meta = {
-    homepage = http://www.gnu.org/software/pspp/;
-    description = "A free replacement for SPSS, a program for statistical analysis of sampled data";
-    license = stdenv.lib.licenses.gpl3Plus;
-
-    longDescription = ''
-      PSPP is a program for statistical analysis of sampled data. It is
-      a Free replacement for the proprietary program SPSS.
-
-      PSPP can perform descriptive statistics, T-tests, anova, linear
-      and logistic regression, cluster analysis, factor analysis,
-      non-parametric tests and more. Its backend is designed to perform
-      its analyses as fast as possible, regardless of the size of the
-      input data. You can use PSPP with its graphical interface or the
-      more traditional syntax commands.
-    '';
-
-    platforms = stdenv.lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 65e4976a1c5a..467ffa891fbb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18415,8 +18415,8 @@ with pkgs;
 
   pcalc = callPackage ../applications/science/math/pcalc { };
 
-  pspp = callPackage ../applications/science/math/pssp {
-    inherit (gnome2) libglade gtksourceview;
+  pspp = callPackage ../applications/science/math/pspp {
+    inherit (gnome3) gtksourceview;
   };
 
   singular = callPackage ../applications/science/math/singular {};
