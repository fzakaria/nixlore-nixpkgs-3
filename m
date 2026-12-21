From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] gn: src: count revisions without git describe
Date: Mon, 21 Dec 2026 21:33:44 +0000
Message-ID: <605724.patch.6ebf96efcf67@nixpkgs.nixlore.dev>
In-Reply-To: <605724@nixpkgs.nixlore.dev>
References: <605724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605724/commits/6ebf96efcf67b823ec9d6d5ab512244907221d0e
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gn/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/gn/gn/package.nix b/pkgs/by-name/gn/gn/package.nix
index aa9149623f91..740da171523a 100644
--- a/pkgs/by-name/gn/gn/package.nix
+++ b/pkgs/by-name/gn/gn/package.nix
@@ -27,17 +27,17 @@ stdenv.mkDerivation {
     inherit rev hash;
     leaveDotGit = false;
     deepClone = true;
-    # deepClone used to imply fetchTags in nix-prefetch-git (fetchgit)'s implementation.
-    # Such behaviour was dropped when leaveDotGit == false following the introduction of postCheckout.
-    # `git describe` need tags when the tag is not specified,
-    # so set manually.
-    # TODO(@ShamrockLee): Count the revision without `git describe` and disable fetchTags.
-    fetchTags = true;
     postCheckout = ''
       pushd "$out"
       mkdir .nix-files
       git rev-parse --short=12 HEAD > .nix-files/REV_SHORT
-      git describe --match initial-commit | cut -d- -f3 > .nix-files/REV_NUM
+      # Resemble the upstream-provided `git describe` command:
+      #   git describe --match initial-commit | cut -d- -f3
+      # by counting revisions to avoid the non-reproducible `fetchTags = true`.
+      # Subtract by one to exclude initial-commit.
+      # See the function `GenerateLastCommitPosition()` in the source file `build/gen.py`.
+      revCount=$(git rev-list --count HEAD)
+      echo "$((revCount-1))" > .nix-files/REV_NUM
       popd
     '';
   };
