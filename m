From: "rnhmjoj" <micheleguerinirocco@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arx-libertatis: 2016-02-02 -> 2016-07-27
Date: Wed, 27 Jul 2016 03:39:01 +0000
Message-ID: <17289.patch.428c2eff870c@nixpkgs.nixlore.dev>
In-Reply-To: <17289@nixpkgs.nixlore.dev>
References: <17289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17289/commits/428c2eff870c5a4ef68e594605275ad132caf776
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/arx-libertatis/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/games/arx-libertatis/default.nix b/pkgs/games/arx-libertatis/default.nix
index af4f6e2c7ec9..12f8efd7325a 100644
--- a/pkgs/games/arx-libertatis/default.nix
+++ b/pkgs/games/arx-libertatis/default.nix
@@ -1,20 +1,21 @@
 { stdenv, fetchgit, cmake, zlib, boost,
   openal, glm, freetype, mesa, glew, SDL2,
-  dejavu_fonts }:
+  dejavu_fonts, inkscape, optipng, imagemagick }:
 
 stdenv.mkDerivation rec {
   name = "arx-libertatis-${version}";
-  version = "2016-02-02";
+  version = "2016-07-27";
 
   src = fetchgit {
     url = "https://github.com/arx/ArxLibertatis";
-    rev = "205c6cda4d5ac10f3af4ea7bb89c2fc88dac7c9a";
-    sha256 = "0dy81pk4r94qq720kk6ynkjp2wr3z9hzm9h1x46nkkpn7fj8srrn";
+    rev = "e3aa6353f90886e7e9db2f4350ad9a232dd01c1e";
+    sha256 = "1hkkf0z607z8wxdikxq1ji120b3w7pxixq9qapdj1p54dzgbhgza";
   };
 
   buildInputs = [
     cmake zlib boost openal glm
-    freetype mesa glew SDL2
+    freetype mesa glew SDL2 inkscape
+    optipng imagemagick
   ];
 
   preConfigure = ''
