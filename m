From: "Russell O'Connor" <roconnor@theorem.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add optional third party support for fullWebDAV.
Date: Sun, 05 May 2013 19:36:33 +0000
Message-ID: <503.patch.9808445598b5@nixpkgs.nixlore.dev>
In-Reply-To: <503@nixpkgs.nixlore.dev>
References: <503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503/commits/9808445598b526fda586283255b0fcee06605adf
X-GitHub-Login: roconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This follows the directions fom http://wiki.nginx.org/HttpDavModule.
---
 pkgs/servers/http/nginx/default.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/http/nginx/default.nix b/pkgs/servers/http/nginx/default.nix
index 5c0b1c2d7233..147a23522464 100644
--- a/pkgs/servers/http/nginx/default.nix
+++ b/pkgs/servers/http/nginx/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, openssl, zlib, pcre, libxml2, libxslt }:
+{ stdenv, fetchurl, fetchgit, openssl, zlib, pcre, libxml2, libxslt, expat, fullWebDAV ? false }:
 
 stdenv.mkDerivation rec {
   name = "nginx-1.2.4";
@@ -8,7 +8,13 @@ stdenv.mkDerivation rec {
     sha256 = "0hvcv4lgfcrsl40azkd3rxhf73l05jzzgflclpkdvjd95xgw51y5";
   };
 
-  buildInputs = [ openssl zlib pcre libxml2 libxslt ];
+  dav-ext = fetchgit {
+    url = git://github.com/arut/nginx-dav-ext-module.git;
+    rev = "54cebc1f21fc13391aae692c6cce672fa7986f9d";
+    sha256 = "1dvpq1fg5rslnl05z8jc39sgnvh3akam9qxfl033akpczq1bh8nq";
+  };
+
+  buildInputs = [ openssl zlib pcre libxml2 libxslt ] ++ stdenv.lib.optional fullWebDAV expat;
 
   configureFlags = [
     "--with-http_ssl_module"
@@ -19,7 +25,7 @@ stdenv.mkDerivation rec {
     "--with-http_secure_link_module"
     # Install destination problems
     # "--with-http_perl_module"
-  ];
+  ] ++ stdenv.lib.optional fullWebDAV "--add-module=${dav-ext}";
 
   preConfigure = ''
     export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -I${libxml2}/include/libxml2"
