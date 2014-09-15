From: "wyvie" <elijahrum@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] Fixed package version, added makeWrapper and dep to luafs module
Date: Mon, 15 Sep 2014 13:43:00 +0000
Message-ID: <4095.patch.cf0e9eb13490@nixpkgs.nixlore.dev>
In-Reply-To: <4095@nixpkgs.nixlore.dev>
References: <4095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4095/commits/cf0e9eb134909c55651d829df6ab5a7da9e3d920
X-GitHub-Login: alicerum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/mudlet/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/games/mudlet/default.nix b/pkgs/games/mudlet/default.nix
index 472cc713f704..90ac5b7cfce3 100644
--- a/pkgs/games/mudlet/default.nix
+++ b/pkgs/games/mudlet/default.nix
@@ -1,15 +1,15 @@
-{ fetchurl, pkgs, stdenv, qt5, yajl, libzip, hunspell, lua5_1, boost }:
+{ fetchurl, pkgs, stdenv, makeWrapper, qt5, yajl, libzip, hunspell, lua5_1, boost, lua5_filesystem }:
 
 stdenv.mkDerivation rec {
   name = "mudlet-${version}";
-  version = "3.1";
+  version = "3.0";
 
   src = fetchurl {
     url = "https://github.com/Mudlet/Mudlet/archive/6bc55dde0499cffab48b0021f27dcff1d57b0b66.zip";
     sha256 = "c7b9a383d2cf393da730ce07ac8f06478eaec1fdf730054e837e58c598222d38";
   };
 
-  buildInputs = [ pkgs.unzip qt5 lua5_1 hunspell libzip yajl boost ];
+  buildInputs = [ pkgs.unzip qt5 lua5_1 hunspell libzip yajl boost makeWrapper lua5_filesystem ];
 
   configurePhase = "cd src && qmake";
 
@@ -18,7 +18,10 @@ stdenv.mkDerivation rec {
     mkdir -pv $out/bin
     cp mudlet $out
     cp -r mudlet-lua $out
-    ln -s $out/mudlet $out/bin/mudlet
+
+    # ln -s $out/mudlet $out/bin/mudlet
+    makeWrapper $out/mudlet $out/bin/mudlet \
+      --set LUA_CPATH "${lua5_filesystem}/lib/lua/5.2/?.so"
   '';
 
   patches = [ ./libs.patch ];
