From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] dux-greeter: 2.1.2 -> 2.2.0
Date: Fri, 18 Dec 2026 12:37:01 +0000
Message-ID: <604193.patch.62df1b6a41d1@nixpkgs.nixlore.dev>
In-Reply-To: <604193@nixpkgs.nixlore.dev>
References: <604193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604193/commits/62df1b6a41d165c51120425c7ef93db14c4c7216
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218123701.fa4a5-ruKsy7vgi2Oq50JGjjaSRzW32pA7mMbL1bgz0@z>

---
 pkgs/by-name/du/dux-greeter/package.nix | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/du/dux-greeter/package.nix b/pkgs/by-name/du/dux-greeter/package.nix
index 7f03111481b5..e0097da5f8ed 100644
--- a/pkgs/by-name/du/dux-greeter/package.nix
+++ b/pkgs/by-name/du/dux-greeter/package.nix
@@ -2,13 +2,15 @@
   lib,
   stdenvNoCC,
   buildGo127Module,
+  dux-qt-runtime,
   fetchFromGitHub,
   installShellFiles,
+  makeWrapper,
   nix-update-script,
 }:
 buildGo127Module (finalAttrs: {
   pname = "dux-greeter";
-  version = "2.1.2";
+  version = "2.2.0";
 
   __structuredAttrs = true;
 
@@ -16,20 +18,20 @@ buildGo127Module (finalAttrs: {
     owner = "duxlabs-dev";
     repo = "dux-greeter";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-U4yhyaRJE1R4RVm3VLIq/zGWrkzuuwGDggT6rQiXRkQ=";
+    hash = "sha256-AUjjLDpeIR5zvnH+TgrmB0aQyMWYF6eAQgGX5uqYiuQ=";
     fetchSubmodules = true;
   };
 
-  vendorHash = "sha256-gtzhwzCoIwIeRFO4k6EKSThkLrzG0LECkQVuMVQNn88=";
+  vendorHash = "sha256-MTl6SVQQ24cOLMUSINdCFwD/XmaI4jGDexLl3vDLbQ0=";
 
   modRoot = "core";
   subPackages = [ "cmd/dms-greeter" ];
 
   tags = [ "withshell" ];
 
-  # Bakes the quickshell UI into the binary
+  # Bakes the QML UI into the binary
   preBuild = ''
-    make sync-shell
+    make QTRUNTIME=0 sync-shell
   '';
 
   ldflags = [
@@ -40,9 +42,13 @@ buildGo127Module (finalAttrs: {
 
   nativeBuildInputs = [
     installShellFiles
+    makeWrapper
   ];
 
-  postInstall = lib.optionalString (stdenvNoCC.buildPlatform.canExecute stdenvNoCC.hostPlatform) ''
+  postInstall = ''
+    ${dux-qt-runtime.wrapDuxApp { program = "dms-greeter"; }}
+  ''
+  + lib.optionalString (stdenvNoCC.buildPlatform.canExecute stdenvNoCC.hostPlatform) ''
     installShellCompletion --cmd dms-greeter \
       --bash <($out/bin/dms-greeter completion bash) \
       --fish <($out/bin/dms-greeter completion fish) \
