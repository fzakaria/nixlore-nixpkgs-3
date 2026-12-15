From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] graphify: 0.9.91 -> 0.9.128
Date: Tue, 15 Dec 2026 07:00:23 +0000
Message-ID: <602658.patch.465e828dec25@nixpkgs.nixlore.dev>
In-Reply-To: <602658@nixpkgs.nixlore.dev>
References: <602658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602658/commits/465e828dec25d3a96df363ee76d0903ddf4cc7b1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b6be40b95248268c347ae15db2cbdd4cf741ca3e)
---
 pkgs/by-name/gr/graphify/package.nix | 39 +++++++++++++++++++++++++---
 1 file changed, 36 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gr/graphify/package.nix b/pkgs/by-name/gr/graphify/package.nix
index b8332a95533b..3e8b8a57fcd0 100644
--- a/pkgs/by-name/gr/graphify/package.nix
+++ b/pkgs/by-name/gr/graphify/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "graphify";
-  version = "0.9.91";
+  version = "0.9.128";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Graphify-Labs";
     repo = "graphify";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rVR7VNV95vrftrym4gBG6Tib4Dae4fIYnTO0X0dkZIk=";
+    hash = "sha256-dAywUilkOUHC37PUsevDgoD9ooNuE4v6AlnS09B+LEk=";
   };
 
   build-system = [
@@ -35,6 +35,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     [
       networkx
       numpy
+      pyyaml
       rapidfuzz
       tree-sitter
     ]
@@ -79,33 +80,65 @@ python3Packages.buildPythonApplication (finalAttrs: {
     commonlisp = [
       tree-sitter-grammars.tree-sitter-commonlisp
     ];
+    gemini = [
+      openai
+      tiktoken
+    ];
+    google = [
+      openpyxl
+    ];
+    kimi = [
+      openai
+      tiktoken
+    ];
     leiden = [
-      graspologic
+      graspologic-native
     ];
     mcp = [
+      anyio
       mcp
       starlette
     ];
     neo4j = [
       neo4j
     ];
+    ocaml = [
+      tree-sitter-grammars.tree-sitter-ocaml
+    ];
     office = [
       openpyxl
       python-docx
     ];
+    ollama = [
+      openai
+    ];
     openai = [
       openai
       tiktoken
     ];
+    pascal = [
+      tree-sitter-grammars.tree-sitter-pascal
+    ];
     pdf = [
       markdownify
       pypdf
     ];
     postgres = [
       psycopg
+      tree-sitter-sql
+    ];
+    robot = [
+      robotframework
+    ];
+    sql = [
+      tree-sitter-sql
     ];
     svg = [
       matplotlib
+      pillow
+    ];
+    terraform = [
+      tree-sitter-grammars.tree-sitter-hcl
     ];
     video = [
       faster-whisper
