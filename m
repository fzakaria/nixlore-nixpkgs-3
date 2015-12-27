From: "Wei-Ming Yang" <rick68@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix fetchgit problem
Date: Sun, 27 Dec 2015 11:01:46 +0000
Message-ID: <11975.patch.10123bc7368a@nixpkgs.nixlore.dev>
In-Reply-To: <11975@nixpkgs.nixlore.dev>
References: <11975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11975/commits/10123bc7368a6e9baa2aa8b243a84dd33d9d10a0
X-GitHub-Login: rick68
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fetchgit` does not only remove `.git` directory, but also `.gitignore` file
---
 pkgs/build-support/fetchgit/nix-prefetch-git | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchgit/nix-prefetch-git b/pkgs/build-support/fetchgit/nix-prefetch-git
index fbefba5ccc0e..a84beceb50e0 100755
--- a/pkgs/build-support/fetchgit/nix-prefetch-git
+++ b/pkgs/build-support/fetchgit/nix-prefetch-git
@@ -264,7 +264,7 @@ clone_user_rev() {
     eval "$NIX_PREFETCH_GIT_CHECKOUT_HOOK"
     if test -z "$leaveDotGit"; then
         echo "removing \`.git'..." >&2
-        find $dir -name .git\* | xargs rm -rf
+        find $dir -name .git | xargs rm -rf
     else
         find $dir -name .git | while read gitdir; do
             make_deterministic_repo "$(readlink -f "$gitdir/..")"
