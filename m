From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 075/100] httpunit: fix build
Date: Sun, 27 Oct 2019 10:49:49 +0000
Message-ID: <72074.patch.7ca4297b3ebc@nixpkgs.nixlore.dev>
In-Reply-To: <72074@nixpkgs.nixlore.dev>
References: <72074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72074/commits/7ca4297b3ebcafc1ae6bb7de142440e3370876f3
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/java/httpunit/builder.sh  |  5 -----
 pkgs/development/libraries/java/httpunit/default.nix | 10 +++++++---
 2 files changed, 7 insertions(+), 8 deletions(-)
 delete mode 100755 pkgs/development/libraries/java/httpunit/builder.sh

diff --git a/pkgs/development/libraries/java/httpunit/builder.sh b/pkgs/development/libraries/java/httpunit/builder.sh
deleted file mode 100755
index 273850082958..000000000000
--- a/pkgs/development/libraries/java/httpunit/builder.sh
+++ /dev/null
@@ -1,5 +0,0 @@
-source $stdenv/setup
-
-$unzip/bin/unzip $src
-mkdir $out
-mv $name/* $out/
diff --git a/pkgs/development/libraries/java/httpunit/default.nix b/pkgs/development/libraries/java/httpunit/default.nix
index 500c575f73aa..a6c9cc476539 100644
--- a/pkgs/development/libraries/java/httpunit/default.nix
+++ b/pkgs/development/libraries/java/httpunit/default.nix
@@ -1,15 +1,19 @@
-{stdenv, fetchurl, unzip} :
+{ stdenv, fetchurl, unzip }:
 
 stdenv.mkDerivation {
   name = "httpunit-1.7";
-  builder = ./builder.sh;
 
   src = fetchurl {
     url = mirror://sourceforge/httpunit/httpunit-1.7.zip;
     sha256 = "09gnayqgizd8cjqayvdpkxrc69ipyxawc96aznfrgdhdiwv8l5zf";
   };
 
-  inherit unzip;
+  nativeBuildInputs = [ unzip ];
+
+  installPhase = ''
+    mkdir $out
+    cp -rv * $out/
+  '';
 
   meta = with stdenv.lib; {
     homepage = http://httpunit.sourceforge.net;
