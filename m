From: "Ricardo Ardissone" <ricardo.ardissone@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] freeorion: init at 0.4.5
Date: Sun, 17 Apr 2016 11:53:10 +0000
Message-ID: <14775.patch.3ce9294eebec@nixpkgs.nixlore.dev>
In-Reply-To: <14775@nixpkgs.nixlore.dev>
References: <14775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14775/commits/3ce9294eebec3c6e5189a407842d6bf9effb0bd7
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/freeorion/92455f9.patch | 19 +++++++++++++++++++
 pkgs/games/freeorion/default.nix   | 23 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix    |  2 ++
 3 files changed, 44 insertions(+)
 create mode 100644 pkgs/games/freeorion/92455f9.patch
 create mode 100644 pkgs/games/freeorion/default.nix

diff --git a/pkgs/games/freeorion/92455f9.patch b/pkgs/games/freeorion/92455f9.patch
new file mode 100644
index 000000000000..e40ee78de6df
--- /dev/null
+++ b/pkgs/games/freeorion/92455f9.patch
@@ -0,0 +1,19 @@
+diff -Naur GG/src/Font.cpp
+--- /GG/src/Font.cpp
++++ /GG/src/Font.cpp
+@@ -1586,8 +1586,13 @@
+     using boost::lexical_cast;
+     FT_UInt index = FT_Get_Char_Index(face, ch);
+     if (index) {
+-        if (FT_Load_Glyph(face, index, FT_LOAD_DEFAULT))
+-            ThrowBadGlyph("GG::Font::GetGlyphBitmap : Freetype could not load the glyph for character '%1%'", ch);
++        if (FT_Load_Glyph(face, index, FT_LOAD_DEFAULT)) {
++            // loading of a glpyh failed so we replace it with
++            // the 'Replacement Character' at codepoint 0xFFFD
++            FT_UInt tmp_index = FT_Get_Char_Index(face, 0xFFFD);
++            if (FT_Load_Glyph(face, tmp_index, FT_LOAD_DEFAULT))
++                ThrowBadGlyph("GG::Font::GetGlyphBitmap : Freetype could not load the glyph for character '%1%'", ch);
++        }
+ 
+         FT_GlyphSlot glyph = face->glyph;
+ 
diff --git a/pkgs/games/freeorion/default.nix b/pkgs/games/freeorion/default.nix
new file mode 100644
index 000000000000..a3b0a11e177f
--- /dev/null
+++ b/pkgs/games/freeorion/default.nix
@@ -0,0 +1,23 @@
+{ stdenv, fetchurl, cmake, boost, SDL2, python2, freetype, openal, libogg, libvorbis, zlib, libpng, libtiff, libjpeg, mesa, glew, doxygen }:
+
+stdenv.mkDerivation rec {
+  version = "0.4.5";
+  name = "freeorion-${version}";
+
+  src = fetchurl {
+    url = "https://github.com/freeorion/freeorion/releases/download/v0.4.5/FreeOrion_v0.4.5_2015-09-01.f203162_Source.tar.gz";
+    sha256 = "3b99b92eeac72bd059566dbabfab54368989ba83f72e769bc94eb8dd4fe414c0";
+  };
+
+  buildInputs = [ cmake boost SDL2 python2 freetype openal libogg libvorbis zlib libpng libtiff libjpeg mesa glew doxygen ];
+
+  # cherry pick for acceptable performance https://github.com/freeorion/freeorion/commit/92455f97c28055e296718230d2e3744eccd738ec
+  patches = [ ./92455f9.patch ];
+
+  meta = with stdenv.lib; {
+    description = "A free, open source, turn-based space empire and galactic conquest (4X) computer game";
+    homepage = "http://www.freeorion.org";
+    license = [ licenses.gpl2 licenses.cc-by-sa-30 ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f8a5bdb8605f..2dda51bd76c7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14686,6 +14686,8 @@ in
 
   freedink = callPackage ../games/freedink { };
 
+  freeorion = callPackage ../games/freeorion { };
+
   fsg = callPackage ../games/fsg {
     wxGTK = wxGTK28.override { unicode = false; };
   };
