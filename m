From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] ruby: avoid passAsFile in testing stubs
Date: Mon, 30 Nov 2026 16:59:00 +0000
Message-ID: <595670.patch.d2b5b38f53fc@nixpkgs.nixlore.dev>
In-Reply-To: <595670@nixpkgs.nixlore.dev>
References: <595670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595670/commits/d2b5b38f53fc15f0c3509d776a1a042f00e5e52e
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ruby-modules/testing/stubs.nix            | 21 +++++++++----------
 1 file changed, 10 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/ruby-modules/testing/stubs.nix b/pkgs/development/ruby-modules/testing/stubs.nix
index 614dcd822f4a..248fa1981da1 100644
--- a/pkgs/development/ruby-modules/testing/stubs.nix
+++ b/pkgs/development/ruby-modules/testing/stubs.nix
@@ -3,6 +3,7 @@
   lib,
   ruby,
   callPackage,
+  formats,
   ...
 }:
 let
@@ -10,16 +11,15 @@ let
     { name, ... }@argSet:
     derivation {
       inherit name;
-      text = (
-        builtins.toJSON (
-          lib.filterAttrs (
-            n: v:
-            builtins.elem n [
-              "name"
-              "system"
-            ]
-          ) argSet
-        )
+      textPath = (formats.json { }).generate "text.json" (
+        lib.filterAttrs (
+          n: v:
+          builtins.elem n [
+            "name"
+            "system"
+          ]
+        ) argSet
+
       );
       builder = stdenv.shell;
       args = [
@@ -27,7 +27,6 @@ let
         "echo  $(<$textPath) > $out"
       ];
       system = stdenv.hostPlatform.system;
-      passAsFile = [ "text" ];
     };
   fetchurl =
     {
