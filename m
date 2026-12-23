From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/47] tcld: enable structuredAttrs
Date: Wed, 23 Dec 2026 17:30:58 +0000
Message-ID: <606552.patch.1cdffe0a841e@nixpkgs.nixlore.dev>
In-Reply-To: <606552@nixpkgs.nixlore.dev>
References: <606552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606552/commits/1cdffe0a841e6071fa5796c6408341482a8539ea
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tc/tcld/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tc/tcld/package.nix b/pkgs/by-name/tc/tcld/package.nix
index 1835af38f7d4..89dbfed9c5f5 100644
--- a/pkgs/by-name/tc/tcld/package.nix
+++ b/pkgs/by-name/tc/tcld/package.nix
@@ -39,8 +39,8 @@ buildGoModule (finalAttrs: {
 
   # ldflags based on metadata from git.
   preBuild = ''
-    ldflags+=" -X=github.com/temporalio/tcld/app.date=$(cat SOURCE_DATE_EPOCH)"
-    ldflags+=" -X=github.com/temporalio/tcld/app.commit=$(cat COMMIT)"
+    ldflags+=("-X=github.com/temporalio/tcld/app.date=$(cat SOURCE_DATE_EPOCH)")
+    ldflags+=("-X=github.com/temporalio/tcld/app.commit=$(cat COMMIT)")
   '';
 
   # FIXME: Remove after https://github.com/temporalio/tcld/pull/447 lands.
@@ -64,6 +64,8 @@ buildGoModule (finalAttrs: {
 
   passthru.updateScript = nix-update-script { };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Temporal cloud cli";
     homepage = "https://www.github.com/temporalio/tcld";
