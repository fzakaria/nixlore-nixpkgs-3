From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] copperhound: 0.3.0 -> 1.0.2
Date: Wed, 18 Nov 2026 00:55:54 +0000
Message-ID: <589707.patch.d53f317dcff2@nixpkgs.nixlore.dev>
In-Reply-To: <589707@nixpkgs.nixlore.dev>
References: <589707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589707/commits/d53f317dcff249fce8d70bfc070523816724e01b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/BenTheCyberOne/Copperhound/blob/refs/tags/v1.0.2/CHANGELOG.md
diff --git a/pkgs/by-name/co/copperhound/package.nix b/pkgs/by-name/co/copperhound/package.nix index
a8a150df33e4..35ecd2c089f6 100644 --- a/pkgs/by-name/co/copperhound/package.nix +++
b/pkgs/by-name/co/copperhound/package.nix @@ -1,20 +1,22 @@
 { lib, + aws-lc, buildNpmPackage, fetchFromGitHub, makeWrapper, nix-update-script, + pkg-config,
   rustPlatform,
   versionCheckHook,
 }:

 let
-  version = "0.3.0";
+  version = "1.0.2";
   src = fetchFromGitHub {
     owner = "BenTheCyberOne";
     repo = "Copperhound";
     tag = "v${version}";
-    hash = "sha256-QiJvyNokE7JgG30webLFVOA0zb/knLZ3BVPlvJudGtU=";
+    hash = "sha256-tzEvmwG/lboKK79x64yY6HUHfmCEEFzqQvmB4FuI/7Y=";
   };

   web = buildNpmPackage {
@@ -23,7 +25,7 @@ let

     sourceRoot = "${src.name}/web";

-    npmDepsHash = "sha256-izcREqnAns84pcP6OkVdySC6IpPwX9ynKGo8mPZckg4=";
+    npmDepsHash = "sha256-wNVW1I8nG3rJuHaWHTRVhxrhEW/wy7Vh6tOHEPSAqHY=";

     installPhase = ''
       runHook preInstall
@@ -39,9 +41,14 @@ rustPlatform.buildRustPackage (finalAttrs: {

   __structuredAttrs = true;

-  cargoHash = "sha256-H81dejwFVsS4KFSt6bewLtEoILOY5EnvKD3R0D40Lcs=";
+  cargoHash = "sha256-LBjLlfpShiDeWljaTn1m7be6yRTaCafC/u6+Z477Y6w=";

-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [
+    makeWrapper
+    pkg-config
+  ];
+
+  buildInputs = [ aws-lc ];

   nativeInstallCheckInputs = [ versionCheckHook ];
---
 pkgs/by-name/co/copperhound/package.nix | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/co/copperhound/package.nix b/pkgs/by-name/co/copperhound/package.nix
index a8a150df33e4..35ecd2c089f6 100644
--- a/pkgs/by-name/co/copperhound/package.nix
+++ b/pkgs/by-name/co/copperhound/package.nix
@@ -1,20 +1,22 @@
 {
   lib,
+  aws-lc,
   buildNpmPackage,
   fetchFromGitHub,
   makeWrapper,
   nix-update-script,
+  pkg-config,
   rustPlatform,
   versionCheckHook,
 }:
 
 let
-  version = "0.3.0";
+  version = "1.0.2";
   src = fetchFromGitHub {
     owner = "BenTheCyberOne";
     repo = "Copperhound";
     tag = "v${version}";
-    hash = "sha256-QiJvyNokE7JgG30webLFVOA0zb/knLZ3BVPlvJudGtU=";
+    hash = "sha256-tzEvmwG/lboKK79x64yY6HUHfmCEEFzqQvmB4FuI/7Y=";
   };
 
   web = buildNpmPackage {
@@ -23,7 +25,7 @@ let
 
     sourceRoot = "${src.name}/web";
 
-    npmDepsHash = "sha256-izcREqnAns84pcP6OkVdySC6IpPwX9ynKGo8mPZckg4=";
+    npmDepsHash = "sha256-wNVW1I8nG3rJuHaWHTRVhxrhEW/wy7Vh6tOHEPSAqHY=";
 
     installPhase = ''
       runHook preInstall
@@ -39,9 +41,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   __structuredAttrs = true;
 
-  cargoHash = "sha256-H81dejwFVsS4KFSt6bewLtEoILOY5EnvKD3R0D40Lcs=";
+  cargoHash = "sha256-LBjLlfpShiDeWljaTn1m7be6yRTaCafC/u6+Z477Y6w=";
 
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [
+    makeWrapper
+    pkg-config
+  ];
+
+  buildInputs = [ aws-lc ];
 
   nativeInstallCheckInputs = [ versionCheckHook ];
 
