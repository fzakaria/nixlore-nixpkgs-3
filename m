From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mago: 1.59.0 -> 1.66.2
Date: Sun, 15 Nov 2026 19:59:38 +0000
Message-ID: <588720.patch.2111b87fd2c2@nixpkgs.nixlore.dev>
In-Reply-To: <588720@nixpkgs.nixlore.dev>
References: <588720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588720/commits/2111b87fd2c293c5a5c957a40ffc7f0cb74bd32a
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/carthage-software/mago/compare/1.59.0...1.66.2

Changelog: https://github.com/carthage-software/mago/releases/tag/1.66.2
---
 pkgs/by-name/ma/mago/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ma/mago/package.nix b/pkgs/by-name/ma/mago/package.nix
index 5efb04a4e285..07ceb0d5dc8a 100644
--- a/pkgs/by-name/ma/mago/package.nix
+++ b/pkgs/by-name/ma/mago/package.nix
@@ -1,7 +1,7 @@
 {
   stdenv,
   lib,
-  rustPlatform,
+  rustPackages_1_100,
   fetchFromGitHub,
   installShellFiles,
   pkg-config,
@@ -10,19 +10,20 @@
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
