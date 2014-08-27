From: "Danny Wilson" <danny@decube.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/28] Update HAProxy to 1.5-dev22
Date: Wed, 27 Aug 2014 14:48:48 +0000
Message-ID: <3816.patch.63303239ecde@nixpkgs.nixlore.dev>
In-Reply-To: <3816@nixpkgs.nixlore.dev>
References: <3816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3816/commits/63303239ecdee2a246c9c19537da28d354b85987
X-GitHub-Login: vizanto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change platform to unix. Works on Illumos.
---
 pkgs/tools/networking/haproxy/1.5.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/networking/haproxy/1.5.nix b/pkgs/tools/networking/haproxy/1.5.nix
index f968551ddf49..6c4fb3965fce 100644
--- a/pkgs/tools/networking/haproxy/1.5.nix
+++ b/pkgs/tools/networking/haproxy/1.5.nix
@@ -1,12 +1,12 @@
 { stdenv, pkgs, fetchurl, openssl }:
 
 stdenv.mkDerivation rec {
-  version = "1.5-dev21";
+  version = "1.5-dev22";
   name = "haproxy-${version}";
 
   src = fetchurl {
     url = "http://haproxy.1wt.eu/download/1.5/src/devel/${name}.tar.gz";
-    md5 = "c784f55537c8718ed024b2b725cd3770";
+    md5 = "980332c79ab0ffa908c77fafdf61b8cc";
   };
 
   buildInputs = [ openssl ];
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
     '';
     homepage = http://haproxy.1wt.eu;
     maintainers = [ stdenv.lib.maintainers.garbas ];
-    platforms = stdenv.lib.platforms.linux;
+    platforms = stdenv.lib.platforms.unix;
     license = [
        stdenv.lib.licenses.gpl2
        stdenv.lib.licenses.lgpl21
