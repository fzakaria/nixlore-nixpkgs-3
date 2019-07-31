From: "Yurii Rashkovskii" <yrashk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] framac: 18.0 -> 19.0
Date: Wed, 31 Jul 2019 14:55:53 +0000
Message-ID: <65664.patch.23b8c8eeefcf@nixpkgs.nixlore.dev>
In-Reply-To: <65664@nixpkgs.nixlore.dev>
References: <65664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65664/commits/23b8c8eeefcfe607fc4473da5eb7d9cc9e010080
X-GitHub-Login: yrashk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/analysis/frama-c/default.nix  | 10 +++++-----
 pkgs/development/tools/analysis/frama-c/dynamic.diff | 12 ------------
 2 files changed, 5 insertions(+), 17 deletions(-)
 delete mode 100644 pkgs/development/tools/analysis/frama-c/dynamic.diff

diff --git a/pkgs/development/tools/analysis/frama-c/default.nix b/pkgs/development/tools/analysis/frama-c/default.nix
index 29a190220944..31dec25d8d1f 100644
--- a/pkgs/development/tools/analysis/frama-c/default.nix
+++ b/pkgs/development/tools/analysis/frama-c/default.nix
@@ -4,17 +4,17 @@
 
 let
   mkocamlpath = p: "${p}/lib/ocaml/${ocamlPackages.ocaml.version}/site-lib";
-  ocamlpath = "${mkocamlpath ocamlPackages.apron}:${mkocamlpath ocamlPackages.mlgmpidl}";
+  ocamlpath = "$OCAMLPATH:${mkocamlpath ocamlPackages.apron}:${mkocamlpath ocamlPackages.mlgmpidl}";
 in
 
 stdenv.mkDerivation rec {
   name    = "frama-c-${version}";
-  version = "18.0";
-  slang   = "Argon";
+  version = "19.0";
+  slang   = "Potassium";
 
   src = fetchurl {
     url    = "http://frama-c.com/download/frama-c-${version}-${slang}.tar.gz";
-    sha256 = "0a88k2mhafj7pz3dzgsqkrc9digkxpnvr9jqq9nbzwq8qr02bca2";
+    sha256 = "190n1n4k0xbycz25bn0d2gnfxd8w6scz3nlixl7w2k2jvpqlcs3n";
   };
 
   why2 = fetchurl {
@@ -27,6 +27,7 @@ stdenv.mkDerivation rec {
   buildInputs = with ocamlPackages; [
     ncurses ocaml findlib ltl2ba ocamlgraph
     lablgtk coq graphviz zarith why3 apron
+    yojson num menhir
   ];
 
 
@@ -56,7 +57,6 @@ stdenv.mkDerivation rec {
 
   # Enter frama-c directory before patching
   prePatch = ''cd frama*'';
-  patches = [ ./dynamic.diff ];
   postPatch = ''
     # strip absolute paths to /usr/bin
     for file in ./configure ./share/Makefile.common ./src/*/configure; do #*/
diff --git a/pkgs/development/tools/analysis/frama-c/dynamic.diff b/pkgs/development/tools/analysis/frama-c/dynamic.diff
deleted file mode 100644
index 737cad0cda4f..000000000000
--- a/pkgs/development/tools/analysis/frama-c/dynamic.diff
+++ /dev/null
@@ -1,12 +0,0 @@
---- a/src/kernel_services/plugin_entry_points/dynamic.ml	2016-05-30 16:15:22.000000000 +0200
-+++ b/src/kernel_services/plugin_entry_points/dynamic.ml	2016-10-13 18:25:31.000000000 +0200
-@@ -270,7 +270,8 @@
-   load_path :=
-     List.fold_right (add_dir ~user:true) path
-       (List.fold_right (add_dir ~user:false) Config.plugin_dir []);
--  let findlib_path = String.concat ":" !load_path in
-+  let findlib_path = String.concat ":" (!load_path @
-+    try [Sys.getenv "OCAMLPATH"] with Not_found -> []) in
-   Klog.debug ~dkey "setting findlib path to %s" findlib_path;
-   Findlib.init ~env_ocamlpath:findlib_path ()
- 
