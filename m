From: "Kovacsics Robert (rmk35)" <rmk35@cam.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Added vips image processing system and GUI
Date: Wed, 14 Jan 2015 12:19:01 +0000
Message-ID: <5766.patch.d50ef79feed7@nixpkgs.nixlore.dev>
In-Reply-To: <5766@nixpkgs.nixlore.dev>
References: <5766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5766/commits/d50ef79feed7aa493878f65193451b95bc31692d
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

VIPS is a free image processing system for large images, nip2 is its GUI
---
 pkgs/tools/graphics/nip2/default.nix | 24 ++++++++++++++++++++++++
 pkgs/tools/graphics/vips/default.nix | 27 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  3 +++
 3 files changed, 54 insertions(+)
 create mode 100644 pkgs/tools/graphics/nip2/default.nix
 create mode 100644 pkgs/tools/graphics/vips/default.nix

diff --git a/pkgs/tools/graphics/nip2/default.nix b/pkgs/tools/graphics/nip2/default.nix
new file mode 100644
index 000000000000..81222cde2ede
--- /dev/null
+++ b/pkgs/tools/graphics/nip2/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, fetchurl, pkgconfig, glib, libxml2, flex, bison, vips, gnome,
+fftw, gsl, goffice_0_8, libgsf }:
+
+stdenv.mkDerivation rec {
+  name = "nip2-7.42.1";
+
+  src = fetchurl {
+    url = "http://www.vips.ecs.soton.ac.uk/supported/current/${name}.tar.gz";
+    sha256 = "14lfyn0azswrz8r81ign9lbpxzk7ibmnnp03a3l8wgxvm2j9a7jl";
+  };
+
+  buildInputs =
+  [ pkgconfig glib libxml2 flex bison vips
+    gnome.gtk fftw gsl goffice_0_8 libgsf
+  ];
+
+  meta = with stdenv.lib; {
+    homepage = http://www.vips.ecs.soton.ac.uk;
+    description = "Graphical user interface for VIPS image processing system";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ kovirobi ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/tools/graphics/vips/default.nix b/pkgs/tools/graphics/vips/default.nix
new file mode 100644
index 000000000000..28b65da24a5a
--- /dev/null
+++ b/pkgs/tools/graphics/vips/default.nix
@@ -0,0 +1,27 @@
+{ stdenv, fetchurl, pkgconfig, glib, libxml2, flex, bison, vips, gnome,
+  fftw, orc, lcms, imagemagick, openexr, libtiff, libjpeg, libgsf, libexif,
+  python27, libpng, matio ? null, cfitsio ? null, libwebp ? null
+}:
+
+stdenv.mkDerivation rec {
+  name = "vips-7.42.1";
+
+  src = fetchurl {
+    url = "http://www.vips.ecs.soton.ac.uk/supported/current/${name}.tar.gz";
+    sha256 = "1gvazsyfa8w9wdwz89rpa1xmfpyk3b0cp4kkila1r9jc3sqp5qjy";
+  };
+
+  buildInputs =
+    [ pkgconfig glib libxml2 fftw orc lcms
+      imagemagick openexr libtiff libjpeg
+      libgsf libexif python27 libpng
+    ];
+
+  meta = with stdenv.lib; {
+    homepage = http://www.vips.ecs.soton.ac.uk;
+    description = "Image processing system for large images";
+    license = licenses.lgpl2Plus;
+    maintainers = with maintainers; [ kovirobi ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 115670d5736b..41bff0f5d3ab 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13083,6 +13083,9 @@ let
     desktopName = "Vimb";
   };
 
+  vips = callPackage ../tools/graphics/vips { };
+  nip2 = callPackage ../tools/graphics/nip2 { };
+
   VisualBoyAdvance = callPackage ../misc/emulators/VisualBoyAdvance { };
 
   # Wine cannot be built in 64-bit; use a 32-bit build instead.
