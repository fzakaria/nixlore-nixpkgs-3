From: "Markus Kohlhase" <mail@markus-kohlhase.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixpkgs: added gimp development version
Date: Thu, 08 Jan 2015 20:31:01 +0000
Message-ID: <5647.patch.a5c96493d22e@nixpkgs.nixlore.dev>
In-Reply-To: <5647@nixpkgs.nixlore.dev>
References: <5647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5647/commits/a5c96493d22e9e774d0eb27af38c2e5be7bf1f3b
X-GitHub-Login: flosse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/gimp/git.nix | 45 +++++++++++++++++++++++++
 pkgs/development/libraries/babl/git.nix | 25 ++++++++++++++
 pkgs/development/libraries/gegl/git.nix | 36 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix         | 14 ++++++++
 4 files changed, 120 insertions(+)
 create mode 100644 pkgs/applications/graphics/gimp/git.nix
 create mode 100644 pkgs/development/libraries/babl/git.nix
 create mode 100644 pkgs/development/libraries/gegl/git.nix

diff --git a/pkgs/applications/graphics/gimp/git.nix b/pkgs/applications/graphics/gimp/git.nix
new file mode 100644
index 000000000000..5cea0663980e
--- /dev/null
+++ b/pkgs/applications/graphics/gimp/git.nix
@@ -0,0 +1,45 @@
+{ stdenv, fetchgit, autoconf, automake, pkgconfig, libtool, intltool, libxslt
+, babl, gegl, gtk, glib, gexiv2, gdk_pixbuf, pango, cairo, freetype
+, fontconfig, lcms, libpng, libjpeg, poppler, libtiff, webkit, libmng, librsvg
+, libwmf, zlib, libzip, ghostscript, aalib, jasper, python, pygtk, libart_lgpl
+, libexif, gettext, xlibs, wrapPython, openexr }:
+
+stdenv.mkDerivation rec {
+  rev = "4dab80b9efb9280eed029807a73c569159c4dac7";
+  name = "gimp-${rev}";
+
+  src = fetchgit {
+    inherit rev;
+    url = "git://git.gnome.org/gimp";
+    sha256 = "0llff710fbbpxwb4g1yp7pq2v6wqfdriilmsk930gh7cpa6mg33f";
+  };
+
+  buildInputs =
+    [ autoconf automake pkgconfig libtool intltool libxslt babl gegl gtk glib
+      gexiv2 gdk_pixbuf pango cairo freetype fontconfig lcms libpng libjpeg
+      poppler libtiff webkit libmng librsvg libwmf zlib libzip ghostscript
+      aalib jasper python pygtk libart_lgpl libexif gettext xlibs.libXpm
+      wrapPython openexr
+    ];
+
+  preConfigure = "./autogen.sh --disable-gtk-doc";
+
+  pythonPath = [ pygtk ];
+
+  postInstall = ''wrapPythonPrograms'';
+
+  # probably its a good idea to use the same gtk in plugins ?
+  passthru = { inherit gtk; };
+
+  # "screenshot" needs this.
+  NIX_LDFLAGS = "-rpath ${xlibs.libX11}/lib";
+
+  meta = {
+    description = "The GNU Image Manipulation Program";
+    homepage = http://www.gimp.org/;
+    license = stdenv.lib.licenses.gpl3Plus;
+    platforms = stdenv.lib.platforms.linux;
+    hydraPlatforms = [];
+    maintainers = [ stdenv.lib.maintainers.flosse ];
+  };
+}
diff --git a/pkgs/development/libraries/babl/git.nix b/pkgs/development/libraries/babl/git.nix
new file mode 100644
index 000000000000..a2c658c10afe
--- /dev/null
+++ b/pkgs/development/libraries/babl/git.nix
@@ -0,0 +1,25 @@
+{ stdenv, fetchgit, autoconf, automake, which, libtool }:
+
+stdenv.mkDerivation rec {
+
+  rev ="218970da446099fa4e35ea33c83608f77137c754";
+  name = "babl-${rev}";
+
+  src = fetchgit {
+    inherit rev;
+    url = "git://git.gnome.org/babl";
+    sha256 = "1b7xlp4b1mc3ndbixjm7m0pwmfdc6gfc0yswi9n839f4rj2cvgmw";
+  };
+
+  buildInputs = [ autoconf automake which libtool ];
+
+  preConfigure = "./autogen.sh";
+
+  meta = {
+    description = "Image pixel format conversion library";
+    homepage = http://gegl.org/babl/;
+    license = stdenv.lib.licenses.gpl3;
+    hydraPlatforms = [];
+    maintainers = [ stdenv.lib.maintainers.flosse ];
+  };
+}
diff --git a/pkgs/development/libraries/gegl/git.nix b/pkgs/development/libraries/gegl/git.nix
new file mode 100644
index 000000000000..20106fafcc92
--- /dev/null
+++ b/pkgs/development/libraries/gegl/git.nix
@@ -0,0 +1,36 @@
+{ stdenv, fetchgit, autoconf, automake, which, pkgconfig, libtool, glib, babl
+, libpng, cairo, libjpeg, librsvg, pango, gtk, bzip2, intltool, openexr, lua
+, libwebp, vala, enscript, SDL, graphviz, exiv2, libav, asciidoc }:
+
+stdenv.mkDerivation rec {
+  rev = "b9b2f3553a5b744c82b9ca89fa75b397fd08d6c7";
+  name = "gegl-${rev}";
+
+  src = fetchgit {
+    inherit rev;
+    url = "git://git.gnome.org/gegl";
+    sha256 = "143k8d5fj96dhznbl2dq1iwiawvni5acp01l2f6bv4n8fid395wa";
+  };
+
+  preConfigure = "./autogen.sh";
+
+  configureFlags = "--disable-docs";
+
+  buildInputs =
+    [ autoconf automake which libtool babl libpng cairo libjpeg librsvg pango
+      gtk bzip2 intltool openexr lua libwebp vala enscript SDL graphviz exiv2
+      libav asciidoc
+    ];
+
+  nativeBuildInputs = [ pkgconfig ];
+
+  meta = {
+    description = "Graph-based image processing framework";
+    homepage = http://www.gegl.org;
+    license = stdenv.lib.licenses.gpl3;
+    # NOTE: might be usable for other platforms too
+    platforms = stdenv.lib.platforms.linux;
+    hydraPlatforms = [];
+    maintainers = [ stdenv.lib.maintainers.flosse ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 66dba26f70cf..6dcc001849a2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4984,6 +4984,7 @@ let
   audiofile = callPackage ../development/libraries/audiofile { };
 
   babl = callPackage ../development/libraries/babl { };
+  babl_git = callPackage ../development/libraries/babl/git.nix { };
 
   beecrypt = callPackage ../development/libraries/beecrypt { };
 
@@ -5294,6 +5295,9 @@ let
   gecode = callPackage ../development/libraries/gecode { };
 
   gegl = callPackage ../development/libraries/gegl { };
+  gegl_git = callPackage ../development/libraries/gegl/git.nix {
+    babl = babl_git;
+  };
 
   geoclue = callPackage ../development/libraries/geoclue {};
 
@@ -9906,6 +9910,16 @@ let
     wrapPython = pythonPackages.wrapPython;
   };
 
+  gimp_git = callPackage ../applications/graphics/gimp/git.nix {
+    inherit (gnome) libart_lgpl;
+    inherit (gnome3) gexiv2;
+    webkit = null;
+    lcms = lcms2;
+    wrapPython = pythonPackages.wrapPython;
+    babl = babl_git;
+    gegl = gegl_git;
+  };
+
   gimp = gimp_2_8;
 
   gimpPlugins = recurseIntoAttrs (import ../applications/graphics/gimp/plugins {
