From: "Saurabh" <jhanjeesaurabh@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] codexbar: 0.76.0 -> 0.87.0
Date: Sun, 01 Nov 2026 00:44:54 +0000
Message-ID: <581605.patch.63c3cf44f242@nixpkgs.nixlore.dev>
In-Reply-To: <581605@nixpkgs.nixlore.dev>
References: <581605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581605/commits/63c3cf44f242e81faa4fc8315bfdbaa4649b5178
X-GitHub-Login: Shrub24
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/steipete/CodexBar/blob/v0.87.0/CHANGELOG.md

Assisted-by: Pi-Bolt (OpenAI gpt-6.1-sol)
---
 pkgs/by-name/co/codexbar/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/co/codexbar/package.nix b/pkgs/by-name/co/codexbar/package.nix
index bb84ae02ee6c..9130c903f5ca 100644
--- a/pkgs/by-name/co/codexbar/package.nix
+++ b/pkgs/by-name/co/codexbar/package.nix
@@ -19,7 +19,7 @@
 
 let
   pname = "codexbar";
-  version = "0.76.0";
+  version = "0.87.0";
 
   passthru.updateScript = writeShellScript "update-codexbar" ''
     set -euo pipefail
@@ -54,7 +54,7 @@ if stdenvNoCC.hostPlatform.isDarwin then
 
     src = fetchurl {
       url = "https://github.com/steipete/CodexBar/releases/download/v${finalAttrs.version}/CodexBar-macos-universal-${finalAttrs.version}.zip";
-      hash = "sha256-abKC78odg8FNhK1nzsW55PmM/qHORuAO+QJ5LsWCp6Q=";
+      hash = "sha256-HwvRCZEudCYbaDDaCNoPj2Ff7XdCoZpqyJpFUsgVNXI=";
     };
 
     sourceRoot = ".";
@@ -88,12 +88,12 @@ else
       owner = "steipete";
       repo = "CodexBar";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-8zRvGTtxMxzz3Pkj4FWtJWAIAPV3auCKxaWC9ITqwhI=";
+      hash = "sha256-6xBlnPBYtHJKsecaFbXlrqptcIMbdF7OvW3XY5Ucq6A=";
     };
 
     swiftpmDeps = fetchSwiftPMDeps {
       inherit (finalAttrs) pname version src;
-      hash = "sha256-VqleMLzhrt/1zNcx29YpRx1746zJJScW6Wnx3B+xors=";
+      hash = "sha256-RMMd2bbXY1xsTV/FLzId26Wf3xAYJzsYGLgRMTO9u28=";
     };
 
     postPatch = ''
