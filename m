From: "Cyril Cohen" <cohen@crans.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] ocamlPackages.elpi: 1.10.2 -> 1.11.0
Date: Wed, 13 May 2020 01:37:15 +0000
Message-ID: <87711.patch.d604e5c0ffd4@nixpkgs.nixlore.dev>
In-Reply-To: <87711@nixpkgs.nixlore.dev>
References: <87711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87711/commits/d604e5c0ffd4982dc92dc91a3bafac9108ec4d49
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../coq-modules/coq-elpi/default.nix          |  9 +---
 .../coq-modules/hierarchy-builder/default.nix |  9 ++--
 .../ocaml-modules/elpi/default.nix            | 53 +++++++++++++++----
 3 files changed, 48 insertions(+), 23 deletions(-)

diff --git a/pkgs/development/coq-modules/coq-elpi/default.nix b/pkgs/development/coq-modules/coq-elpi/default.nix
index 0dd8817ab3f3..333b89d0fad8 100644
--- a/pkgs/development/coq-modules/coq-elpi/default.nix
+++ b/pkgs/development/coq-modules/coq-elpi/default.nix
@@ -1,15 +1,10 @@
 { stdenv, fetchFromGitHub, which, coq }:
 
 let params = {
-  "8.10" = rec {
-    version = "1.3.0";
-    rev = "v${version}";
-    sha256 = "1bbadh4qmsm0c5qw41apf4k8va6d44rpw294mc6pg556nmma87ra";
-  };
   "8.11" = rec {
-    version = "1.3.1";
+    version = "1.4.0";
     rev = "v${version}";
-    sha256 = "06dg0i1jay9anhx68jfki5qs2g481n3s4q3m124qniyadlx80bh3";
+    sha256 = "1pzmjgvvdwki59rfsha3c1ik4gii39j44ijyb9m9as1cyfpxx906";
   };
 };
   param = params.${coq.coq-version};
diff --git a/pkgs/development/coq-modules/hierarchy-builder/default.nix b/pkgs/development/coq-modules/hierarchy-builder/default.nix
index ee9c6cb75cff..78cf6304e5b7 100644
--- a/pkgs/development/coq-modules/hierarchy-builder/default.nix
+++ b/pkgs/development/coq-modules/hierarchy-builder/default.nix
@@ -2,15 +2,14 @@
 
 let
   versions = {
-      "0.9.0" =  {
-        rev = "v0.9.0";
-        sha256 = "1yss9f732r7bjaswgn46vd1rr3688ir0vz37wxkmy598xhrnd2ak";
+      "0.9.1+alpha1" =  {
+        rev = "d399d644ba7845dd6648e92b81b16f8ba77d597a";
+        sha256 = "0nbrbfpzv2cx9ik9v8hnfn5nk3mknj4308sq5pp3qsh81cfqzzry";
       };
   };
   version = x: versions.${x} // {version = x;};
   params = {
-   "8.10" = version "0.9.0";
-   "8.11" = version "0.9.0";
+   "8.11" = version "0.9.1+alpha1";
   };
   param = params.${coq.coq-version};
 in
diff --git a/pkgs/development/ocaml-modules/elpi/default.nix b/pkgs/development/ocaml-modules/elpi/default.nix
index 1c71f7fceb78..d1c92ac0789d 100644
--- a/pkgs/development/ocaml-modules/elpi/default.nix
+++ b/pkgs/development/ocaml-modules/elpi/default.nix
@@ -1,28 +1,59 @@
-{ lib, fetchFromGitHub, buildDunePackage, camlp5
-, ppx_tools_versioned, ppx_deriving, re
+{ stdenv, fetchzip, lib, sedutil, bash, fetchFromGitHub
+, dune_2, ocaml, findlib, opaline, camlp5
+, ppx_tools_versioned, ppxlib, ppx_deriving, re
+, ocaml-migrate-parsetree, ppxfind
 }:
 
-buildDunePackage rec {
+stdenv.mkDerivation rec {
   pname = "elpi";
-  version = "1.10.2";
+  name = "ocaml${ocaml.version}-${pname}-${version}";
+  version = "1.11.2";
 
-  src = fetchFromGitHub {
-    owner = "LPCIC";
-    repo = "elpi";
-    rev = "v${version}";
-    sha256 = "0w5z0pxyshqawq7w5rw3nqii49y88rizvwqf202pl11xqi14icsn";
-  };
+   src = fetchzip {
+     url = "https://github.com/LPCIC/elpi/releases/download/v${version}/elpi-v${version}.tbz";
+     sha256 = "15hamy9ifr05kczadwh3yj2gmr12a9z1jwppmp5yrns0vykjbj76";
+   };
 
   minimumOCamlVersion = "4.04";
 
-  buildInputs = [ ppx_tools_versioned ];
+  buildInputs = [ ocaml dune_2 findlib sedutil ppx_tools_versioned ];
 
   propagatedBuildInputs = [ camlp5 ppx_deriving re ];
 
+  SHELL="${bash}/bin/bash";
+
+  patchPhase = ''
+    sed -e "s/SHELL:=/SHELL?=/" -i Makefile
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+    make build DUNE_OPTS="-p ${pname}" ''${enableParallelBuilding:+-j $NIX_BUILD_CORES}
+    runHook postBuild
+  '';
+
+  checkPhase = ''
+    runHook preCheck
+    make test DUNE_OPTS="-p ${pname}" ''${enableParallelBuilding:+-j $NIX_BUILD_CORES}
+    runHook postCheck
+  '';
+
+  preInstall = ''
+    make fix-elpi.install
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    ${opaline}/bin/opaline -prefix $out -libdir $OCAMLFIND_DESTDIR
+    runHook postInstall
+  '';
+
   meta = {
     description = "Embeddable λProlog Interpreter";
     license = lib.licenses.lgpl21Plus;
     maintainers = [ lib.maintainers.vbgl ];
     inherit (src.meta) homepage;
   };
+
+  # useDune2 = true;
 }
