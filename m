From: "vvs-" <vvs-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Issue #70076
Date: Sat, 01 Feb 2020 18:59:19 +0000
Message-ID: <79032.patch.fa3276f0cb59@nixpkgs.nixlore.dev>
In-Reply-To: <79032@nixpkgs.nixlore.dev>
References: <79032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79032/commits/fa3276f0cb59f66783fba509ef47831dd94c0411
X-GitHub-Login: vvs-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/search/sphinxsearch/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/search/sphinxsearch/default.nix b/pkgs/servers/search/sphinxsearch/default.nix
index 6241380ea0c6..4248955f12f4 100644
--- a/pkgs/servers/search/sphinxsearch/default.nix
+++ b/pkgs/servers/search/sphinxsearch/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, pkgconfig,
+{ stdenv, fetchurl, pkgconfig, expat, mariadb, zlib, openssl,
   version ? "2.2.11",
   mainSrc ? fetchurl {
     url = "http://sphinxsearch.com/files/sphinx-${version}-release.tar.gz";
@@ -13,12 +13,17 @@ stdenv.mkDerivation {
 
   configureFlags = [
     "--program-prefix=sphinxsearch-"
-    "--without-mysql"
+    "--with-mysql=${mariadb}/"
+    "--with-libexpat"
     "--enable-id64"
   ];
 
   nativeBuildInputs = [
-    pkgconfig
+    pkgconfig expat
+  ];
+
+  buildInputs = [
+    mariadb zlib openssl
   ];
 
   meta = {
