From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/47] vexctl: enable structuredAttrs
Date: Wed, 23 Dec 2026 17:31:00 +0000
Message-ID: <606552.patch.c1f53d1a508a@nixpkgs.nixlore.dev>
In-Reply-To: <606552@nixpkgs.nixlore.dev>
References: <606552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606552/commits/c1f53d1a508a7d97cdadc8905e19e4a5292e2fc6
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vexctl/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ve/vexctl/package.nix b/pkgs/by-name/ve/vexctl/package.nix
index 424a8a0c95fb..1efada2bbbd5 100644
--- a/pkgs/by-name/ve/vexctl/package.nix
+++ b/pkgs/by-name/ve/vexctl/package.nix
@@ -41,8 +41,8 @@ buildGoModule (finalAttrs: {
 
   # ldflags based on metadata from git and source
   preBuild = ''
-    ldflags+=" -X sigs.k8s.io/release-utils/version.gitCommit=$(cat COMMIT)"
-    ldflags+=" -X sigs.k8s.io/release-utils/version.buildDate=$(cat SOURCE_DATE_EPOCH)"
+    ldflags+=("-X sigs.k8s.io/release-utils/version.gitCommit=$(cat COMMIT)")
+    ldflags+=("-X sigs.k8s.io/release-utils/version.buildDate=$(cat SOURCE_DATE_EPOCH)")
   '';
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
@@ -58,6 +58,8 @@ buildGoModule (finalAttrs: {
 
   versionCheckProgramArg = "version";
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://github.com/openvex/vexctl";
     description = "Tool to create, transform and attest VEX metadata";
