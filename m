From: "Michael Gough" <innovative.engineer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] change install so bliss is detected by scipoptsuite
Date: Sun, 08 Jul 2018 03:35:43 +0000
Message-ID: <43170.patch.4e7dd7a36ac7@nixpkgs.nixlore.dev>
In-Reply-To: <43170@nixpkgs.nixlore.dev>
References: <43170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43170/commits/4e7dd7a36ac7a558a2e2743381360d21ff669ad0
X-GitHub-Login: fragamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/bliss/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/math/bliss/default.nix b/pkgs/applications/science/math/bliss/default.nix
index b96aa60da686..dc1e1a7c6301 100644
--- a/pkgs/applications/science/math/bliss/default.nix
+++ b/pkgs/applications/science/math/bliss/default.nix
@@ -21,11 +21,12 @@ stdenv.mkDerivation rec {
   '';
 
   installPhase = ''
-    mkdir -p $out/bin $out/share/doc/bliss $out/lib $out/include
+    mkdir -p $out/bin $out/share/doc/bliss $out/lib $out/include/bliss
     mv bliss $out/bin 
     mv html/* COPYING* $out/share/doc/bliss
     mv *.a $out/lib
-    mv *.h *.hh $out/include
+    mv *.h *.hh $out/include/bliss
+    export BLISS_DIR=$out
   '';
 
   meta = with stdenv.lib; {
