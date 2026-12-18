From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typescript_7: 7.0.2 -> 7.1.2
Date: Fri, 18 Dec 2026 03:01:36 +0000
Message-ID: <604035.patch.61b1cd93af12@nixpkgs.nixlore.dev>
In-Reply-To: <604035@nixpkgs.nixlore.dev>
References: <604035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604035/commits/61b1cd93af12852f7d2e7bed8c9d7637581a84bf
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/microsoft/TypeScript/compare/v7.0.2...v7.1.2

I missed updating the repo name casing in f871473cccced94c939db18962f4b5f922762b35
when the repo moved from typescript-go.
---
 pkgs/by-name/ty/typescript_7/package.nix | 21 ++++++++++++---------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ty/typescript_7/package.nix b/pkgs/by-name/ty/typescript_7/package.nix
index 00bdbc982e6d..033cf292db7b 100644
--- a/pkgs/by-name/ty/typescript_7/package.nix
+++ b/pkgs/by-name/ty/typescript_7/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  buildGo126Module,
+  buildGo127Module,
   fetchFromGitHub,
   _experimental-update-script-combinators,
   versionCheckHook,
@@ -12,24 +12,24 @@
 }:
 
 let
-  buildGoModule = buildGo126Module;
+  buildGoModule = buildGo127Module;
 in
 buildGoModule (finalAttrs: {
   pname = "typescript";
-  version = "7.0.2";
+  version = "7.1.2";
 
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "microsoft";
-    repo = "typescript";
+    repo = "TypeScript";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-j1AY4sf/Jb6uwOah35lrYooc7BnSeaZ2NO6Fx1zMj60=";
+    hash = "sha256-eDmXyLuA/30415aMy6TuY5Ibe4Qutivu0eZDBFXjRuQ=";
   };
 
   modRoot = "tsc";
 
-  vendorHash = "sha256-q6dMb2ab4uZ3GTrcA7v2JzfmOM+ZzBcJN6gKOpLfM/k=";
+  vendorHash = "sha256-uOK8ZM6oSDhUNXRIoz49zntm6r9A4PUjyNw3bJvYCoA=";
 
   tags = [
     # Prevent LSP issues. In embed mode, "Go to Definition" fails for built-in types:
@@ -43,10 +43,13 @@ buildGoModule (finalAttrs: {
     "-w"
   ];
 
-  env.CGO_ENABLED = 0;
+  env = {
+    CGO_ENABLED = 0;
+    GOWORK = "off";
+  };
 
   subPackages = [
-    "cmd/tsgo"
+    "cmd/tsc"
   ];
 
   # When built with the "noembed" tag, the executable must be under "lib/${pname}/" to resolve its paths.
@@ -55,7 +58,7 @@ buildGoModule (finalAttrs: {
     mkdir -p "$lib_dir"
     cp -r internal/bundled/libs/. "$lib_dir"
 
-    mv "$out/bin/tsgo" "$lib_dir/tsc"
+    mv "$out/bin/tsc" "$lib_dir/tsc"
 
     ln -s "$lib_dir/tsc" "$out/bin/tsc"
   '';
