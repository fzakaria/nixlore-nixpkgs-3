From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/47] git-get: enable structuredAttrs
Date: Wed, 23 Dec 2026 17:30:33 +0000
Message-ID: <606552.patch.a6efcd99d8d2@nixpkgs.nixlore.dev>
In-Reply-To: <606552@nixpkgs.nixlore.dev>
References: <606552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606552/commits/a6efcd99d8d20bcf31f97c59067485547b9b9c74
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-get/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/git-get/package.nix b/pkgs/by-name/gi/git-get/package.nix
index fd3afbb08d14..95692668d522 100644
--- a/pkgs/by-name/gi/git-get/package.nix
+++ b/pkgs/by-name/gi/git-get/package.nix
@@ -34,8 +34,8 @@ buildGoModule (finalAttrs: {
 
   # ldflags based on metadata from git and source
   preBuild = ''
-    ldflags+=" -X ${config-module}.commit=$(cat COMMIT)"
-    ldflags+=" -X ${config-module}.date=$(cat SOURCE_DATE_EPOCH)"
+    ldflags+=("-X ${config-module}.commit=$(cat COMMIT)")
+    ldflags+=("-X ${config-module}.date=$(cat SOURCE_DATE_EPOCH)")
   '';
 
   ldflags = [
@@ -51,6 +51,8 @@ buildGoModule (finalAttrs: {
 
   passthru.updateScript = nix-update-script { };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Better way to clone, organize and manage multiple git repositories";
     homepage = "https://github.com/grdl/git-get";
