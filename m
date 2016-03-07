From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] gnubg: fix darwin builds
Date: Mon, 07 Mar 2016 03:00:28 +0000
Message-ID: <13727.patch.a3edf4732783@nixpkgs.nixlore.dev>
In-Reply-To: <13727@nixpkgs.nixlore.dev>
References: <13727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13727/commits/a3edf473278354262cacadd9cf4ffad3202175bf
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/gnubg/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/gnubg/default.nix b/pkgs/games/gnubg/default.nix
index 80cc77632665..ff60e85241b5 100644
--- a/pkgs/games/gnubg/default.nix
+++ b/pkgs/games/gnubg/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, pkgconfig, glib, python, gtk2 }:
+{ stdenv, fetchurl, pkgconfig, glib, python, gtk2, libintlOrEmpty }:
 
 let version = "1.04.000"; in
 stdenv.mkDerivation {
@@ -9,7 +9,10 @@ stdenv.mkDerivation {
     sha256 = "0gsfl6qbj529d1jg3bkyj9m7bvb566wd7pq5fslgg5yn6c6rbjk6";
   };
 
-  buildInputs = [ pkgconfig python glib gtk2 ];
+  NIX_LDFLAGS = stdenv.lib.optionalString stdenv.isDarwin "-lintl";
+
+  buildInputs = [ pkgconfig python glib gtk2 ]
+    ++ libintlOrEmpty;
 
   configureFlags = [ "--with-gtk" "--with--board3d" ];
 
@@ -18,6 +21,6 @@ stdenv.mkDerivation {
       homepage = http://www.gnubg.org/;
       license = licenses.gpl3;
       maintainers = [ maintainers.ehmry ];
-      platforms = platforms.linux;
+      platforms = platforms.linux ++ platforms.darwin;
     };
 }
