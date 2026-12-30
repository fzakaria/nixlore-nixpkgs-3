From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] buildpack: 0.40.11 -> 0.41.0
Date: Wed, 30 Dec 2026 06:41:20 +0000
Message-ID: <609313.patch.233e7db4d1ab@nixpkgs.nixlore.dev>
In-Reply-To: <609313@nixpkgs.nixlore.dev>
References: <609313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609313/commits/233e7db4d1ab81d5eb9d6c4199e0f3a92b405bdb
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (model: Claude Sonnet 5.6)
---
 pkgs/by-name/bu/buildpack/package.nix | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/bu/buildpack/package.nix b/pkgs/by-name/bu/buildpack/package.nix
index 73bc696d6c6c..92d79e67eb86 100644
--- a/pkgs/by-name/bu/buildpack/package.nix
+++ b/pkgs/by-name/bu/buildpack/package.nix
@@ -4,20 +4,22 @@
   buildGoModule,
   fetchFromGitHub,
   installShellFiles,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "pack";
-  version = "0.40.11";
+  version = "0.41.0";
 
   src = fetchFromGitHub {
     owner = "buildpacks";
     repo = "pack";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-c/g/l79Uc1/nDM2/Uap+sFNJ00MPfcAIb8Y58MLtXss=";
+    hash = "sha256-Yuv5eIszQ0qS5q1Fg6slAWQZ6ONVvVEHNLPMbp+OfAI=";
   };
 
-  vendorHash = "sha256-Q7xNed7L4YIcxFrcdF5eLfS/FbT3uYJ5E/wmtXJQfdM=";
+  vendorHash = "sha256-Qv8UyitEUopckTzpXjJ3deBeBGuOpUBJejRugaa1cR0=";
 
   nativeBuildInputs = [ installShellFiles ];
 
@@ -26,7 +28,7 @@ buildGoModule (finalAttrs: {
   ldflags = [
     "-s"
     "-w"
-    "-X github.com/buildpacks/pack.Version=${finalAttrs.version}"
+    "-X github.com/buildpacks/pack/pkg/client.Version=${finalAttrs.version}"
   ];
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
@@ -36,6 +38,14 @@ buildGoModule (finalAttrs: {
       --fish $(PACK_HOME=$PWD $out/bin/pack completion --shell fish)
   '';
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    versionCheckHook
+    writableTmpDirAsHomeHook
+  ];
+  versionCheckKeepEnvironment = [ "HOME" ];
+  versionCheckProgramArg = "version";
+
   meta = {
     homepage = "https://buildpacks.io/";
     changelog = "https://github.com/buildpacks/pack/releases/tag/v${finalAttrs.version}";
