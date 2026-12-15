From: "kpbaks" <kristoffer.pbs@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] kafkactl: do version check
Date: Tue, 15 Dec 2026 13:01:44 +0000
Message-ID: <602765.patch.00b03c362e19@nixpkgs.nixlore.dev>
In-Reply-To: <602765@nixpkgs.nixlore.dev>
References: <602765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602765/commits/00b03c362e192ae4a273a83c7ab0fcb0c42cae91
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kafkactl/package.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/by-name/ka/kafkactl/package.nix b/pkgs/by-name/ka/kafkactl/package.nix
index 8ee913f6e096..a835775d215d 100644
--- a/pkgs/by-name/ka/kafkactl/package.nix
+++ b/pkgs/by-name/ka/kafkactl/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildGo127Module,
   fetchFromGitHub,
+  versionCheckHook,
 }:
 
 buildGo127Module (finalAttrs: {
@@ -17,8 +18,25 @@ buildGo127Module (finalAttrs: {
 
   vendorHash = "sha256-6ZT6uMnI2F+zVDGCOH8WxH/B5herED0ZnGv3RSKvlyI=";
 
+  ldflags =
+    let
+      module = "github.com/deviceinsight/kafkactl/v5"; # Output of running `go list -m`
+      buildTime = "1970-01-01T00:00:00+00:00"; # Output of running `date --iso-8601=seconds --utc --date='@0'`
+    in
+    [
+      "-X ${module}/cmd.Version=${finalAttrs.version}"
+      "-X ${module}/cmd.GitCommit=${finalAttrs.src.tag}"
+      "-X ${module}/cmd.BuildTime=${buildTime}"
+    ];
+
   doCheck = false;
 
+  doInstallCheck = true;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  versionCheckProgramArg = "version";
+
   meta = {
     homepage = "https://github.com/deviceinsight/kafkactl";
     changelog = "https://github.com/deviceinsight/kafkactl/blob/v${finalAttrs.version}/CHANGELOG.md";
