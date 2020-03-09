From: "Andy Tockman" <andy@tck.mn>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qxw: 20190909 -> 20200708
Date: Mon, 09 Mar 2020 19:32:22 +0000
Message-ID: <82175.patch.56cb90bddf1a@nixpkgs.nixlore.dev>
In-Reply-To: <82175@nixpkgs.nixlore.dev>
References: <82175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82175/commits/56cb90bddf1a06249a6a2b4e4cabcea0e65391ff
X-GitHub-Login: tckmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/qxw/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/editors/qxw/default.nix b/pkgs/applications/editors/qxw/default.nix
index 7c5b6408ceae..aed69e4f568b 100644
--- a/pkgs/applications/editors/qxw/default.nix
+++ b/pkgs/applications/editors/qxw/default.nix
@@ -1,12 +1,12 @@
 { stdenv, fetchurl, pkg-config, gtk2, pcre }:
 
-let version = "20190909"; in stdenv.mkDerivation {
-  inherit version;
+stdenv.mkDerivation rec {
   pname = "qxw";
+  version = "20200708";
 
   src = fetchurl {
     url = "https://www.quinapalus.com/qxw-${version}.tar.gz";
-    sha256 = "1w6f2c70lbdbi2dvh3rm463ai20fhfnnxf205kyyl46gz141kz48";
+    sha256 = "1si3ila7137c7x4mp3jv1q1mh3jp0p4khir1yz1rwy0mp3znwv7d";
   };
 
   nativeBuildInputs = [ pkg-config ];
@@ -23,9 +23,9 @@ let version = "20190909"; in stdenv.mkDerivation {
 
   meta = with stdenv.lib; {
     description = "A program to help create and publish crosswords";
-    homepage    = https://www.quinapalus.com/qxw.html;
-    license     = licenses.gpl2;
+    homepage = "https://www.quinapalus.com/qxw.html";
+    license = licenses.gpl2;
     maintainers = [ maintainers.tckmn ];
-    platforms   = platforms.linux;
+    platforms = platforms.linux;
   };
 }
