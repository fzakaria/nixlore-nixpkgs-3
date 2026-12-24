From: "Thane Gill" <me@thanegill.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] esphome: add updateScript
Date: Thu, 24 Dec 2026 00:13:22 +0000
Message-ID: <606713.patch.9e10ce07e3c4@nixpkgs.nixlore.dev>
In-Reply-To: <606713@nixpkgs.nixlore.dev>
References: <606713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606713/commits/9e10ce07e3c40aabdf9b6760766110e3b910c5ef
X-GitHub-Login: thanegill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/by-name/es/esphome/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/es/esphome/package.nix b/pkgs/by-name/es/esphome/package.nix
index 5ec471310021..c3d41c2fccd8 100644
--- a/pkgs/by-name/es/esphome/package.nix
+++ b/pkgs/by-name/es/esphome/package.nix
@@ -13,6 +13,7 @@
   addBinToPathHook,
   writableTmpDirAsHomeHook,
   nixosTests,
+  nix-update-script,
 }:
 
 let
@@ -198,6 +199,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   passthru = {
     tests = { inherit (nixosTests) esphome; };
+    updateScript = nix-update-script {
+      # Only match releases, not betas such as 2026.12.0b1
+      extraArgs = [ "--version-regex=^([0-9.]+)$" ];
+    };
   };
 
   meta = {
