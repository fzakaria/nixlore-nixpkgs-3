From: "xd1le" <elisp.vim@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cairo: 1.14.10 -> 1.15.8
Date: Sat, 16 Sep 2017 07:50:35 +0000
Message-ID: <29458.patch.522f97b0f2ee@nixpkgs.nixlore.dev>
In-Reply-To: <29458@nixpkgs.nixlore.dev>
References: <29458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29458/commits/522f97b0f2ee7c165ca2426b15e3107740e47f26
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/cairo/default.nix | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/cairo/default.nix b/pkgs/development/libraries/cairo/default.nix
index 7c0e36d40689..7aa8baf459d8 100644
--- a/pkgs/development/libraries/cairo/default.nix
+++ b/pkgs/development/libraries/cairo/default.nix
@@ -1,5 +1,5 @@
-{ stdenv, fetchurl, fetchFromGitHub, fetchpatch, pkgconfig, libiconv
-, libintlOrEmpty, expat, zlib, libpng, pixman, fontconfig, freetype, xorg
+{ stdenv, fetchgit, fetchpatch, pkgconfig, libiconv, libintlOrEmpty, expat
+, zlib, libpng, pixman, fontconfig, freetype, xorg
 , gobjectSupport ? true, glib
 , xcbSupport ? true # no longer experimental since 1.12
 , glSupport ? true, mesa_noglu ? null # mesa is no longer a big dependency
@@ -12,11 +12,14 @@ assert glSupport -> mesa_noglu != null;
 let inherit (stdenv.lib) optional optionals; in
 
 stdenv.mkDerivation rec {
-  name = "cairo-1.14.10";
-
-  src = fetchurl {
-    url = "http://cairographics.org/releases/${name}.tar.xz";
-    sha256 = "02banr0wxckq62nbhc3mqidfdh2q956i2r7w2hd9bjgjb238g1vy";
+  pname = "cairo";
+  version = "1.15.8";
+  name = "${pname}-${version}";
+
+  src = fetchgit {
+    url = "https://anongit.freedesktop.org/git/${pname}";
+    rev = version;
+    sha256 = "0fi68c72b2vi7f07mflikn8dga622492rhlv5sx500glsn1svy1j";
   };
 
   patches = [
@@ -100,6 +103,8 @@ stdenv.mkDerivation rec {
 
     license = with licenses; [ lgpl2Plus mpl10 ];
 
+    maintainers = with maintainers; [ vyp ];
+
     platforms = platforms.all;
   };
 }
