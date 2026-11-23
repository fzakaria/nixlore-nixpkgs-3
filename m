From: "Arsenii Zorin" <me@wrb.bz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pulumi: 3.273.0 -> 3.283.0
Date: Mon, 23 Nov 2026 12:51:16 +0000
Message-ID: <592110.patch.e146a73f1bf5@nixpkgs.nixlore.dev>
In-Reply-To: <592110@nixpkgs.nixlore.dev>
References: <592110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592110/commits/e146a73f1bf55686e990f36ce45d497d20b32df7
X-GitHub-Login: wrbbz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/pulumi/package.nix               | 16 +++++++++++++---
 .../pu/pulumi/plugins/pulumi-go/package.nix      |  2 +-
 .../pu/pulumi/plugins/pulumi-nodejs/package.nix  |  2 +-
 .../pu/pulumi/plugins/pulumi-python/package.nix  |  2 +-
 4 files changed, 16 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/pu/pulumi/package.nix b/pkgs/by-name/pu/pulumi/package.nix
index 636488e7c985..bae5130a9430 100644
--- a/pkgs/by-name/pu/pulumi/package.nix
+++ b/pkgs/by-name/pu/pulumi/package.nix
@@ -17,18 +17,18 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "pulumi";
-  version = "3.273.0";
+  version = "3.283.0";
 
   src = fetchFromGitHub {
     owner = "pulumi";
     repo = "pulumi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3oTzIgMcrHujogWPbo2lJfw9n/BEc/nxUyAu+WMXEUA=";
+    hash = "sha256-WG+7/tQGMkjTyyzgyRY1FwrAA/EjUhVLWLahcS9ZK0I=";
     # Some tests rely on checkout directory name
     name = "pulumi";
   };
 
-  vendorHash = "sha256-2gshVmFPjQ+IAXQb8EC02CD8NyfF/UhpIy8wrANx9Aw=";
+  vendorHash = "sha256-eOVXX3xc7B3GjJ1719NWMUv5YcPffdsCidem3PBCj/Q=";
 
   sourceRoot = "${finalAttrs.src.name}/pkg";
 
@@ -91,6 +91,11 @@ buildGoModule (finalAttrs: {
         "TestRetrieveNonExistingTemplate"
         "TestRetrieveNonExistingTemplateSimilar"
 
+        # Tries to clone repo: github.com/pulumi/templates-policy.git
+        "TestCreatingPolicyPackWithArgsSpecifiedName"
+        "TestCreatingPolicyPackWithPromptedName"
+        "TestInvalidPolicyPackTemplateName"
+
         # Connects to https://api.pulumi.com/…
         "TestGetLatestPluginIncludedVersion"
 
@@ -114,6 +119,10 @@ buildGoModule (finalAttrs: {
         "TestGuidedNewExistingStackNameAsksBeforeBlock"
         "TestGeneratingProjectWithExistingArgsSpecifiedNameSucceeds"
         "TestGeneratingProjectWithExistingPromptedNameSucceeds"
+        "TestGuidedNewWithStackSavesConfigAskedUpFront"
+        "TestNewNamedTemplateSavesConfigAskedUpFront"
+        "TestNewNamedTemplateSavesConfigAskedUpFront"
+        "TestGuidedNewValidatesStackNameAgainstNewProject/default_stack_taken"
 
         # Downloads pulumi-resource-random from Pulumi plugin registry.
         "TestPluginInstallCancellation"
@@ -159,6 +168,7 @@ buildGoModule (finalAttrs: {
         "TestProcessCmdErrorsPrintsAgentAuthRequiredInstructionForAPIUnauthorized"
         "TestProcessCmdErrorsPrintsAgentClaimWarningForNonLoginError"
         "TestRetrievePrivatePulumiCloudTemplateFallsBackToAgentCredentials"
+        "TestAuthRequiredMessageKeepsUnavailableWhenStillNotClaimable"
 
         # Probably flaky.
         "TestTokenSourceWithClient"
diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-go/package.nix b/pkgs/by-name/pu/pulumi/plugins/pulumi-go/package.nix
index 84238b260dad..7a0da2604b74 100644
--- a/pkgs/by-name/pu/pulumi/plugins/pulumi-go/package.nix
+++ b/pkgs/by-name/pu/pulumi/plugins/pulumi-go/package.nix
@@ -9,7 +9,7 @@ buildGoModule (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/sdk/go/pulumi-language-go";
 
-  vendorHash = "sha256-S6KoEI12n8n4sYOHYgtCPhNXd7lTkem5+t7rVoPnjWA=";
+  vendorHash = "sha256-NehRoA53j/tfnRA2JAoHjuEVq/wgGekg06gM4gbK3Mk=";
 
   ldflags = [
     "-s"
diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-nodejs/package.nix b/pkgs/by-name/pu/pulumi/plugins/pulumi-nodejs/package.nix
index 9cf25c9c736c..e42e8f0914e8 100644
--- a/pkgs/by-name/pu/pulumi/plugins/pulumi-nodejs/package.nix
+++ b/pkgs/by-name/pu/pulumi/plugins/pulumi-nodejs/package.nix
@@ -12,7 +12,7 @@ buildGoModule (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/sdk/nodejs/cmd/pulumi-language-nodejs";
 
-  vendorHash = "sha256-TN3CvIkUivZEBYQOxoUnU5KV/WFikmWRox5T4+3/xww=";
+  vendorHash = "sha256-DM1Q+zJJKr3ka0AC0WIdCeOL8j36m268mecWKIGpxuY=";
 
   ldflags = [
     "-s"
diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-python/package.nix b/pkgs/by-name/pu/pulumi/plugins/pulumi-python/package.nix
index eb4f07f80792..342257abdcf3 100644
--- a/pkgs/by-name/pu/pulumi/plugins/pulumi-python/package.nix
+++ b/pkgs/by-name/pu/pulumi/plugins/pulumi-python/package.nix
@@ -12,7 +12,7 @@ buildGoModule (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/sdk/python/cmd/pulumi-language-python";
 
-  vendorHash = "sha256-n4ee9Gs4Mg74wAq6/y5/Z93NtEwzkJuLZ4S0x8Ldqns=";
+  vendorHash = "sha256-gamBEPA+AWul+aCTE2TUhs0r62n5Xrhsfy91bkYS6l4=";
 
   ldflags = [
     "-s"
