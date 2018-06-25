From: "Oyren" <m.scheuren@oyra.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/15] version added
Date: Mon, 25 Jun 2018 15:31:23 +0000
Message-ID: <42574.patch.fa660f5cc74d@nixpkgs.nixlore.dev>
In-Reply-To: <42574@nixpkgs.nixlore.dev>
References: <42574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42574/commits/fa660f5cc74d0668c910cf4c83cc3d55b3e260e6
X-GitHub-Login: oyren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/write_stylus/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/graphics/write_stylus/default.nix b/pkgs/applications/graphics/write_stylus/default.nix
index c180997858a7..10bf3880b972 100644
--- a/pkgs/applications/graphics/write_stylus/default.nix
+++ b/pkgs/applications/graphics/write_stylus/default.nix
@@ -1,6 +1,7 @@
 { stdenv, lib, qt5, makeWrapper, fetchurl, makeDesktopItem }:
 stdenv.mkDerivation rec {
-  name = "write_stylus";
+  name = "write_stylus-${version}";
+  version = "209";
 
   desktopItem = makeDesktopItem {
     name = "Write";
@@ -12,7 +13,7 @@ stdenv.mkDerivation rec {
   };
 
   src = fetchurl {
-    url = "http://www.styluslabs.com/write/write209.tar.gz";
+    url = "http://www.styluslabs.com/write/write${version}.tar.gz";
     sha256 = "1p6glp4vdpwl8hmhypayc4cvs3j9jfmjfhhrgqm2xkgl5bfbv2qd";
   };
   sourceRoot = ".";
