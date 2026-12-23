From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] boulder: enable structuredAttrs
Date: Wed, 23 Dec 2026 18:00:55 +0000
Message-ID: <606563.patch.b7ee14fd06f8@nixpkgs.nixlore.dev>
In-Reply-To: <606563@nixpkgs.nixlore.dev>
References: <606563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606563/commits/b7ee14fd06f85e1f15a8549139d8895f658d0695
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/boulder/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bo/boulder/package.nix b/pkgs/by-name/bo/boulder/package.nix
index 9f0550a1884c..c9d81e4e1b46 100644
--- a/pkgs/by-name/bo/boulder/package.nix
+++ b/pkgs/by-name/bo/boulder/package.nix
@@ -43,8 +43,8 @@ buildGoModule (finalAttrs: {
   ];
 
   preBuild = ''
-    ldflags+=" -X \"github.com/letsencrypt/boulder/core.BuildID=${finalAttrs.version} +$(cat COMMIT)\""
-    ldflags+=" -X \"github.com/letsencrypt/boulder/core.BuildTime=$(date -u -d @0)\""
+    ldflags+=("-X \"github.com/letsencrypt/boulder/core.BuildID=${finalAttrs.version} +$(cat COMMIT)\"")
+    ldflags+=("-X \"github.com/letsencrypt/boulder/core.BuildTime=$(date -u -d @0)\"")
   '';
 
   __darwinAllowLocalNetworking = true;
@@ -329,7 +329,7 @@ buildGoModule (finalAttrs: {
   ];
 
   checkFlags = [
-    "-skip ${lib.strings.concatStringsSep "|" finalAttrs.disabledTests}"
+    "-skip=${lib.strings.concatStringsSep "|" finalAttrs.disabledTests}"
   ];
 
   postInstall = ''
@@ -346,6 +346,8 @@ buildGoModule (finalAttrs: {
     updateScript = nix-update-script { };
   };
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://github.com/letsencrypt/boulder";
     description = "ACME-based certificate authority, written in Go";
