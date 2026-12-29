From: "parrot" <yetanotherparrot@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] WIP! Enhance library.md with usage examples
Date: Tue, 29 Dec 2026 15:13:16 +0000
Message-ID: <608967.patch.5dbd0982937e@nixpkgs.nixlore.dev>
In-Reply-To: <608967@nixpkgs.nixlore.dev>
References: <608967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608967/commits/5dbd0982937e77935c0d6da2abd8414a7343ee9c
X-GitHub-Login: yetanotherparrot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added examples for using `pkgs.lib` and `import <nixpkgs/lib>`.


Help is wanted! I'm a beginner, and though I don't know too much about Nix, I still want to help out :)

Feedback is appreciated, I don't know the lingo so help is wanted to complete this and make it neat before merging. Please be nice!
---
 doc/functions/library.md | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/doc/functions/library.md b/doc/functions/library.md
index 14ed0cabf868..303701a3aba5 100644
--- a/doc/functions/library.md
+++ b/doc/functions/library.md
@@ -2,3 +2,24 @@
 []{#id-1.4} <!-- legacy anchor -->
 
 Nixpkgs provides a standard library at `pkgs.lib`, or through `import <nixpkgs/lib>`.
+
+## Using `pkgs.lib`:
+
+------------------------------------> any knowledge that is needed to use this method? help wanted :)
+
+```nix
+{pkgs, ...}: let
+  foo = pkgs.lib.isString "bar";
+in
+  builtins.trace foo foo
+```
+
+## Using `import <nixpkgs/lib>`:
+
+```nix
+let
+  lib = import <nixpkgs/lib>;
+  foo = lib.isString "bar";
+in
+  builtins.trace foo foo
+```
