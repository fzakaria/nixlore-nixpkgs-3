From: "Luka Blaskovic" <lblasc@tvbeat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] openresty: remove assert (is Linux), build on all platforms
Date: Sun, 04 Mar 2018 12:27:45 +0000
Message-ID: <36289.patch.6f9ccaed9b81@nixpkgs.nixlore.dev>
In-Reply-To: <36289@nixpkgs.nixlore.dev>
References: <36289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36289/commits/6f9ccaed9b817f982d837f3c513d4f3f8ca6a360
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/openresty/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/servers/http/openresty/default.nix b/pkgs/servers/http/openresty/default.nix
index 1c50b4f8d10b..70211179b275 100644
--- a/pkgs/servers/http/openresty/default.nix
+++ b/pkgs/servers/http/openresty/default.nix
@@ -1,8 +1,6 @@
 { stdenv, fetchurl, fetchgit, openssl, zlib, pcre, postgresql, libxml2, libxslt,
 gd, geoip, perl }:
 
-assert stdenv.isLinux;
-
 with stdenv.lib;
 
 stdenv.mkDerivation rec {
@@ -58,7 +56,7 @@ stdenv.mkDerivation rec {
     description = "A fast web application server built on Nginx";
     homepage    = http://openresty.org;
     license     = licenses.bsd2;
-    platforms   = platforms.linux;
+    platforms   = platforms.all;
     maintainers = with maintainers; [ thoughtpolice lblasc ];
   };
 }
