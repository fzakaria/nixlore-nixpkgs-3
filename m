From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] avalanche-cli: enable checks
Date: Sun, 27 Dec 2026 21:09:07 +0000
Message-ID: <608221.patch.50eefe458874@nixpkgs.nixlore.dev>
In-Reply-To: <608221@nixpkgs.nixlore.dev>
References: <608221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608221/commits/50eefe45887478c768eb2844d74b9187b6064f10
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/by-name/av/avalanche-cli/package.nix | 22 +++++++++++++++++++---
 1 file changed, 19 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/av/avalanche-cli/package.nix b/pkgs/by-name/av/avalanche-cli/package.nix
index ed458574ce7b..1c02cd595e7e 100644
--- a/pkgs/by-name/av/avalanche-cli/package.nix
+++ b/pkgs/by-name/av/avalanche-cli/package.nix
@@ -77,11 +77,27 @@ buildGoModule (finalAttrs: {
         --zsh <(${exe} completion zsh)
     '';
 
+  excludedPackages = [ "tests/e2e" ];
+
+  checkFlags =
+    let
+      skippedTests = [
+        # These tests contact GitHub or Google.
+        "TestRequestURL"
+        "TestValidateURL"
+        "TestValidateRepoBranch"
+        "TestValidateRepoFile"
+        "TestCaptureURLWithMonkeyPatch"
+        "TestCaptureRepoBranchWithMonkeyPatch"
+        "TestCaptureRepoFileWithMonkeyPatch"
+      ]
+      # TestHost starts an SSH server on a fixed port and writes to /tmp.
+      ++ lib.optional stdenv.hostPlatform.isDarwin "TestHost";
+    in
+    [ "-skip=^(${lib.concatStringsSep "|" skippedTests})$" ];
+
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
-  versionCheckProgram = "${placeholder "out"}/bin/avalanche";
-
-  doCheck = false;
 
   meta = {
     description = "Command line tool that gives developers access to everything Avalanche";
