From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/26] broot: fix missing shell completions
Date: Wed, 30 Dec 2026 12:30:07 +0000
Message-ID: <609411.patch.ef908fc0a45d@nixpkgs.nixlore.dev>
In-Reply-To: <609411@nixpkgs.nixlore.dev>
References: <609411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609411/commits/ef908fc0a45db67646647e304997242cf8d52bc5
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/br/broot/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/br/broot/package.nix b/pkgs/by-name/br/broot/package.nix
index 6ec6a212f203..5700c1e35450 100644
--- a/pkgs/by-name/br/broot/package.nix
+++ b/pkgs/by-name/br/broot/package.nix
@@ -59,7 +59,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ''
     + ''
       # install shell completion files
-      OUT_DIR=$releaseDir/build/broot-*/out
+      OUT_DIR=$releaseDir/build/broot/*/out
 
       installShellCompletion --bash $OUT_DIR/{br,broot}.bash
       installShellCompletion --fish $OUT_DIR/{br,broot}.fish
