From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] openfga: modernize
Date: Sat, 17 Oct 2026 06:12:09 +0000
Message-ID: <575139.patch.84fd21ad1c7e@nixpkgs.nixlore.dev>
In-Reply-To: <575139@nixpkgs.nixlore.dev>
References: <575139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575139/commits/84fd21ad1c7e9d429db2a16bfd0c20058ae5fd27
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/op/openfga/package.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openfga/package.nix b/pkgs/by-name/op/openfga/package.nix
index 0c5c68acfefa..9f5b97c6df51 100644
--- a/pkgs/by-name/op/openfga/package.nix
+++ b/pkgs/by-name/op/openfga/package.nix
@@ -3,6 +3,8 @@
   buildGoModule,
   fetchFromGitHub,
   installShellFiles,
+  nix-update-script,
+  versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
@@ -12,12 +14,14 @@ buildGoModule (finalAttrs: {
   src = fetchFromGitHub {
     owner = "openfga";
     repo = "openfga";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-9BblsGi/Sq+HSaTtHW+yF0xzIK+bkU8Kak0R88oCJhE=";
   };
 
   vendorHash = "sha256-0YRfp1rl1/gx09/dWPMWcMWl53tfRBxOA9pTN7uj3FE=";
 
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ installShellFiles ];
 
   ldflags =
@@ -44,8 +48,15 @@ buildGoModule (finalAttrs: {
     installShellCompletion $completions_dir/*
   '';
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
+
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "High performance and flexible authorization/permission engine built for developers and inspired by Google Zanzibar";
+    changelog = "https://github.com/openfga/openfga/releases/tag/${finalAttrs.src.tag}";
     homepage = "https://openfga.dev/";
     license = lib.licenses.asl20;
     mainProgram = "openfga";
