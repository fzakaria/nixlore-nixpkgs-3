From: "Vincent Laporte" <vincent.laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] merlin: some cleaning of the derivation
Date: Sat, 05 Jul 2014 15:35:45 +0000
Message-ID: <3188.patch.81f258e7bfd5@nixpkgs.nixlore.dev>
In-Reply-To: <3188@nixpkgs.nixlore.dev>
References: <3188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3188/commits/81f258e7bfd5b65424fd25a10d1378600924960c
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ocaml/merlin/default.nix | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/tools/ocaml/merlin/default.nix b/pkgs/development/tools/ocaml/merlin/default.nix
index a5a06f37c9c1..c0882439f5c5 100644
--- a/pkgs/development/tools/ocaml/merlin/default.nix
+++ b/pkgs/development/tools/ocaml/merlin/default.nix
@@ -1,15 +1,10 @@
 {stdenv, fetchurl, ocaml, findlib, easy-format, biniou, yojson, menhir}:
-let
-  pname = "merlin";
-  version = "1.6";
-  webpage = "http://the-lambda-church.github.io/merlin/";
-in
 stdenv.mkDerivation {
 
-  name = "${pname}-${version}";
+  name = "merlin-1.6";
 
   src = fetchurl {
-    url = "https://github.com/the-lambda-church/${pname}/archive/v${version}.tar.gz";
+    url = "https://github.com/the-lambda-church/merlin/archive/v1.6.tar.gz";
     sha256 = "0wq75hgffaszazrhkl0nfjxgx8bvazi2sjannd8q64hvax8hxzcy";
   };
 
@@ -19,7 +14,7 @@ stdenv.mkDerivation {
 
   meta = {
     description = "An editor-independant tool to ease the developpement of programs in OCaml";
-    homepage = "${webpage}";
+    homepage = "http://the-lambda-church.github.io/merlin/";
     license = stdenv.lib.licenses.mit;
   };
 }
