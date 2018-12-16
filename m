From: "Amar1729" <amar.paul16@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] fixed withC conditionals, whitespace
Date: Sun, 16 Dec 2018 21:24:00 +0000
Message-ID: <52408.patch.aa8144f185d3@nixpkgs.nixlore.dev>
In-Reply-To: <52408@nixpkgs.nixlore.dev>
References: <52408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52408/commits/aa8144f185d36b2c9fa5bde0e57604b62fe8003d
X-GitHub-Login: Amar1729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/analysis/infer-deps/default.nix         |  8 ++++----
 pkgs/development/tools/analysis/infer/default.nix | 15 ++++++++-------
 2 files changed, 12 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/tools/analysis/infer-deps/default.nix b/pkgs/development/tools/analysis/infer-deps/default.nix
index c8ce70e6d007..bbc577b71e74 100644
--- a/pkgs/development/tools/analysis/infer-deps/default.nix
+++ b/pkgs/development/tools/analysis/infer-deps/default.nix
@@ -16,8 +16,8 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     autoconf
-	automake
-	gnum4
+    automake
+    gnum4
     ocaml
     opam_1_2
     perl
@@ -42,8 +42,8 @@ stdenv.mkDerivation rec {
     eval $(SHELL=bash opam config env --switch=$INFER_OPAM_SWITCH)
 
     # install infer deps
-	opam pin add -k git lock 'https://github.com/rgrinberg/opam-lock'
-	opam lock --install < ${opamlock}
+    opam pin add -k git lock 'https://github.com/rgrinberg/opam-lock'
+    opam lock --install < ${opamlock}
   ";
 
   meta = with stdenv.lib; {
diff --git a/pkgs/development/tools/analysis/infer/default.nix b/pkgs/development/tools/analysis/infer/default.nix
index 6924992f7fbf..5b0f9aa78bbc 100644
--- a/pkgs/development/tools/analysis/infer/default.nix
+++ b/pkgs/development/tools/analysis/infer/default.nix
@@ -17,6 +17,7 @@ stdenv.mkDerivation rec {
     sha256 = "1fzm5s0cwah6jk37rrb9dsrfd61f2ird3av0imspyi4qyp6pyrm6";
   };
 
+  # TODO - only fetch this is withC == true
   facebook-clang-plugins = fetchFromGitHub {
     owner = "facebook";
     repo = "facebook-clang-plugins";
@@ -38,7 +39,6 @@ stdenv.mkDerivation rec {
   buildInputs = [
     autoconf
     automake
-    facebook-clang
     gnum4
     infer-deps
     ocaml
@@ -51,9 +51,9 @@ stdenv.mkDerivation rec {
     zlib
   ]
   # infer will need recent gcc or clang to work properly on linux (custom clang depends on libs)
-  #++ stdenv.lib.optionals stdenv.isLinux [ gcc ]
-  ++ stdenv.lib.optionals withC [ cmake facebook-clang ]
-  ++ stdenv.lib.optionals withJava [ openjdk ]
+  #++ stdenv.lib.optionals stdenv.isLinux    [ gcc ]
+  ++ stdenv.lib.optionals withC             [ cmake facebook-clang ]
+  ++ stdenv.lib.optionals withJava          [ openjdk ]
   ;
 
   postUnpack = "
@@ -71,7 +71,7 @@ stdenv.mkDerivation rec {
     chmod -R u+w $OPAMROOT
 
     eval $(SHELL=bash opam config env --switch=$INFER_OPAM_SWITCH)
-
+  " + stdenv.lib.optionalString withC "
     # link facebook clang plugins and the custom clang itself (bit hacky)
     chmod u+w $src
     rm -rf $src/facebook-clang-plugins
@@ -89,8 +89,9 @@ stdenv.mkDerivation rec {
 
   preConfigure = "./autogen.sh";
 
-  configureFlags = [ "--with-fcp-clang" ]
-    ++ stdenv.lib.optionals (!withC) [ "--disable-c-analyzers" ]
+  configureFlags =
+       stdenv.lib.optionals withC       [ "--with-fcp-clang" ]
+    ++ stdenv.lib.optionals (!withC)    [ "--disable-c-analyzers" ]
     ++ stdenv.lib.optionals (!withJava) [ "--disable-java-analyzers" ]
   ;
 
