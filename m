From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scorecard: enable structuredAttrs
Date: Wed, 23 Dec 2026 18:01:12 +0000
Message-ID: <606564.patch.e35701f7fe0b@nixpkgs.nixlore.dev>
In-Reply-To: <606564@nixpkgs.nixlore.dev>
References: <606564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606564/commits/e35701f7fe0b4bcc5825a4e6f7849c628fe4292e
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scorecard/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sc/scorecard/package.nix b/pkgs/by-name/sc/scorecard/package.nix
index 641e3968ebe9..dbab93713a44 100644
--- a/pkgs/by-name/sc/scorecard/package.nix
+++ b/pkgs/by-name/sc/scorecard/package.nix
@@ -50,8 +50,8 @@ buildGoModule (finalAttrs: {
 
   # ldflags based on metadata from git and source
   preBuild = ''
-    ldflags+=" -X sigs.k8s.io/release-utils/version.gitCommit=$(cat COMMIT)"
-    ldflags+=" -X sigs.k8s.io/release-utils/version.buildDate=$(cat SOURCE_DATE_EPOCH)"
+    ldflags+=("-X sigs.k8s.io/release-utils/version.gitCommit=$(cat COMMIT)")
+    ldflags+=("-X sigs.k8s.io/release-utils/version.buildDate=$(cat SOURCE_DATE_EPOCH)")
   '';
 
   __darwinAllowLocalNetworking = true;
@@ -70,7 +70,7 @@ buildGoModule (finalAttrs: {
   '';
 
   checkFlags = [
-    "-skip TestCollectDockerfilePinning/Non-pinned_dockerfile|TestMixedPinning"
+    "-skip=TestCollectDockerfilePinning/Non-pinned_dockerfile|TestMixedPinning"
   ];
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
@@ -94,6 +94,8 @@ buildGoModule (finalAttrs: {
     version = "v${finalAttrs.version}";
   };
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://github.com/ossf/scorecard";
     changelog = "https://github.com/ossf/scorecard/releases/tag/v${finalAttrs.version}";
