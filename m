From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] graphicsmagick137: remove, not referenced anymore
Date: Wed, 20 Jul 2016 18:54:15 +0000
Message-ID: <17128.patch.ab362c30199c@nixpkgs.nixlore.dev>
In-Reply-To: <17128@nixpkgs.nixlore.dev>
References: <17128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17128/commits/ab362c30199cd0cf4589bf32d6c046ab1fda85f0
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graphics/graphicsmagick/1.3.7.nix         | 32 -------------------
 pkgs/top-level/all-packages.nix               |  4 ---
 2 files changed, 36 deletions(-)
 delete mode 100644 pkgs/applications/graphics/graphicsmagick/1.3.7.nix

diff --git a/pkgs/applications/graphics/graphicsmagick/1.3.7.nix b/pkgs/applications/graphics/graphicsmagick/1.3.7.nix
deleted file mode 100644
index 8b780647dfae..000000000000
--- a/pkgs/applications/graphics/graphicsmagick/1.3.7.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{stdenv, fetchurl, bzip2, freetype, graphviz, ghostscript
-, libjpeg, libpng, libtiff, libxml2, zlib, libtool
-, libX11}:
-
-let version = "1.3.7"; in
-
-stdenv.mkDerivation {
-  name = "graphicsmagick-${version}";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/graphicsmagick/GraphicsMagick-${version}.tar.gz";
-    sha256 = "0bwyqqvajz0hi34gfbjvm9f78icxk3fb442mvn8q2rapmvfpfkgf";
-  };
-
-  configureFlags = "--enable-shared";
-
-  buildInputs =
-    [ libpng bzip2 freetype ghostscript graphviz libjpeg libtiff libX11 libxml2
-      zlib libtool
-    ];
-
-  postInstall = ''
-    sed -i 's/-ltiff.*'\'/\'/ $out/bin/*
-  '';
-
-  meta = {
-    homepage = http://www.graphicsmagick.org;
-    description = "Swiss army knife of image processing";
-    license = stdenv.lib.licenses.mit;
-    platforms = stdenv.lib.platforms.all;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ea62a291a903..83c49532ba5b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12828,10 +12828,6 @@ in
   graphicsmagick = callPackage ../applications/graphics/graphicsmagick { };
   graphicsmagick_q16 = callPackage ../applications/graphics/graphicsmagick { quantumdepth = 16; };
 
-  graphicsmagick137 = callPackage ../applications/graphics/graphicsmagick/1.3.7.nix {
-    libpng = libpng12;
-  };
-
   gtkpod = callPackage ../applications/audio/gtkpod {
     gnome = gnome3;
     inherit (gnome) libglade;
