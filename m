From: "Cyril Cohen" <cohen@crans.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Using buildDunePackage again
Date: Wed, 13 May 2020 01:37:16 +0000
Message-ID: <87711.patch.0778aec3e7f8@nixpkgs.nixlore.dev>
In-Reply-To: <87711@nixpkgs.nixlore.dev>
References: <87711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87711/commits/0778aec3e7f87ef66c14aae20e51974740c9378f
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/elpi/default.nix            | 41 +++----------------
 1 file changed, 5 insertions(+), 36 deletions(-)

diff --git a/pkgs/development/ocaml-modules/elpi/default.nix b/pkgs/development/ocaml-modules/elpi/default.nix
index d1c92ac0789d..9bf657783166 100644
--- a/pkgs/development/ocaml-modules/elpi/default.nix
+++ b/pkgs/development/ocaml-modules/elpi/default.nix
@@ -1,12 +1,9 @@
-{ stdenv, fetchzip, lib, sedutil, bash, fetchFromGitHub
-, dune_2, ocaml, findlib, opaline, camlp5
-, ppx_tools_versioned, ppxlib, ppx_deriving, re
-, ocaml-migrate-parsetree, ppxfind
+{ lib, fetchzip, buildDunePackage, camlp5
+, ppx_tools_versioned, ppx_deriving, re
 }:
 
-stdenv.mkDerivation rec {
+buildDunePackage rec {
   pname = "elpi";
-  name = "ocaml${ocaml.version}-${pname}-${version}";
   version = "1.11.2";
 
    src = fetchzip {
@@ -16,38 +13,10 @@ stdenv.mkDerivation rec {
 
   minimumOCamlVersion = "4.04";
 
-  buildInputs = [ ocaml dune_2 findlib sedutil ppx_tools_versioned ];
+  buildInputs = [ ppx_tools_versioned ];
 
   propagatedBuildInputs = [ camlp5 ppx_deriving re ];
 
-  SHELL="${bash}/bin/bash";
-
-  patchPhase = ''
-    sed -e "s/SHELL:=/SHELL?=/" -i Makefile
-  '';
-
-  buildPhase = ''
-    runHook preBuild
-    make build DUNE_OPTS="-p ${pname}" ''${enableParallelBuilding:+-j $NIX_BUILD_CORES}
-    runHook postBuild
-  '';
-
-  checkPhase = ''
-    runHook preCheck
-    make test DUNE_OPTS="-p ${pname}" ''${enableParallelBuilding:+-j $NIX_BUILD_CORES}
-    runHook postCheck
-  '';
-
-  preInstall = ''
-    make fix-elpi.install
-  '';
-
-  installPhase = ''
-    runHook preInstall
-    ${opaline}/bin/opaline -prefix $out -libdir $OCAMLFIND_DESTDIR
-    runHook postInstall
-  '';
-
   meta = {
     description = "Embeddable λProlog Interpreter";
     license = lib.licenses.lgpl21Plus;
@@ -55,5 +24,5 @@ stdenv.mkDerivation rec {
     inherit (src.meta) homepage;
   };
 
-  # useDune2 = true;
+  useDune2 = true;
 }
