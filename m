From: "Matthew Brown" <matt@ederoyd.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Updated definition file as per comments from the collaborator
Date: Sun, 06 Jul 2014 14:47:47 +0000
Message-ID: <3195.patch.72df3f37e55a@nixpkgs.nixlore.dev>
In-Reply-To: <3195@nixpkgs.nixlore.dev>
References: <3195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3195/commits/72df3f37e55aa1e14733b03482c602114bf56dcd
X-GitHub-Login: ederoyd46
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/search/sphinxsearch/default.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/servers/search/sphinxsearch/default.nix b/pkgs/servers/search/sphinxsearch/default.nix
index 9264ae996098..27bbb91fb186 100644
--- a/pkgs/servers/search/sphinxsearch/default.nix
+++ b/pkgs/servers/search/sphinxsearch/default.nix
@@ -1,12 +1,10 @@
-{ stdenv, fetchurl, pkgconfig, mysql }:
-
-let
-  version = "2.1.9";
+{ stdenv, fetchurl, pkgconfig, mysql,
+  version = "2.1.9",
   mainSrc = fetchurl {
     url = "http://sphinxsearch.com/files/sphinx-${version}-release.tar.gz";
     sha256 = "00vwxf3zr0g1fq9mls1z2rd8nxw74b76pkl1j466lig1qc5am2b2";
-  };
-in
+  }
+}:
 
 stdenv.mkDerivation rec {
   name = "sphinxsearch-${version}";
@@ -22,7 +20,7 @@ stdenv.mkDerivation rec {
   ];
 
   meta = {
-    description = "Sphinx is an open source full text search server.";
+    description = "An open source full text search server";
     homepage    = http://sphinxsearch.com;
     license     = stdenv.lib.licenses.gpl2;
     platforms   = stdenv.lib.platforms.all;
