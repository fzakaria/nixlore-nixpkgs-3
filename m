From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/47] llama-swap: fix appending to ldflags array
Date: Wed, 23 Dec 2026 17:30:19 +0000
Message-ID: <606552.patch.1b2881d7f3ec@nixpkgs.nixlore.dev>
In-Reply-To: <606552@nixpkgs.nixlore.dev>
References: <606552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606552/commits/1b2881d7f3ec37093e1c660e4afcf519c055f605
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ll/llama-swap/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ll/llama-swap/package.nix b/pkgs/by-name/ll/llama-swap/package.nix
index cce9d0999132..e8164c2d2742 100644
--- a/pkgs/by-name/ll/llama-swap/package.nix
+++ b/pkgs/by-name/ll/llama-swap/package.nix
@@ -77,8 +77,8 @@ buildGo127Module (finalAttrs: {
 
   preBuild = ''
     # ldflags based on metadata from git and source
-    ldflags+=" -X main.commit=$(cat COMMIT)"
-    ldflags+=" -X main.date=$(cat SOURCE_DATE_EPOCH)"
+    ldflags+=("-X main.commit=$(cat COMMIT)")
+    ldflags+=("-X main.date=$(cat SOURCE_DATE_EPOCH)")
 
     ${lib.optionalString withUI ''
       # copy for go:embed in internal/server/ui_embed.go
