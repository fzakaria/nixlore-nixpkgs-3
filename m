From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/47] immich-go: enable structuredAttrs
Date: Wed, 23 Dec 2026 17:30:36 +0000
Message-ID: <606552.patch.019c91375c01@nixpkgs.nixlore.dev>
In-Reply-To: <606552@nixpkgs.nixlore.dev>
References: <606552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606552/commits/019c91375c01d6d073d1255676e4f38c0eb8eb55
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/immich-go/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/im/immich-go/package.nix b/pkgs/by-name/im/immich-go/package.nix
index 9dc8babd6be0..61f0af59130b 100644
--- a/pkgs/by-name/im/immich-go/package.nix
+++ b/pkgs/by-name/im/immich-go/package.nix
@@ -44,8 +44,8 @@ buildGoModule (finalAttrs: {
   ];
 
   preBuild = ''
-    ldflags+=" -X github.com/simulot/immich-go/Commit=$(cat COMMIT)"
-    ldflags+=" -X github.com/simulot/immich-go/Date=$(cat SOURCE_DATE)"
+    ldflags+=("-X github.com/simulot/immich-go/Commit=$(cat COMMIT)")
+    ldflags+=("-X github.com/simulot/immich-go/Date=$(cat SOURCE_DATE)")
   '';
 
   __darwinAllowLocalNetworking = true;
@@ -63,6 +63,8 @@ buildGoModule (finalAttrs: {
     };
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Immich client tool for bulk-uploads";
     longDescription = ''
