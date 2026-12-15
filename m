From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mago: 1.59.0 -> 1.66.2
Date: Tue, 15 Dec 2026 07:41:12 +0000
Message-ID: <602667.patch.29fe594bc11d@nixpkgs.nixlore.dev>
In-Reply-To: <602667@nixpkgs.nixlore.dev>
References: <602667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602667/commits/29fe594bc11d41d7acb459207b28d3dbeb7648db
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/carthage-software/mago/compare/1.59.0...1.66.2

Changelog: https://github.com/carthage-software/mago/releases/tag/1.66.2
(cherry picked from commit 8d344366c880eeea16af622bc71e733fc91ad844)
---
 pkgs/by-name/ma/mago/package.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ma/mago/package.nix b/pkgs/by-name/ma/mago/package.nix
index 5efb04a4e285..616e47039e63 100644
--- a/pkgs/by-name/ma/mago/package.nix
+++ b/pkgs/by-name/ma/mago/package.nix
@@ -1,8 +1,9 @@
 {
   stdenv,
   lib,
-  rustPlatform,
+  rustPackages_1_100,
   fetchFromGitHub,
+  gitMinimal,
   installShellFiles,
   pkg-config,
   openssl,
@@ -10,19 +11,20 @@
   versionCheckHook,
 }:
 
-rustPlatform.buildRustPackage (finalAttrs: {
+rustPackages_1_100.rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mago";
-  version = "1.59.0";
+  version = "1.66.2";
+  __darwinAllowLocalNetworking = true;
 
   src = fetchFromGitHub {
     owner = "carthage-software";
     repo = "mago";
     tag = finalAttrs.version;
-    hash = "sha256-AuXjk3JYfKSAH0Uk+xXbfXdkavbWxngAMA6xNqXMBxY=";
+    hash = "sha256-PejtgVG3xRRibHf0qBYT1srIwidOgiXmXHKIIrwL7Y0=";
     forceFetchGit = true; # Does not download all files otherwise
   };
 
-  cargoHash = "sha256-+5reFCiasGbfzXjgisVs20asK8VWNTVNJGBgp02FT/w=";
+  cargoHash = "sha256-VkYUU+iHas7b1qPVWswh/TAOrxOyXxvkMuSh6jd9bKo=";
 
   env = {
     # Get openssl-sys to use pkg-config
@@ -46,6 +48,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --fish <("$out/bin/mago" generate-completions fish)
   '';
 
+  nativeCheckInputs = [ gitMinimal ];
+
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
