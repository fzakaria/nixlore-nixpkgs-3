From: "Zef Hemel" <zef@zef.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Upgraded Redis version
Date: Mon, 27 May 2013 09:29:10 +0000
Message-ID: <564.patch.8ca0c0585940@nixpkgs.nixlore.dev>
In-Reply-To: <564@nixpkgs.nixlore.dev>
References: <564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564/commits/8ca0c05859401e9859c3039af4f9051fa273bf25
X-GitHub-Login: zefhemel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nosql/redis/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/nosql/redis/default.nix b/pkgs/servers/nosql/redis/default.nix
index 1992164b3d1c..777fb31ac971 100644
--- a/pkgs/servers/nosql/redis/default.nix
+++ b/pkgs/servers/nosql/redis/default.nix
@@ -1,11 +1,11 @@
 { stdenv, fetchurl }:
 
 stdenv.mkDerivation rec {
-  name = "redis-2.6.9";
+  name = "redis-2.6.13";
 
   src = fetchurl {
     url = "http://redis.googlecode.com/files/${name}.tar.gz";
-    sha256 = "12bl3inq7xr2lqlqbxjxa3v9s5v7xn2pxlbm72ivxbiq43zpx5jd";
+    sha256 = "0j79a5vmdy0c1df89ymqk37kz8q2iqlzg81qwnz0djjqdiikk51v";
   };
 
   makeFlags = "PREFIX=$(out)";
@@ -16,7 +16,6 @@ stdenv.mkDerivation rec {
     homepage = http://redis.io;
     description = "An open source, advanced key-value store";
     license = "BSD";
-
     platforms = stdenv.lib.platforms.unix;
   };
 }
