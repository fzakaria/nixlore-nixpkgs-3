From: "Malcolm Matalka" <mmatalka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Add ability to override ocaml
Date: Tue, 17 Dec 2013 22:22:56 +0000
Message-ID: <1393.patch.f5fd28be08fb@nixpkgs.nixlore.dev>
In-Reply-To: <1393@nixpkgs.nixlore.dev>
References: <1393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1393/commits/f5fd28be08fbac0296103fe1f612cab0249a3312
X-GitHub-Login: orbitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ocaml/opam/1.1.nix | 4 ++--
 pkgs/top-level/all-packages.nix           | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/ocaml/opam/1.1.nix b/pkgs/development/tools/ocaml/opam/1.1.nix
index c4e315054e8d..9d16c6f1e819 100644
--- a/pkgs/development/tools/ocaml/opam/1.1.nix
+++ b/pkgs/development/tools/ocaml/opam/1.1.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchgit, fetchurl, ocaml_4_01_0, unzip, ncurses, curl }:
+{ stdenv, fetchgit, fetchurl, ocaml, unzip, ncurses, curl }:
 
 let
   srcs = {
@@ -35,7 +35,7 @@ in
 stdenv.mkDerivation rec {
   name = "opam-1.1.0";
 
-  buildInputs = [unzip curl ncurses ocaml_4_01_0];
+  buildInputs = [unzip curl ncurses ocaml];
 
   src = srcs.opam;
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a7d8f0316d06..e44148f4851d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3018,7 +3018,7 @@ let
     pycaml = callPackage ../development/ocaml-modules/pycaml { };
 
     opam_1_0_0 = callPackage ../development/tools/ocaml/opam/1.0.0.nix { };
-    opam_1_1 = callPackage ../development/tools/ocaml/opam/1.1.nix { };
+    opam_1_1 = callPackage ../development/tools/ocaml/opam/1.1.nix { ocaml = ocaml_4_01_0; };
     opam = opam_1_1;
   };
 
