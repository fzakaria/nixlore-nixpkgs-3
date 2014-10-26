From: "Charles Strahan" <charles.c.strahan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/71] update fixes
Date: Sun, 26 Oct 2014 20:11:26 +0000
Message-ID: <4677.patch.d5b3a6d50828@nixpkgs.nixlore.dev>
In-Reply-To: <4677@nixpkgs.nixlore.dev>
References: <4677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4677/commits/d5b3a6d50828a984ef71a2f43457625cf2310af0
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/ruby/fixes.nix | 32 +++++++++++++++++---
 1 file changed, 27 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/interpreters/ruby/fixes.nix b/pkgs/development/interpreters/ruby/fixes.nix
index 6457e7133874..5a2b105adce9 100644
--- a/pkgs/development/interpreters/ruby/fixes.nix
+++ b/pkgs/development/interpreters/ruby/fixes.nix
@@ -18,7 +18,7 @@
 # (to make gems behave if necessary).
 
 { lib, fetchurl, writeScript, ruby, libxml2, libxslt, python, stdenv, which
-, postgresql, v8_3_16_14, clang }:
+, libiconv, postgresql, v8_3_16_14, clang }:
 
 let
   v8 = v8_3_16_14;
@@ -27,7 +27,7 @@ in
 
 {
   bundler = attrs: {
-    dontPatchShebangs = 1;
+    dontPatchShebangs = true;
   };
 
   libv8 = attrs: {
@@ -37,10 +37,32 @@ in
 
   nokogiri = attrs: {
     buildFlags = [
-      "--with-xml2-dir=${libxml2}"
-      "--with-xml2-include=${libxml2}/include/libxml2"
-      "--with-xslt-dir=${libxslt}"
       "--use-system-libraries"
+      "--with-zlib-dir=${zlib}"
+      "--with-xml2-lib=${libxml2}/lib"
+      "--with-xml2-include=${libxml2}/include/libxml2"
+      "--with-xslt-lib=${libxslt}/lib"
+      "--with-xslt-include=${libxslt}/include"
+      "--with-exslt-lib=${libxslt}/lib"
+      "--with-exslt-include=${libxslt}/include"
+      "--with-iconv-dir=${libiconv}"
+    ];
+  };
+
+  pg = attrs: {
+    buildFlags = [
+      "--with-pg-config=${postgresql}/bin/pg_config"
+    ];
+  };
+
+  rmagick = attrs: {
+    buildInputs = [ imagemagick pkgconfig ];
+  };
+
+  sqlite3 = attrs: {
+    buildFlags = [
+      "--with-sqlite3-include=${sqlite}/include"
+      "--with-sqlite3-lib=${sqlite}/lib"
     ];
   };
 
