From: "Travis Athougies" <travis@athougies.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Enable cross-compilation of lighttpd
Date: Fri, 23 Nov 2018 04:17:14 +0000
Message-ID: <50935.patch.90b063dd37f6@nixpkgs.nixlore.dev>
In-Reply-To: <50935@nixpkgs.nixlore.dev>
References: <50935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50935/commits/90b063dd37f645ec38d960f844c331719595185b
X-GitHub-Login: tathougies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/lighttpd/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/lighttpd/default.nix b/pkgs/servers/http/lighttpd/default.nix
index 9503fd14907c..41394d3bceab 100644
--- a/pkgs/servers/http/lighttpd/default.nix
+++ b/pkgs/servers/http/lighttpd/default.nix
@@ -3,6 +3,7 @@
 , enableMysql ? false, mysql ? null
 , enableLdap ? false, openldap ? null
 , enableWebDAV ? true, sqlite ? null, libuuid ? null
+, buildPackages
 , perl
 }:
 
@@ -24,7 +25,7 @@ stdenv.mkDerivation rec {
     patchShebangs tests
   '';
 
-  nativeBuildInputs = [ pkgconfig ];
+  depsBuildBuild = [ buildPackages.stdenv.cc buildPackages.pkgconfig ];
   buildInputs = [ pcre libxml2 zlib attr bzip2 which file openssl ]
              ++ stdenv.lib.optional enableMagnet lua5_1
              ++ stdenv.lib.optional enableMysql mysql.connector-c
@@ -32,7 +33,8 @@ stdenv.mkDerivation rec {
              ++ stdenv.lib.optional enableWebDAV sqlite
              ++ stdenv.lib.optional enableWebDAV libuuid;
 
-  configureFlags = [ "--with-openssl" ]
+  configureFlags = [ "--with-openssl"
+                     "--with-pcre=${pcre.dev}" ]
                 ++ stdenv.lib.optional enableMagnet "--with-lua"
                 ++ stdenv.lib.optional enableMysql "--with-mysql"
                 ++ stdenv.lib.optional enableLdap "--with-ldap"
