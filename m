From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/47] openlist: enable structuredAttrs
Date: Wed, 23 Dec 2026 17:30:45 +0000
Message-ID: <606552.patch.566fb5814187@nixpkgs.nixlore.dev>
In-Reply-To: <606552@nixpkgs.nixlore.dev>
References: <606552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606552/commits/566fb58141872c525816b5371e56b9d6d420557f
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openlist/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openlist/package.nix b/pkgs/by-name/op/openlist/package.nix
index 0f1d555f0889..0deab82a4bc5 100644
--- a/pkgs/by-name/op/openlist/package.nix
+++ b/pkgs/by-name/op/openlist/package.nix
@@ -61,8 +61,8 @@ buildGoModule (finalAttrs: {
   '';
 
   preBuild = ''
-    ldflags+=" -X \"github.com/OpenListTeam/OpenList/v4/internal/conf.BuiltAt=$(<SOURCE_DATE_EPOCH)\""
-    ldflags+=" -X github.com/OpenListTeam/OpenList/v4/internal/conf.GitCommit=$(<COMMIT)"
+    ldflags+=("-X \"github.com/OpenListTeam/OpenList/v4/internal/conf.BuiltAt=$(<SOURCE_DATE_EPOCH)\"")
+    ldflags+=("-X github.com/OpenListTeam/OpenList/v4/internal/conf.GitCommit=$(<COMMIT)")
   '';
 
   preCheck = lib.optionalString stdenv.hostPlatform.isDarwin ''
@@ -98,6 +98,8 @@ buildGoModule (finalAttrs: {
 
   passthru.updateScript = lib.getExe (callPackage ./update.nix { });
 
+  __structuredAttrs = true;
+
   meta = {
     description = "AList Fork to Anti Trust Crisis";
     homepage = "https://github.com/OpenListTeam/OpenList";
