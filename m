From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libgdiplus: 2.10.9 -> 4.2
Date: Tue, 28 Feb 2017 20:43:40 +0000
Message-ID: <23295.patch.91c0815d24f0@nixpkgs.nixlore.dev>
In-Reply-To: <23295@nixpkgs.nixlore.dev>
References: <23295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23295/commits/91c0815d24f0fd39364a3a1b19a637c56d17a2a6
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libgdiplus/default.nix          | 35 +++++++------------
 1 file changed, 13 insertions(+), 22 deletions(-)

diff --git a/pkgs/development/libraries/libgdiplus/default.nix b/pkgs/development/libraries/libgdiplus/default.nix
index f84cc677d16d..edb780f1fdab 100644
--- a/pkgs/development/libraries/libgdiplus/default.nix
+++ b/pkgs/development/libraries/libgdiplus/default.nix
@@ -1,38 +1,29 @@
-{ stdenv, fetchurl, pkgconfig, glib, cairo, Carbon, fontconfig
+{ stdenv, lib, fetchurl, pkgconfig, glib, cairo, Carbon, fontconfig
 , libtiff, giflib, libungif, libjpeg, libpng, monoDLLFixer
 , libXrender, libexif }:
 
 stdenv.mkDerivation rec {
-  name = "libgdiplus-2.10.9";
+  name = "libgdiplus-${version}";
+  version = "4.2";
 
   src = fetchurl {
-    url = "http://download.mono-project.com/sources/libgdiplus/${name}.tar.bz2";
-    sha256 = "0klnbly2q0yx5p0l5z8da9lhqsjj9xqj06kdw2v7rnms4z1vdpkd";
+    url = "http://download.mono-project.com/sources/libgdiplus/${name}.tar.gz";
+    sha256 = "1syzpbny2gcvfca7cadqj33hdf30cclsf0cdil5wblagnjwbjcpk";
   };
 
-  NIX_LDFLAGS = "-lgif";
+  nativeBuildInputs = [ pkgconfig ];
 
-  patches =
-    [ (fetchurl {
-        url = "https://raw.github.com/MagicGroup/MagicSpecLib/master/libgdiplus/libgdiplus-2.10.1-libpng15.patch";
-        sha256 = "130r0jm065pjvbz5dkx96w37vj1wqc8fakmi2znribs14g0bl65f";
-      })
-      ./giflib.patch
-    ];
-
-  patchFlags = "-p0";
-
-  buildInputs =
-    [ pkgconfig glib cairo fontconfig libtiff giflib libungif
-      libjpeg libpng libXrender libexif
-    ]
-    ++ stdenv.lib.optional stdenv.isDarwin Carbon;
+  buildInputs = [ cairo libpng libexif libtiff giflib libjpeg ]
+    ++ lib.optional stdenv.isDarwin Carbon;
 
   postInstall = stdenv.lib.optionalString stdenv.isDarwin ''
     ln -s $out/lib/libgdiplus.0.dylib $out/lib/libgdiplus.so
   '';
 
-  meta = {
-    platforms = stdenv.lib.platforms.unix;
+  meta = with stdenv.lib; {
+    description = "Mono library that provides a GDI+-compatible API on non-Windows operating systems";
+    homepage = "http://www.mono-project.com/docs/gui/libgdiplus/";
+    platforms = platforms.unix;
+    license = licenses.mpl11;
   };
 }
