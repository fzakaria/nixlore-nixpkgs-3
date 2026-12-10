From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] mautrix-slack: use mkMautrixBridge
Date: Thu, 10 Dec 2026 02:55:51 +0000
Message-ID: <600133.patch.e0ca8379525f@nixpkgs.nixlore.dev>
In-Reply-To: <600133@nixpkgs.nixlore.dev>
References: <600133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600133/commits/e0ca8379525f7d17890b64ca4c1e024605cadd86
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Drop passthru.tests.version, which duplicated the existing versionCheckHook.
---
 pkgs/by-name/ma/mautrix-slack/package.nix | 46 +++++------------------
 1 file changed, 10 insertions(+), 36 deletions(-)

diff --git a/pkgs/by-name/ma/mautrix-slack/package.nix b/pkgs/by-name/ma/mautrix-slack/package.nix
index ceceaa56f900..90c040718264 100644
--- a/pkgs/by-name/ma/mautrix-slack/package.nix
+++ b/pkgs/by-name/ma/mautrix-slack/package.nix
@@ -1,61 +1,35 @@
 {
   lib,
-  buildGoModule,
-  fetchFromGitHub,
-  nix-update-script,
-  versionCheckHook,
-  testers,
-  mautrix-slack,
+  mkMautrixBridge,
+  # Use goolm, the pure-Go implementation of the Olm protocol, for end-to-end
+  # encryption. goolm is the default upstream since December 2026; set this to
+  # false to use libolm instead.
+  withGoolm ? true,
 }:
-buildGoModule (finalAttrs: {
+
+mkMautrixBridge (finalAttrs: {
   pname = "mautrix-slack";
   version = "26.12";
   tag = "v0.2612.0";
-
-  src = fetchFromGitHub {
-    owner = "mautrix";
-    repo = "slack";
-    inherit (finalAttrs) tag;
-    hash = "sha256-NCec07xOLcm8CP2N8lHDhskdFWO0hYVrUY+csRZ+uMc=";
-  };
-
+  hash = "sha256-NCec07xOLcm8CP2N8lHDhskdFWO0hYVrUY+csRZ+uMc=";
   vendorHash = "sha256-0zCakzqQUvgGI4WjEz3PcgTJlhbSiQZC/+j3liwRa+s=";
 
+  inherit withGoolm;
+
   # These tests call slackBlocksToMatrix with a context that has no user login,
   # but GetMentionedMessageURL unconditionally type-asserts it from the context.
   # Upstream's CI never runs `go test`, so the test remains broken.
   # https://github.com/mautrix/slack/blob/v0.2609.1/pkg/msgconv/blocks_test.go#L98
   checkFlags = [ "-skip=TestSlackBlocksToMatrixMessageMention" ];
 
-  nativeInstallCheckInputs = [ versionCheckHook ];
-  doInstallCheck = true;
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X"
-    "main.Tag=${finalAttrs.tag}"
-  ];
-
-  passthru = {
-    updateScript = nix-update-script { };
-    tests.version = testers.testVersion {
-      package = mautrix-slack;
-      version = "v${finalAttrs.version}";
-    };
-  };
-
   __darwinAllowLocalNetworking = true;
 
   meta = {
     description = "Matrix-Slack puppeting bridge";
-    homepage = "https://github.com/mautrix/slack";
-    changelog = "https://github.com/mautrix/slack/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [
       BonusPlay
       logn
     ];
-    mainProgram = "mautrix-slack";
   };
 })
