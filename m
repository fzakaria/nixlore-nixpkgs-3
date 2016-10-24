From: "Tom Boettcher" <tboett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dockerTools: Fix loop typo.
Date: Mon, 24 Oct 2016 19:33:58 +0000
Message-ID: <19839.patch.30b09b862037@nixpkgs.nixlore.dev>
In-Reply-To: <19839@nixpkgs.nixlore.dev>
References: <19839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19839/commits/30b09b862037cf61c02e021c355846bbba07d253
X-GitHub-Login: tboettch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This typo was causing only a single layer to be de-duplicated,
rather than all parent layers.
---
 pkgs/build-support/docker/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
index b3db68a665dc..5f0a23853e4e 100644
--- a/pkgs/build-support/docker/default.nix
+++ b/pkgs/build-support/docker/default.nix
@@ -438,7 +438,7 @@ rec {
                      < image/repositories)
 
           for l in image/*/layer.tar; do
-            ls_tar image/*/layer.tar >> baseFiles
+            ls_tar $l >> baseFiles
           done
         fi
 
