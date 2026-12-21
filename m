From: "Michael Fairley" <4374785+mfairley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildkite-cli: 3.54.2 -> 3.78.0
Date: Mon, 21 Dec 2026 00:56:42 +0000
Message-ID: <605288.patch.dd6e5ec59015@nixpkgs.nixlore.dev>
In-Reply-To: <605288@nixpkgs.nixlore.dev>
References: <605288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605288/commits/dd6e5ec590151a7981babab53f74f0846c1ea575
X-GitHub-Login: mfairley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini)
---
 pkgs/by-name/bu/buildkite-cli/package.nix | 55 +++++++++++++++++++++--
 1 file changed, 51 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/bu/buildkite-cli/package.nix b/pkgs/by-name/bu/buildkite-cli/package.nix
index 73bb4cd57f4e..210db6fca327 100644
--- a/pkgs/by-name/bu/buildkite-cli/package.nix
+++ b/pkgs/by-name/bu/buildkite-cli/package.nix
@@ -3,6 +3,7 @@
   buildGoModule,
   fetchFromGitHub,
   gitMinimal,
+  python3,
   versionCheckHook,
   writableTmpDirAsHomeHook,
   nix-update-script,
@@ -10,16 +11,21 @@
 
 buildGoModule (finalAttrs: {
   pname = "buildkite-cli";
-  version = "3.54.2";
+  version = "3.78.0";
+
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "buildkite";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VnahUKqJiGjnvBeTY+6CTZidGyH1betUyWQGVXl7reI=";
+    hash = "sha256-p1WHYY6jRgJPktfz8yj9CJG2CCEai03mxtVgsZN4Yzc=";
   };
 
-  vendorHash = "sha256-ttEJqnImFRq7n03eGssx+oyhtVJ6xVst1yaZ2fhXgkc=";
+  vendorHash = "sha256-JNviQcRXjg3t6OrFs55sZAqSi9cizqPCtehLQAKOy3U=";
+
+  # CI release script tests requiring mise; Go's `./...` ignores dot-directories.
+  excludedPackages = [ ".buildkite" ];
 
   ldflags = [
     "-s"
@@ -28,6 +34,7 @@ buildGoModule (finalAttrs: {
 
   nativeCheckInputs = [
     gitMinimal
+    python3
     writableTmpDirAsHomeHook
   ];
 
@@ -41,6 +48,43 @@ buildGoModule (finalAttrs: {
         "TestResolvePipelinesFromPath"
         "TestPreflightCmd_Run"
         "TestSnapshotContext_CancelsPush"
+
+        # Walks the repo root for *.graphql files and picks up Nix's generated vendor/ directory
+        "TestOperationsMatchSchema"
+
+        # pkg/keyring's credentialLockDirectory() resolves the OS account database home dir
+        # (bypassing HOME), which is not a writable uid-owned directory in the Nix sandbox
+        "TestApiRefreshesExpiredToken"
+        "TestConfigureExplicitEmptyOrganization"
+        "TestConfigureOrganizationEnvironment"
+        "TestConfigurePreservesOrganizationCase"
+        "TestConfigureTokenReuse"
+        "TestConfigureWithCredentials"
+        "TestCredentialLockCancelsNestedStorageWait"
+        "TestCredentialLockEnvironmentIdentity"
+        "TestCredentialLockReloadsBackendPreference"
+        "TestCredentialLockRereadsKeychainChangedByAnotherProcess"
+        "TestCredentialMutationProcesses"
+        "TestDeprecatedCommandsHiddenAndWarn/configure_warns_on_stderr"
+        "TestGraphQLSameOriginRedirect"
+        "TestInspectTokenReturnsFinalResponseCredentialAfterRefresh"
+        "TestLoginCmdRunDeviceFlow"
+        "TestLoginCmdRunWithTokenCredentialStoreFlagOverridesEnv"
+        "TestLoginCmdRunWithTokenUsesCredentialStoreEnv"
+        "TestLoginCmdRunWithTokenUsesCredentialStoreEnvWhenFlagOmitted"
+        "TestLoginSelectsOrgInUserConfigInsideGitRepo"
+        "TestOrganizationCredentialRefresh"
+        "TestPersistOAuthLogin"
+        "TestRefreshOnlyForAuthenticatedAPIOrigins"
+        "TestRefreshPersistenceCancellation"
+        "TestRefreshProcess"
+        "TestRefreshTransport_CompareAfterLock_SkipsRedundantRefresh"
+        "TestRefreshTransport_ConcurrentRequestsOnlyRefreshOnce"
+        "TestRefreshTransport_DoesNotDeleteRefreshTokenOnTransientError"
+        "TestRefreshTransport_InvalidGrantRotationHandling"
+        "TestRefreshTransport_NoRefreshToken_PassesThrough401"
+        "TestRefreshTransport_RotatedRefreshTokenStoreFailureReturnsError"
+        "TestRefreshTransport_UnwritableCredentialStoreDoesNotExchangeRefreshToken"
       ];
     in
     [
@@ -65,7 +109,10 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/buildkite/cli";
     changelog = "https://github.com/buildkite/cli/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ groodt ];
+    maintainers = with lib.maintainers; [
+      groodt
+      mfairley
+    ];
     mainProgram = "bk";
   };
 })
