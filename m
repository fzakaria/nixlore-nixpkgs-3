From: "Vonfry" <mail@vonfry.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] fortune: 1.99.1 -> 2.6.2
Date: Mon, 04 Feb 2019 06:38:52 +0000
Message-ID: <55171.patch.d53373135384@nixpkgs.nixlore.dev>
In-Reply-To: <55171@nixpkgs.nixlore.dev>
References: <55171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55171/commits/d53373135384486a7e6c334514ab35897e6e6cd8
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/fortune/default.nix | 33 ++++++++++++++++++++---------
 1 file changed, 23 insertions(+), 10 deletions(-)

diff --git a/pkgs/tools/misc/fortune/default.nix b/pkgs/tools/misc/fortune/default.nix
index 8e9557335982..018b4efefa83 100644
--- a/pkgs/tools/misc/fortune/default.nix
+++ b/pkgs/tools/misc/fortune/default.nix
@@ -1,17 +1,31 @@
-{ stdenv, fetchurl, recode }:
+{ stdenv, fetchurl, cmake, recode, perl }:
 
+let srcs = {
+      fortune = fetchurl {
+        url = https://github.com/shlomif/fortune-mod/archive/fortune-mod-2.6.2.tar.gz;
+        sha256 = "89223bb649ea62b030527f181539182d6a17a1a43b0cc499a52732b839f7b691";
+      };
+      shlomifCommon = fetchurl {
+        url = https://bitbucket.org/shlomif/shlomif-cmake-modules/raw/default/shlomif-cmake-modules/Shlomif_Common.cmake;
+        sha256 = "62f188a9f1b7ab0e757eb0bc6540d9c0026d75edc7acc1c3cdf7438871d0a94f";
+      };
+    };
+in
 stdenv.mkDerivation {
-  name = "fortune-mod-1.99.1";
+  name = "fortune-mod-2.6.2";
 
-  src = fetchurl {
-    url = http://ftp.de.debian.org/debian/pool/main/f/fortune-mod/fortune-mod_1.99.1.orig.tar.gz;
-    sha256 = "1kpa2hgbglj5dbfasvl9wc1q3xpl91mqn3sfby46r4rwyzhswlgw";
-  };
+  src = srcs.fortune;
+
+  sourceRoot = "fortune-mod-fortune-mod-2.6.2/fortune-mod";
 
-  buildInputs = [ recode ];
+  buildInputs = [ cmake recode perl ];
 
   preConfigure = ''
-    sed -i "s|/usr/|$out/|" Makefile
+    cp ${srcs.shlomifCommon} cmake/Shlomif_Common.cmake
+  '';
+
+  configureScript = ''
+    cmake -DCMAKE_INSTALL_PREFIX=$out .
   '';
 
   preBuild = ''
@@ -19,8 +33,7 @@ stdenv.mkDerivation {
   '';
 
   postInstall = ''
-    mv $out/games/fortune $out/bin/fortune
-    rmdir $out/games
+    cp $out/games/fortune $out/bin/fortune
   '';
 
   meta = with stdenv.lib; {
