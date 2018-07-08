From: "Jeff Ames" <jeff@anjefu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add license to cpdf
Date: Sun, 08 Jul 2018 20:26:11 +0000
Message-ID: <43229.patch.35e8ffed0879@nixpkgs.nixlore.dev>
In-Reply-To: <43229@nixpkgs.nixlore.dev>
References: <43229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43229/commits/35e8ffed0879afb5f84e17fae0d86a156e7489b7
X-GitHub-Login: anjefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/cpdf/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/cpdf/default.nix b/pkgs/development/ocaml-modules/cpdf/default.nix
index dc6cf491eb44..bcbb96c2c0cb 100644
--- a/pkgs/development/ocaml-modules/cpdf/default.nix
+++ b/pkgs/development/ocaml-modules/cpdf/default.nix
@@ -24,10 +24,11 @@ stdenv.mkDerivation {
     cp cpdfmanual.pdf $out/share/doc/cpdf/
   '';
 
-  meta = {
+  meta = with stdenv.lib; {
     homepage = https://www.coherentpdf.com/;
     platforms = ocaml.meta.platforms or [];
     description = "PDF Command Line Tools";
-    maintainers = with stdenv.lib.maintainers; [ vbgl ];
+    license = licenses.unfree;
+    maintainers = [ maintainers.vbgl ];
   };
 }
