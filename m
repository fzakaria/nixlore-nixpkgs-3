From: "Wolfgang Meier" <womeier@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] rocqPackages.CertiRocq: use upstream opam synopses for package descriptions
Date: Fri, 18 Dec 2026 10:28:04 +0000
Message-ID: <604141.patch.1a0b826d9912@nixpkgs.nixlore.dev>
In-Reply-To: <604141@nixpkgs.nixlore.dev>
References: <604141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604141/commits/1a0b826d9912e4f2d9aebda37eca009ae5a20707
X-GitHub-Login: womeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocq-modules/CertiRocq/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/rocq-modules/CertiRocq/default.nix b/pkgs/development/rocq-modules/CertiRocq/default.nix
index 8580c6c1f610..2da9f85d761f 100644
--- a/pkgs/development/rocq-modules/CertiRocq/default.nix
+++ b/pkgs/development/rocq-modules/CertiRocq/default.nix
@@ -50,17 +50,17 @@ let
   packages = {
     core = {
       pname = "CertiRocq";
-      description = "Verified compiler from Rocq to C and WebAssembly";
+      description = "A Verified Compiler for Gallina, Written in Gallina";
       deps = [ ];
     };
     vanilla = {
       pname = "CertiRocq-vanilla";
-      description = "CertiRocq plugin extracted without optimizations";
+      description = "CertiRocq's plugin extracted without optimizations, used to bootstrap it";
       deps = [ "core" ];
     };
     compiler = {
       pname = "CertiRocqc";
-      description = "Bootstrapped CertiRocq compiler";
+      description = "CertiRocq compiled with itself";
       deps = [
         "core"
         "vanilla"
@@ -68,7 +68,7 @@ let
     };
     checker = {
       pname = "CertiRocqchk";
-      description = "Bootstrapped CertiRocq checker";
+      description = "MetaRocq's type checker compiled with CertiRocq";
       deps = [
         "core"
         "vanilla"
@@ -76,7 +76,7 @@ let
     };
     cli = {
       pname = "CertiRocq-cli";
-      description = "Command-line interface to the CertiRocq compiler and checker";
+      description = "The certirocq command: compile, check and evaluate Rocq definitions with the bootstrapped CertiRocq compiler and checker";
       deps = [
         "core"
         "compiler"
@@ -85,7 +85,7 @@ let
     };
     voreader-plugin = {
       pname = "voreader-plugin";
-      description = "Verified Rocq .vo reader compiled by CertiRocq";
+      description = "The verified quoter of the certirocq command: the reader of .vo files, compiled by CertiRocq";
       deps = [
         "core"
         "cli"
