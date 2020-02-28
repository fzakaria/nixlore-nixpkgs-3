From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] ocamlPackages.ocaml_plugin: remove at 0.11.0
Date: Fri, 28 Feb 2020 20:37:18 +0000
Message-ID: <81321.patch.765e0c76fbd0@nixpkgs.nixlore.dev>
In-Reply-To: <81321@nixpkgs.nixlore.dev>
References: <81321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81321/commits/765e0c76fbd0ecbf76f2842632b01910e50c01e2
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package is broken with glibc ≥ 2.28

(cherry picked from commit 9095ca22bcf9049c62d8fba941a096a34decafb9)
---
 pkgs/development/ocaml-modules/janestreet/default.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/development/ocaml-modules/janestreet/default.nix b/pkgs/development/ocaml-modules/janestreet/default.nix
index a8fff893d5c9..d3aaed012431 100644
--- a/pkgs/development/ocaml-modules/janestreet/default.nix
+++ b/pkgs/development/ocaml-modules/janestreet/default.nix
@@ -565,14 +565,6 @@ rec {
     meta.description = "Helpers for incremental operations on map like data structures";
   };
 
-  ocaml_plugin = janePackage {
-    pname = "ocaml_plugin";
-    hash = "0fal5j59qkbksg6ak1ngn92pcgg3f9gwfaglpxb7l6bck20kaigp";
-    buildInputs = [ ocamlbuild ];
-    propagatedBuildInputs = [ async ];
-    meta.description = "Automatically build and dynlink ocaml source files";
-  };
-
   parsexp_io = janePackage {
     pname = "parsexp_io";
     hash = "0rhdl40jiirvv6fhgjk50n8wzs3jly5d8dyyyfgpjgl39mwkjjnb";
