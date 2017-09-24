From: "Miguel de la Cruz" <miguel@mcrx.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gpac: 0.5.0 -> 0.7.1
Date: Sun, 24 Sep 2017 17:03:36 +0000
Message-ID: <29745.patch.4994e3f2c27d@nixpkgs.nixlore.dev>
In-Reply-To: <29745@nixpkgs.nixlore.dev>
References: <29745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29745/commits/4994e3f2c27df62c1f7f8f2fd7834ec5d282c341
X-GitHub-Login: mgdelacroix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                      |  1 +
 pkgs/applications/video/gpac/default.nix | 21 +++++++++++++--------
 2 files changed, 14 insertions(+), 8 deletions(-)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index ec0d49dd35da..6253197fd1f1 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -370,6 +370,7 @@
   meditans = "Carlo Nucera <meditans@gmail.com>";
   meisternu = "Matt Miemiec <meister@krutt.org>";
   metabar = "Celine Mercier <softs@metabarcoding.org>";
+  mgdelacroix = "Miguel de la Cruz <mgdelacroix@gmail.com>";
   mguentner = "Maximilian Güntner <code@klandest.in>";
   mic92 = "Jörg Thalheim <joerg@thalheim.io>";
   michaelpj = "Michael Peyton Jones <michaelpj@gmail.com>";
diff --git a/pkgs/applications/video/gpac/default.nix b/pkgs/applications/video/gpac/default.nix
index 927842916a15..c3f949ae5b7d 100644
--- a/pkgs/applications/video/gpac/default.nix
+++ b/pkgs/applications/video/gpac/default.nix
@@ -1,12 +1,14 @@
-{ stdenv, fetchsvn, pkgconfig, zlib }:
+{ stdenv, fetchFromGitHub, pkgconfig, zlib }:
 
 stdenv.mkDerivation rec {
-  name = "gpac-0.5.0-svn";
+  version = "0.7.1";
+  name = "gpac-${version}";
 
-  src = fetchsvn {
-    url = "http://svn.code.sf.net/p/gpac/code/trunk/gpac";
-    rev = "4749";
-    sha256 = "0y38pmp64a2l70y1yby90qzxfzx8y7r0cdmgjxzw86jh6si5ndhp";
+  src = fetchFromGitHub {
+    owner = "gpac";
+    repo = "gpac";
+    rev = "v${version}";
+    sha256 = "197c5968p5bzvk0ga347fwgkqh4j1v3z65wlx65c5m9gwfxz2k2q";
   };
 
   # this is the bare minimum configuration, as I'm only interested in MP4Box
@@ -27,10 +29,13 @@ stdenv.mkDerivation rec {
       A multimedia packager, called MP4Box,
       And some server tools included in MP4Box and MP42TS applications.
     '';
-    homepage = http://gpac.wp.mines-telecom.fr;
+    homepage = https://gpac.wp.imt.fr;
     license = stdenv.lib.licenses.lgpl21;
 
-    maintainers = [ stdenv.lib.maintainers.bluescreen303 ];
+    maintainers = [
+      stdenv.lib.maintainers.bluescreen303
+      stdenv.lib.maintainers.mgdelacroix
+    ];
     platforms = stdenv.lib.platforms.linux;
   };
 }
