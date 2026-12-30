From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/26] broot: fix missing shell completions
Date: Wed, 30 Dec 2026 12:30:06 +0000
Message-ID: <609411.patch.4dbd9c7c6aa0@nixpkgs.nixlore.dev>
In-Reply-To: <609411@nixpkgs.nixlore.dev>
References: <609411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609411/commits/4dbd9c7c6aa0b98e7f403098373708f417e26c0b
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
