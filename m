From: "Jason \"Don\" O'Conal" <lovek323@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ginac: fix build on darwin
Date: Sun, 08 Sep 2013 00:00:56 +0000
Message-ID: <944.patch.0e646caade25@nixpkgs.nixlore.dev>
In-Reply-To: <944@nixpkgs.nixlore.dev>
References: <944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/944/commits/0e646caade250ed1482ed5134b7bf56edca8ce45
X-GitHub-Login: lovek323
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/ginac/default.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/science/math/ginac/default.nix b/pkgs/applications/science/math/ginac/default.nix
index 9bffc5548dd0..9ea43023d57c 100644
--- a/pkgs/applications/science/math/ginac/default.nix
+++ b/pkgs/applications/science/math/ginac/default.nix
@@ -1,24 +1,25 @@
-{ stdenv, fetchurl, cln, pkgconfig, readline }:
+{ stdenv, fetchurl, cln, pkgconfig, readline, gmp }:
 
 stdenv.mkDerivation rec {
   name = "ginac-1.6.2";
 
   src = fetchurl {
-    url = "${meta.homepage}/${name}.tar.bz2";
+    url    = "${meta.homepage}/${name}.tar.bz2";
     sha256 = "1pivcqqaf142l6vrj2azq6dxrcyzhag4za2dwicb4gsb09ax4d0g";
   };
 
   propagatedBuildInputs = [ cln ];
-  buildInputs = [ readline ];
+
+  buildInputs = [ readline ] ++ stdenv.lib.optional stdenv.isDarwin gmp;
 
   nativeBuildInputs = [ pkgconfig ];
 
   configureFlags = "--disable-rpath";
 
-  meta = {
+  meta = with stdenv.lib; {
     description = "GiNaC is Not a CAS";
-    homepage = http://www.ginac.de/;
-    platforms = stdenv.lib.platforms.all;
-    maintainers = [ stdenv.lib.maintainers.urkud ];
+    homepage    = http://www.ginac.de/;
+    maintainers = with maintainers; [ lovek323 urkud ];
+    platforms   = platforms.all;
   };
 }
