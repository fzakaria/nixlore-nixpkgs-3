From: "Patrick Mahoney" <pat@polycrystal.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] execline: update to 2.0.1.1
Date: Thu, 15 Jan 2015 22:28:42 +0000
Message-ID: <5795.patch.c2f822489c39@nixpkgs.nixlore.dev>
In-Reply-To: <5795@nixpkgs.nixlore.dev>
References: <5795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5795/commits/c2f822489c399b5beddc4d9fe7240ad2b84f1404
X-GitHub-Login: pmahoney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/execline/default.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/misc/execline/default.nix b/pkgs/tools/misc/execline/default.nix
index 961262334587..320115b4f2df 100644
--- a/pkgs/tools/misc/execline/default.nix
+++ b/pkgs/tools/misc/execline/default.nix
@@ -1,20 +1,23 @@
-{ stdenv, fetchurl, skalibs }:
+{ stdenv, fetchgit, skalibs }:
 
 let
 
-  version = "2.0.0.0";
+  version = "2.0.1.1";
 
 in stdenv.mkDerivation rec {
 
   name = "execline-${version}";
 
-  src = fetchurl {
-    url = "http://skarnet.org/software/execline/${name}.tar.gz";
-    sha256 = "1g5v6icxsf7p2ccj9iq85iikkm12xph65ri86ydakihv6al3jw71";
+  src = fetchgit {
+    url = "git://git.skarnet.org/execline";
+    rev = "refs/tags/v${version}";
+    sha256 = "06fn4fb8hp68pffgfc55l5raph3bk9v0gngbgxfyzkmwbb1gxhll";
   };
 
   dontDisableStatic = true;
 
+  enableParallelBuilding = true;
+
   configureFlags = [
     "--libdir=\${prefix}/lib"
     "--includedir=\${prefix}/include"
