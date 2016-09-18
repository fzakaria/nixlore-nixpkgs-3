From: "AndersonTorres" <torres.anderson.85@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/18] tdelibs (tde): 14.0.3 -> 14.0.4
Date: Sun, 18 Sep 2016 02:15:46 +0000
Message-ID: <18715.patch.9c93a763c61b@nixpkgs.nixlore.dev>
In-Reply-To: <18715@nixpkgs.nixlore.dev>
References: <18715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18715/commits/9c93a763c61b7d9f0802623fb96d2444583ef953
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tde/R14/dependencies/tdelibs/default.nix  | 22 +++++++++++--------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/pkgs/desktops/tde/R14/dependencies/tdelibs/default.nix b/pkgs/desktops/tde/R14/dependencies/tdelibs/default.nix
index 4a61dd9980cc..dfedfba02599 100644
--- a/pkgs/desktops/tde/R14/dependencies/tdelibs/default.nix
+++ b/pkgs/desktops/tde/R14/dependencies/tdelibs/default.nix
@@ -6,16 +6,20 @@
 , file # libmagic
 , xorg, tde }:
 
-stdenv.mkDerivation rec{
+let baseName = "tdelibs"; in
+with stdenv.lib;
+stdenv.mkDerivation rec {
 
-  name = "tdelibs-${version}";
-  version = "${majorVer}.${minorVer}";
-  majorVer = "R14";
-  minorVer = "0.3";
+  name = "${baseName}-${version}";
+  srcName = "${baseName}-R${version}";
+  version = "${majorVer}.${minorVer}.${patchVer}";
+  majorVer = "14";
+  minorVer = "0";
+  patchVer = "4";
 
   src = fetchurl {
-    url = "mirror://tde/${version}/dependencies/${name}.tar.bz2";
-    sha256 = "18yxw4q87zm2wxxpmchals89iqj2ppkc1wjb0vd0pmwlblb7nygz";
+    url = "mirror://tde/R${version}/dependencies/${srcName}.tar.bz2";
+    sha256 = "1n8ifbfgly0cr254ksnvqfzrkrnhsl8qy0grjxsajaxiizfm3gzs";
   };
 
   patches = [ ./0001-fix-kdoctools-configurechecks.patch ];
@@ -23,8 +27,8 @@ stdenv.mkDerivation rec{
   nativeBuildInputs = [ pkgconfig cmake ];
 
   buildInputs =
-  [ aspell hspell jasper cups libxml2 libxslt libidn openexr
-    pcre libutempter file glib openssl libudev
+  [ aspell hspell jasper cups libxml2 libxslt libidn
+    openexr pcre libutempter file glib openssl libudev
     xorg.iceauth xorg.libXtst xorg.libXrandr xorg.libXcomposite
     tde.tqtinterface tde.arts tde.libart-lgpl tde.dbus-tqt ];
 
