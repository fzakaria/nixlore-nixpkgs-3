From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] utop: automatically populate the CAML_LD_LIBRARY_PATH env. variable
Date: Wed, 14 Feb 2018 22:00:35 +0000
Message-ID: <34981.patch.3639d5183e47@nixpkgs.nixlore.dev>
In-Reply-To: <34981@nixpkgs.nixlore.dev>
References: <34981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34981/commits/3639d5183e475a8cec2526fbe66f7a5666ee3838
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ocaml/utop/default.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/ocaml/utop/default.nix b/pkgs/development/tools/ocaml/utop/default.nix
index 404bf08e74ee..4e43f99577cf 100644
--- a/pkgs/development/tools/ocaml/utop/default.nix
+++ b/pkgs/development/tools/ocaml/utop/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, bash, ocaml, findlib, ocamlbuild, camlp4
+{ stdenv, fetchurl, writeText, bash, ocaml, findlib, ocamlbuild, camlp4
 , lambdaTerm, ocaml_lwt, camomile, zed, cppo, ppx_tools, makeWrapper
 }:
 
@@ -70,6 +70,16 @@ stdenv.mkDerivation rec {
    done
    '';
 
+  setupHook = writeText "setupHook.sh" ''
+    addOCamlLDPath () {
+        if test -d "''$1/lib/ocaml/${ocaml.version}/site-lib/stubslibs"; then
+            export CAML_LD_LIBRARY_PATH="''${CAML_LD_LIBRARY_PATH}''${CAML_LD_LIBRARY_PATH:+:}''$1/lib/ocaml/${ocaml.version}/site-lib/stubslibs"
+        fi
+    }
+
+    addEnvHooks "$targetOffset" addOCamlLDPath
+  '';
+
   meta = {
     description = "Universal toplevel for OCaml";
     longDescription = ''
