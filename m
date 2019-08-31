From: "Silvan Mosberger" <infinisil@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-prefetch-git: Remove some pack file non-determinism
Date: Sat, 31 Aug 2019 00:24:16 +0000
Message-ID: <67805.patch.89636b9a5e23@nixpkgs.nixlore.dev>
In-Reply-To: <67805@nixpkgs.nixlore.dev>
References: <67805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67805/commits/89636b9a5e233708db27afdafadbefd85457efb4
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchgit/nix-prefetch-git | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchgit/nix-prefetch-git b/pkgs/build-support/fetchgit/nix-prefetch-git
index b447911ab8d3..931be1a37007 100755
--- a/pkgs/build-support/fetchgit/nix-prefetch-git
+++ b/pkgs/build-support/fetchgit/nix-prefetch-git
@@ -265,7 +265,9 @@ make_deterministic_repo(){
     rm -f .git/config
 
     # Garbage collect unreferenced objects.
-    git gc --prune=all
+    # Note: --keep-largest-pack prevents non-deterministic ordering of packs
+    #   listed in .git/objects/info/packs by only using a single pack
+    git gc --prune=all --keep-largest-pack
     )
 }
 
