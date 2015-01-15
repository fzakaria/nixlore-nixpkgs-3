From: "Patrick Mahoney" <pat@polycrystal.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] skalibs: update to 2.2.0.0
Date: Thu, 15 Jan 2015 22:28:41 +0000
Message-ID: <5795.patch.cbd1b0ec1f5e@nixpkgs.nixlore.dev>
In-Reply-To: <5795@nixpkgs.nixlore.dev>
References: <5795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5795/commits/cbd1b0ec1f5e6252a225e18636afd62b2be7a9a9
X-GitHub-Login: pmahoney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/skalibs/default.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/skalibs/default.nix b/pkgs/development/libraries/skalibs/default.nix
index aaa7b3a3d260..67c1c74e6cfe 100644
--- a/pkgs/development/libraries/skalibs/default.nix
+++ b/pkgs/development/libraries/skalibs/default.nix
@@ -1,20 +1,23 @@
-{ stdenv, fetchurl }:
+{ stdenv, fetchgit }:
 
 let
 
-  version = "2.0.0.0";
+  version = "2.2.0.0";
 
 in stdenv.mkDerivation rec {
 
   name = "skalibs-${version}";
 
-  src = fetchurl {
-    url = "http://skarnet.org/software/skalibs/${name}.tar.gz";
-    sha256 = "0cz30wqg8fnkwjlacs4s3sjs3l34sa91xgci95fmb187zhiq693n";
+  src = fetchgit {
+    url = "git://git.skarnet.org/skalibs";
+    rev = "refs/tags/v${version}";
+    sha256 = "1ww45ygrws7h3p3p7y3blc5kzvvy5fmzb158ngfbdamf0pgc5vkn";
   };
 
   dontDisableStatic = true;
 
+  enableParallelBuilding = true;
+
   configureFlags = [
     "--enable-force-devr"       # assume /dev/random works
     "--libdir=\${prefix}/lib"
