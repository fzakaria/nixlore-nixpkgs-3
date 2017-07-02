From: "zraexy" <zraexy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] redshift-plasma-applet: 1.0.17 -> 1.0.18
Date: Sun, 02 Jul 2017 08:33:03 +0000
Message-ID: <27035.patch.288b40830431@nixpkgs.nixlore.dev>
In-Reply-To: <27035@nixpkgs.nixlore.dev>
References: <27035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27035/commits/288b40830431721e302d0efa7988295032fad7a8
X-GitHub-Login: zraexy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/redshift-plasma-applet/default.nix         | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/misc/redshift-plasma-applet/default.nix b/pkgs/applications/misc/redshift-plasma-applet/default.nix
index fe09f7ff16ea..18e49176edc6 100644
--- a/pkgs/applications/misc/redshift-plasma-applet/default.nix
+++ b/pkgs/applications/misc/redshift-plasma-applet/default.nix
@@ -1,6 +1,6 @@
-{ stdenv, cmake, plasma-framework, redshift, fetchFromGitHub, }:
+{ stdenv, cmake, extra-cmake-modules, plasma-framework, redshift, fetchFromGitHub, }:
 
-let version = "1.0.17"; in
+let version = "1.0.18"; in
 
 stdenv.mkDerivation {
   name = "redshift-plasma-applet-${version}";
@@ -9,7 +9,7 @@ stdenv.mkDerivation {
     owner = "kotelnik";
     repo = "plasma-applet-redshift-control";
     rev = "v${version}";
-    sha256 = "1lp1rb7i6c18lrgqxsglbvyvzh71qbm591abrbhw675ii0ca9hgj";
+    sha256 = "122nnbafa596rxdxlfshxk45lzch8c9342bzj7kzrsjkjg0xr9pq";
   };
 
   patchPhase = ''
@@ -24,17 +24,18 @@ stdenv.mkDerivation {
                 "'${redshift}/bin/redshift -V'"
   '';
 
-  buildInputs = [
+  nativeBuildInputs = [
     cmake
-    plasma-framework
+    extra-cmake-modules
   ];
 
+  buildInputs = [ plasma-framework ];
 
   meta = with stdenv.lib; {
     description = "KDE Plasma 5 widget for controlling Redshift";
     homepage = https://github.com/kotelnik/plasma-applet-redshift-control;
     license = licenses.gpl2Plus;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ benley ];
+    maintainers = with maintainers; [ benley zraexy ];
   };
 }
