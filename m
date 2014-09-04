From: "Matthew Brown" <matt@ederoyd.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Removed mysql dependency as it does not pick up the header files on Linux, even when specified explicitly in the config params.
Date: Thu, 04 Sep 2014 12:22:50 +0000
Message-ID: <3965.patch.82b4965b0833@nixpkgs.nixlore.dev>
In-Reply-To: <3965@nixpkgs.nixlore.dev>
References: <3965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3965/commits/82b4965b083383126c5a8653cc5031c6ecea72bb
X-GitHub-Login: ederoyd46
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/search/sphinxsearch/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/search/sphinxsearch/default.nix b/pkgs/servers/search/sphinxsearch/default.nix
index 1979da5b2c0c..a72240064f2f 100644
--- a/pkgs/servers/search/sphinxsearch/default.nix
+++ b/pkgs/servers/search/sphinxsearch/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, pkgconfig, mysql,
+{ stdenv, fetchurl, pkgconfig,
   version ? "2.1.9",
   mainSrc ? fetchurl {
     url = "http://sphinxsearch.com/files/sphinx-${version}-release.tar.gz";
@@ -12,11 +12,12 @@ stdenv.mkDerivation rec {
 
   configureFlags = [
     "--program-prefix=sphinxsearch-"
+    "--without-mysql"
+    "--enable-id64"
   ];
 
-  buildInputs = [ 
+  buildInputs = [
     pkgconfig
-    mysql
   ];
 
   meta = {
