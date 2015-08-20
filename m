From: "Mabry Cervin" <mpcervin@uncg.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] krita: init at 2.9.5
Date: Thu, 20 Aug 2015 21:37:05 +0000
Message-ID: <9378.patch.8f84c58808be@nixpkgs.nixlore.dev>
In-Reply-To: <9378@nixpkgs.nixlore.dev>
References: <9378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9378/commits/8f84c58808be180339baf0b4dc684f0901244718
X-GitHub-Login: Epitrochoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/krita/default.nix | 48 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/applications/graphics/krita/default.nix

diff --git a/pkgs/applications/graphics/krita/default.nix b/pkgs/applications/graphics/krita/default.nix
new file mode 100644
index 000000000000..ae2b5bff4517
--- /dev/null
+++ b/pkgs/applications/graphics/krita/default.nix
@@ -0,0 +1,48 @@
+{ stdenv, fetchurl, cmake, kdelibs, attica, perl, zlib, libpng, boost, mesa
+, kdepimlibs, createresources ? null, eigen, qca2, exiv2, soprano, marble, lcms2
+, fontconfig, freetype, sqlite, icu, libwpd, libwpg, pkgconfig, poppler_qt4
+, libkdcraw, libxslt, fftw, glew, gsl, shared_desktop_ontologies, okular
+, libvisio, kactivities, mysql, postgresql, freetds, xbase, openexr, ilmbase
+, libodfgen, opencolorio, openjpeg, pstoedit, librevenge, oxygen_icons
+ }:
+
+stdenv.mkDerivation rec {
+  name = "krita-2.9.5";
+
+  src = fetchurl {
+    url = "mirror://kde/stable/calligra-2.9.6/calligra-2.9.6.tar.xz";
+    sha256 = "1151k0x2s2k9p833l5hhgi8ph55k5b76dpw5a034abry2cvl2mkq";
+  };
+
+  nativeBuildInputs = [ cmake perl pkgconfig ];
+
+# TODO: package Vc, libWPS, Spnav, m2mml, LibEtonyek, poppler-qt4-xpdf-headers
+# not found: xbase, openjpeg(too new)
+
+  buildInputs = [ kdelibs attica zlib libpng boost mesa kdepimlibs
+    createresources eigen qca2 exiv2 soprano marble lcms2 fontconfig freetype
+    sqlite icu libwpd libwpg poppler_qt4 libkdcraw libxslt fftw glew gsl
+    shared_desktop_ontologies okular libodfgen opencolorio openjpeg
+    libvisio kactivities mysql.lib postgresql freetds xbase openexr pstoedit
+    librevenge oxygen_icons
+  ];
+
+  cmakeFlags = ''
+    -DPRODUCTSET=KRITA
+  '';
+
+  NIX_CFLAGS_COMPILE = "-I${ilmbase}/include/OpenEXR";
+
+  meta = {
+    description = "A digital painting application";
+    longDescription = ''
+      Krita is the full-featured free digital painting studio for artists who
+      want to create professional work from start to end. Krita is used by
+      comic book artists, illustrators, concept artists, matte and texture
+      painters and in the digital VFX industry.
+    '';
+    homepage = http://calligra.org;
+    maintainers = with stdenv.lib.maintainers; [ urkud phreedom epitrochoid ];
+    inherit (kdelibs.meta) platforms;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4f09918d0a59..e9cce03f9038 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14103,6 +14103,8 @@ let
 
           krename = callPackage ../applications/misc/krename { };
 
+          krita = callPackage ../applications/graphics/krita { };
+
           krusader = callPackage ../applications/misc/krusader { };
 
           ksshaskpass = callPackage ../tools/security/ksshaskpass {};
