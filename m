From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rocqPackages.ITree: use mkRocqDerivation & dune
Date: Thu, 17 Dec 2026 09:43:55 +0000
Message-ID: <603609.patch.36b0b4bafc87@nixpkgs.nixlore.dev>
In-Reply-To: <603609@nixpkgs.nixlore.dev>
References: <603609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603609/commits/36b0b4bafc87800335f31c8ee71e98ee70dd2961
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cdf1e6f80226626d05e6f07513fb54d592cfae24)
---
 pkgs/development/rocq-modules/ITree/default.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/rocq-modules/ITree/default.nix b/pkgs/development/rocq-modules/ITree/default.nix
index 8f830bba2c94..12c1eb23d988 100644
--- a/pkgs/development/rocq-modules/ITree/default.nix
+++ b/pkgs/development/rocq-modules/ITree/default.nix
@@ -1,14 +1,15 @@
 {
   lib,
-  mkCoqDerivation,
-  coq,
+  mkRocqDerivation,
+  rocq-core,
   version ? null,
   paco,
   ExtLib,
 }:
 
-mkCoqDerivation {
+mkRocqDerivation {
   pname = "InteractionTrees";
+  opam-name = "coq-itree";
   owner = "DeepSpec";
   inherit version;
   defaultVersion =
@@ -16,7 +17,7 @@ mkCoqDerivation {
       case = case: out: { inherit case out; };
     in
     with lib.versions;
-    lib.switch coq.version [
+    lib.switch rocq-core.rocq-version [
       (case (range "8.14" "9.2") "5.2.1")
       (case (isEq "8.13") "5.2.0+20241009")
       (case (range "8.10" "8.16") "4.0.0")
@@ -35,6 +36,12 @@ mkCoqDerivation {
     ExtLib
     paco
   ];
+  useCoq = true;
+  useDuneifVersion =
+    v:
+    v != null
+    && (lib.versions.isGe "8.17" rocq-core.rocq-version)
+    && (v == "dev" || lib.versions.isGe "4" v);
   meta = {
     description = "Library for Representing Recursive and Impure Programs in Coq";
     maintainers = with lib.maintainers; [ larsr ];
