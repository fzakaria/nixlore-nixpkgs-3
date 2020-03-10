From: "Kye W. Shi" <kwshi@hmc.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update pkgs/development/ocaml-modules/jupyter/default.nix
Date: Tue, 10 Mar 2020 00:19:18 +0000
Message-ID: <82203.patch.bdd0db9f1724@nixpkgs.nixlore.dev>
In-Reply-To: <82203@nixpkgs.nixlore.dev>
References: <82203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82203/commits/bdd0db9f1724dd411ce93d1a97e3dfdc29abd8c0
X-GitHub-Login: kwshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ulrik Strid <ulrik.strid@outlook.com>
---
 .../ocaml-modules/jupyter/default.nix         | 68 +++++++++++--------
 1 file changed, 41 insertions(+), 27 deletions(-)

diff --git a/pkgs/development/ocaml-modules/jupyter/default.nix b/pkgs/development/ocaml-modules/jupyter/default.nix
index b210654929bc..e535f8d170bc 100644
--- a/pkgs/development/ocaml-modules/jupyter/default.nix
+++ b/pkgs/development/ocaml-modules/jupyter/default.nix
@@ -1,49 +1,62 @@
-{
-  lib,
-  fetchFromGitHub,
-  buildDunePackage,
-  base,
-  uuidm,
-  base64,
-  ocaml_lwt,
-  lwt_ppx,
-  logs,
-  stdint,
-  zmq,
-  zmq-lwt,
-  yojson,
-  ppx_deriving_yojson,
-  cryptokit,
-  opam,
+{ lib
+, fetchurl
+, buildDunePackage
+, cppo
+, base
+, uuidm
+, base64
+, lwt
+, lwt_ppx
+, logs
+, stdint
+, zmq
+, zmq-lwt
+, yojson
+, ppx_yojson_conv
+, ppx_deriving
+, cryptokit
+, opam
+, ounit2
+, ocp-indent
 }:
 
 buildDunePackage rec {
   pname = "jupyter";
-  version = "f886e34f3a456b2d1ed3990e30f3783d1fbf7b99";
+  version = "2.8.2";
 
-  minimumOCamlVersion = "4.04";
+  minimumOCamlVersion = "4.10";
+  duneVersion = "3";
 
-  src = fetchFromGitHub {
-    owner  = "akabe";
-    repo   = "ocaml-jupyter";
-    rev = version;
-    sha256 = "13x079g2fqqmz4hw64qxvy3jwmysg26lis9svmhvq14ydn65din1";
+  src = fetchurl {
+    url = "https://github.com/akabe/ocaml-jupyter/archive/refs/tags/v${version}.tar.gz";
+    sha256 = "sha256-npQcQyksrSknCHngqbORAqgwn2j3UFWFTVeixRiU+DQ=";
   };
 
+  nativeBuildInputs = [
+    cppo
+  ];
+
   buildInputs = [
     base
     uuidm
     base64
-    ocaml_lwt
+    lwt
     lwt_ppx
     logs
     stdint
     zmq
     zmq-lwt
     yojson
-    ppx_deriving_yojson
+    ppx_yojson_conv
+    ppx_deriving
     cryptokit
-    opam
+  ];
+
+  propagatedBuildInputs = [ opam ];
+
+  checkInputs = [
+    ounit2
+    ocp-indent
   ];
 
   meta = {
@@ -51,5 +64,6 @@ buildDunePackage rec {
     description = "An OCaml kernel for Jupyter (IPython) notebook";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ kwshi ];
+    mainProgram = "ocaml-jupyter-opam-genspec";
   };
 }
