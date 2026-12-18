From: "Wolfgang Meier" <womeier@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] rocqPackages.CertiRocq: use rocq-core for Dune packages
Date: Fri, 18 Dec 2026 10:28:05 +0000
Message-ID: <604141.patch.01d77c5a1226@nixpkgs.nixlore.dev>
In-Reply-To: <604141@nixpkgs.nixlore.dev>
References: <604141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604141/commits/01d77c5a12267c0d7b885798e78cdd9923a49a20
X-GitHub-Login: womeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218102805.SnQytiZ6woJaQOAY7BowuXkA7AAwVy-aweSr5ryWiM8@z>

---
 pkgs/development/rocq-modules/CertiRocq/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/rocq-modules/CertiRocq/default.nix b/pkgs/development/rocq-modules/CertiRocq/default.nix
index 5ff0c7093ac6..8316fb22a5f9 100644
--- a/pkgs/development/rocq-modules/CertiRocq/default.nix
+++ b/pkgs/development/rocq-modules/CertiRocq/default.nix
@@ -1,8 +1,8 @@
 {
   lib,
   callPackage,
-  mkCoqDerivation,
-  coq,
+  mkRocqDerivation,
+  rocq-core,
   clang,
   gmp,
   compcert,
@@ -26,7 +26,7 @@ let
     in
     lib.switch
       [
-        coq.coq-version
+        rocq-core.rocq-version
         compcert.version
         wasmcert.version
       ]
@@ -45,7 +45,7 @@ let
 
   mkPackage =
     pname: description: args:
-    mkCoqDerivation (
+    mkRocqDerivation (
       {
         inherit pname version defaultVersion;
         owner = "CertiRocq";
@@ -113,8 +113,8 @@ let
       compiler
       checker
     ];
-    buildInputs = [ coq.ocamlPackages.cmdliner ];
-    # The executable has no coq/user-contrib tree for mkCoqDerivation to relocate.
+    buildInputs = [ rocq-core.ocamlPackages.cmdliner ];
+    # The executable has no coq/user-contrib tree for mkRocqDerivation to relocate.
     installPhase = ''
       runHook preInstall
       dune install --prefix=$out --libdir "$OCAMLFIND_DESTDIR" rocq-certirocq-cli
