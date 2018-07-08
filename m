From: "Michael Gough" <innovative.engineer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] the dependent package can set the environment correctly
Date: Sun, 08 Jul 2018 03:35:44 +0000
Message-ID: <43170.patch.b5c8d07910b2@nixpkgs.nixlore.dev>
In-Reply-To: <43170@nixpkgs.nixlore.dev>
References: <43170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43170/commits/b5c8d07910b2becf1c6f54283e4db5227301b879
X-GitHub-Login: fragamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/bliss/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/science/math/bliss/default.nix b/pkgs/applications/science/math/bliss/default.nix
index dc1e1a7c6301..1b7a97360079 100644
--- a/pkgs/applications/science/math/bliss/default.nix
+++ b/pkgs/applications/science/math/bliss/default.nix
@@ -26,7 +26,6 @@ stdenv.mkDerivation rec {
     mv html/* COPYING* $out/share/doc/bliss
     mv *.a $out/lib
     mv *.h *.hh $out/include/bliss
-    export BLISS_DIR=$out
   '';
 
   meta = with stdenv.lib; {
