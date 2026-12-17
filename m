From: "Lucas Ransan" <lucas@ransan.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] colibri2: 0.6 -> 0.7.1
Date: Thu, 17 Dec 2026 11:06:06 +0000
Message-ID: <603639.patch.b589f8e6ae6d@nixpkgs.nixlore.dev>
In-Reply-To: <603639@nixpkgs.nixlore.dev>
References: <603639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603639/commits/b589f8e6ae6dd94a7dfe15ae0404390b6d6639f8
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/colibri2/package.nix | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/co/colibri2/package.nix b/pkgs/by-name/co/colibri2/package.nix
index 7b98d07e4afe..ea3c909761dc 100644
--- a/pkgs/by-name/co/colibri2/package.nix
+++ b/pkgs/by-name/co/colibri2/package.nix
@@ -1,13 +1,9 @@
 {
   lib,
   fetchFromGitLab,
-  ocaml-ng,
+  ocamlPackages,
 }:
 
-let
-  ocamlPackages = ocaml-ng.ocamlPackages_4_14;
-
-in
 ocamlPackages.buildDunePackage (
   finalAttrs:
   let
@@ -18,8 +14,11 @@ ocamlPackages.buildDunePackage (
 
       propagatedBuildInputs = with ocamlPackages; [
         zarith
+        flint
       ];
 
+      doCheck = true;
+
       meta = finalAttrs.meta // {
         description = "A library of domains and propagators proved in Why3";
       };
@@ -28,16 +27,18 @@ ocamlPackages.buildDunePackage (
   in
   {
     pname = "colibri2";
-    version = "0.6";
+    version = "0.7.1";
 
     __structuredAttrs = true;
 
+    minimalOCamlVersion = "4.14";
+
     src = fetchFromGitLab {
       owner = "pub";
       repo = "colibrics";
       domain = "git.frama-c.com";
       tag = finalAttrs.version;
-      hash = "sha256-xuPFXonA6O/G+14Y3eglBTAtauBPewyYX9OXfEIe/6g=";
+      hash = "sha256-VgpAxVhlTzl3r//sk3DN18Z3a/zTXTaomucCW4y/DZw=";
     };
 
     checkInputs = with ocamlPackages; [
@@ -45,9 +46,9 @@ ocamlPackages.buildDunePackage (
     ];
 
     propagatedBuildInputs = with ocamlPackages; [
-      colibrilib
       flint
       cmdliner
+      colibrilib
       containers
       dolmen
       dolmen_loop
@@ -72,6 +73,8 @@ ocamlPackages.buildDunePackage (
       mlcuddidl
     ];
 
+    doCheck = true;
+
     meta = {
       description = "A CP solver for smtlib";
       homepage = "https://colibri.frama-c.com/";
