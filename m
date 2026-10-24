From: "Yoan Wainmann" <106609173+YoanWai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] agent-manager: 0.43.1 -> 0.51.0
Date: Sat, 24 Oct 2026 16:50:28 +0000
Message-ID: <578383.patch.9439652859ff@nixpkgs.nixlore.dev>
In-Reply-To: <578383@nixpkgs.nixlore.dev>
References: <578383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578383/commits/9439652859fff6b9eefe9297424a1ca557982f84
X-GitHub-Login: YoanWai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/YoanWai/agent-manager/releases/tag/v0.51.0
Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/by-name/ag/agent-manager/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ag/agent-manager/package.nix b/pkgs/by-name/ag/agent-manager/package.nix
index f9d891473eeb..60a4240fd90d 100644
--- a/pkgs/by-name/ag/agent-manager/package.nix
+++ b/pkgs/by-name/ag/agent-manager/package.nix
@@ -13,16 +13,16 @@
 buildGo127Module (finalAttrs: {
   pname = "agent-manager";
   __structuredAttrs = true;
-  version = "0.43.1";
+  version = "0.51.0";
 
   src = fetchFromGitHub {
     owner = "YoanWai";
     repo = "agent-manager";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-H1vciNZfNeF3WNln7GW6bNB7NMz3soHp9zo4d1GLxos=";
+    hash = "sha256-ZRmYd+HQNl44L1rHTkJyiileWUo+WawLBxCvwroczc8=";
   };
 
-  vendorHash = "sha256-iIYkIqpO2gjcC8z8jCc57akV0As2CjZQ75FguTmtKqA=";
+  vendorHash = "sha256-LEPWzcxgj1y1ZqHqBEU3867K3QB9JWL7CUqaHC2jW9E=";
 
   # only the root package is a program for users; the rest are repo tooling and examples
   excludedPackages = [
@@ -62,6 +62,10 @@ buildGo127Module (finalAttrs: {
         # the build sandbox
         "TestRunInPaneDeliversALongCommandToAShellWithoutLineEditing"
         "TestRunInPaneLeavesTheAgentInFrontAndNoScript"
+
+        # the test runs /bin/sh through a symlink with another name, which the
+        # busybox shell of the build sandbox does not support
+        "TestSessionOfProcessStopsAtClaudesDaemon"
       ];
     in
     [ "-skip=^${lib.concatStringsSep "$|^" skippedTests}$" ];
