From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dumbpipe: 0.39.0 -> 0.40.4
Date: Mon, 28 Dec 2026 20:04:00 +0000
Message-ID: <608640.patch.3b8f6f5c07c9@nixpkgs.nixlore.dev>
In-Reply-To: <608640@nixpkgs.nixlore.dev>
References: <608640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608640/commits/3b8f6f5c07c9e0d43e0ce885a7eafa96adea2363
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (model: Claude Sonnet 5.6)
---
 pkgs/by-name/du/dumbpipe/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/du/dumbpipe/package.nix b/pkgs/by-name/du/dumbpipe/package.nix
index e3133bcde92d..2e70c6f9db80 100644
--- a/pkgs/by-name/du/dumbpipe/package.nix
+++ b/pkgs/by-name/du/dumbpipe/package.nix
@@ -3,20 +3,21 @@
   fetchFromGitHub,
   rustPlatform,
   nix-update-script,
+  versionCheckHook,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "dumbpipe";
-  version = "0.39.0";
+  version = "0.40.4";
 
   src = fetchFromGitHub {
     owner = "n0-computer";
     repo = "dumbpipe";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-AoWWFlMjo1bZUq5RY4gjpEMydULHaCKSSxBh45a7pdI=";
+    hash = "sha256-M/+LF1ha3r63Ac+tOElNRsU38bX0B1fvAoOT15HSgRg=";
   };
 
-  cargoHash = "sha256-je2/GjCCDymYGhho6yf7SNQ3YkLCLQ5nEqHPNdDXjbQ=";
+  cargoHash = "sha256-Lr3rCmYH03o5r00XYOMa/TbEMWFOIl4yrspLq85SSoM=";
 
   __darwinAllowLocalNetworking = true;
 
@@ -35,6 +36,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=unix_socket_tests::unix_socket_roundtrip"
   ];
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   passthru = {
     updateScript = nix-update-script { };
   };
