From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/47] process-compose: enable structuredAttrs
Date: Wed, 23 Dec 2026 17:30:49 +0000
Message-ID: <606552.patch.40c4502344e0@nixpkgs.nixlore.dev>
In-Reply-To: <606552@nixpkgs.nixlore.dev>
References: <606552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606552/commits/40c4502344e04812e3634bad21ff19e2b4967138
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/process-compose/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/process-compose/package.nix b/pkgs/by-name/pr/process-compose/package.nix
index 95074aa6341e..d07fdfa0160f 100644
--- a/pkgs/by-name/pr/process-compose/package.nix
+++ b/pkgs/by-name/pr/process-compose/package.nix
@@ -32,8 +32,8 @@ buildGoModule (finalAttrs: {
 
   # ldflags based on metadata from git and source
   preBuild = ''
-    ldflags+=" -X ${config-module}.Commit=$(cat COMMIT)"
-    ldflags+=" -X ${config-module}.Date=$(cat SOURCE_DATE_EPOCH)"
+    ldflags+=("-X ${config-module}.Commit=$(cat COMMIT)")
+    ldflags+=("-X ${config-module}.Date=$(cat SOURCE_DATE_EPOCH)")
   '';
 
   ldflags = [
@@ -57,6 +57,8 @@ buildGoModule (finalAttrs: {
       --fish <($out/bin/process-compose completion fish)
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Simple and flexible scheduler and orchestrator to manage non-containerized applications";
     homepage = "https://github.com/F1bonacc1/process-compose";
