From: "Jules Aguillon" <juloo.dsi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] ocamlformat: add dependency on base
Date: Sun, 24 May 2020 18:19:26 +0000
Message-ID: <88799.patch.18706dd7ad42@nixpkgs.nixlore.dev>
In-Reply-To: <88799@nixpkgs.nixlore.dev>
References: <88799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88799/commits/18706dd7ad423600c0d2f2c44abf506cb6ecf450
X-GitHub-Login: Julow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OCamlformat always required Base.
This will be important in the future as Base may make breaking changes.
---
 pkgs/development/tools/ocaml/ocamlformat/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/ocaml/ocamlformat/default.nix b/pkgs/development/tools/ocaml/ocamlformat/default.nix
index 860f46c5c4d3..a2e4a9286cfa 100644
--- a/pkgs/development/tools/ocaml/ocamlformat/default.nix
+++ b/pkgs/development/tools/ocaml/ocamlformat/default.nix
@@ -32,6 +32,7 @@ let
     };
 
   post_0_11_buildInputs = [
+    base
     cmdliner
     fpath
     ocaml-migrate-parsetree
@@ -43,6 +44,7 @@ let
   ];
 
   post_0_14_buildInputs = [
+    base
     cmdliner
     fpath
     ocaml-migrate-parsetree
