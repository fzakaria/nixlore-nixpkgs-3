From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libeufin: simplify src fetching with postCheckout
Date: Thu, 17 Dec 2026 10:00:45 +0000
Message-ID: <603615.patch.acb0846a248a@nixpkgs.nixlore.dev>
In-Reply-To: <603615@nixpkgs.nixlore.dev>
References: <603615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603615/commits/acb0846a248aab9a1f92150c3c20c38a3d5980d0
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use fetchgit's postCheckout hook to get Git metadata before the .git
directory entries are deleted, rather than using postFetch, which
requires using leaveDotGit then manually deleting the .git directory
entries as part of the hook.
---
 pkgs/by-name/li/libeufin/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/libeufin/package.nix b/pkgs/by-name/li/libeufin/package.nix
index 867626735c95..b458d1b10956 100644
--- a/pkgs/by-name/li/libeufin/package.nix
+++ b/pkgs/by-name/li/libeufin/package.nix
@@ -23,13 +23,10 @@ stdenv.mkDerivation (finalAttrs: {
     tag = "v${finalAttrs.version}";
     hash = "sha256-CCIWmdThOsl3aKKzP5EYzbaLUIVczxUCwS6BzJC9YXA=";
     fetchSubmodules = true;
-    leaveDotGit = true; # required for correct submodule fetching
     # Save the HEAD short commit hash in a file so it can be retrieved later for versioning.
-    # Delete .git folder for reproducibility (otherwise, the hash changes unexpectedly after fetching submodules)
-    postFetch = ''
+    postCheckout = ''
       pushd $out
       git rev-parse HEAD > ./libeufin-common/src/main/resources/HEAD.txt
-      find -name .git -prune -exec rm -rf {} +
       popd
     '';
   };
