From: "Cedric Cellier" <rixed@happyleptic.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lacaml: Use propagatedBuildInputs for stublibs
Date: Wed, 27 Mar 2019 17:53:49 +0000
Message-ID: <58449.patch.de40fe7c59fb@nixpkgs.nixlore.dev>
In-Reply-To: <58449@nixpkgs.nixlore.dev>
References: <58449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58449/commits/de40fe7c59fb97273f9df6b31f5314604e7bd5a4
X-GitHub-Login: rixed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This frees the packages depending on lacaml to have to repeat this.
---
 pkgs/development/ocaml-modules/lacaml/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/lacaml/default.nix b/pkgs/development/ocaml-modules/lacaml/default.nix
index b316540e3d05..e0730f6cdcec 100644
--- a/pkgs/development/ocaml-modules/lacaml/default.nix
+++ b/pkgs/development/ocaml-modules/lacaml/default.nix
@@ -13,8 +13,8 @@ stdenv.mkDerivation rec {
     sha256 = "1aflg07cc9ak9mg1cr0qr368c9s141glwlarl5nhalf6hhq7ibcb";
   };
 
-  buildInputs =
-    [ ocaml findlib dune base stdio liblapack blas ] ++
+  buildInputs = [ ocaml findlib dune base stdio ];
+  propagatedBuildInputs = [ liblapack blas ] ++
     stdenv.lib.optionals stdenv.isDarwin
       [ darwin.apple_sdk.frameworks.Accelerate ];
 
