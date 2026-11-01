From: "Saurabh" <jhanjeesaurabh@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] codexbar: 0.76.0 -> 0.87.0
Date: Sun, 01 Nov 2026 00:44:54 +0000
Message-ID: <581605.patch.f5c9413c3696@nixpkgs.nixlore.dev>
In-Reply-To: <581605@nixpkgs.nixlore.dev>
References: <581605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581605/commits/f5c9413c36960dfac309d52ca02bce64f9294b78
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
index 1861ab9907b5..710e0f83f4b7 100644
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
-      hash = "sha256-2059wTOyuxm2jyELsMJlaumeAZZfICE8KY2B625nYN0=";
+      hash = "sha256-Io+mFrxb38RtPEKMxpi3a8lYFpoHnQ7dMh6xbUO5jAE=";
     };
 
     postPatch = ''
