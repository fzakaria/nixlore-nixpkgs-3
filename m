From: "Nick Hu" <me@nickhu.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] reason: use the whole ocamlPackages set as a variable
Date: Thu, 23 Apr 2020 03:05:00 +0000
Message-ID: <85841.patch.c7456d31cdac@nixpkgs.nixlore.dev>
In-Reply-To: <85841@nixpkgs.nixlore.dev>
References: <85841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85841/commits/c7456d31cdac75390daf4921fc6105f2ea30ed4c
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes it much easier to override the version of ocaml reason is
built against (`reason.override { ocamlPackages = ...; }` instead of
having to override `ocaml`, `findlib`, `dune`, etc.
---
 pkgs/development/compilers/reason/default.nix | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/compilers/reason/default.nix b/pkgs/development/compilers/reason/default.nix
index 5c452d692538..91e25b146c64 100644
--- a/pkgs/development/compilers/reason/default.nix
+++ b/pkgs/development/compilers/reason/default.nix
@@ -1,9 +1,7 @@
-{ stdenv, makeWrapper, fetchFromGitHub, ocaml, findlib, dune
-, fix, menhir, merlin-extend, ppx_tools_versioned, utop, cppo
-}:
+{ stdenv, makeWrapper, fetchFromGitHub, ocamlPackages }:
 
 stdenv.mkDerivation rec {
-  name = "ocaml${ocaml.version}-reason-${version}";
+  name = "ocaml${ocamlPackages.ocaml.version}-reason-${version}";
   version = "3.6.0";
 
   src = fetchFromGitHub {
@@ -15,17 +13,17 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ makeWrapper ];
 
-  propagatedBuildInputs = [ menhir merlin-extend ppx_tools_versioned ];
+  propagatedBuildInputs = with ocamlPackages; [ menhir merlin-extend ppx_tools_versioned ];
 
-  buildInputs = [ ocaml findlib dune cppo fix utop menhir ];
+  buildInputs = with ocamlPackages; [ ocaml findlib dune cppo fix utop menhir ];
 
   buildFlags = [ "build" ]; # do not "make tests" before reason lib is installed
 
-  inherit (dune) installPhase;
+  inherit (ocamlPackages.dune) installPhase;
 
   postInstall = ''
     wrapProgram $out/bin/rtop \
-      --prefix PATH : "${utop}/bin" \
+      --prefix PATH : "${ocamlPackages.utop}/bin" \
       --prefix CAML_LD_LIBRARY_PATH : "$CAML_LD_LIBRARY_PATH" \
       --prefix OCAMLPATH : "$OCAMLPATH:$OCAMLFIND_DESTDIR"
   '';
@@ -34,7 +32,7 @@ stdenv.mkDerivation rec {
     homepage = "https://reasonml.github.io/";
     description = "Facebook's friendly syntax to OCaml";
     license = licenses.mit;
-    inherit (ocaml.meta) platforms;
+    inherit (ocamlPackages.ocaml.meta) platforms;
     maintainers = [ maintainers.volth ];
   };
 }
