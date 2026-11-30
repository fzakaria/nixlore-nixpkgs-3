From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] fetchgit: remove unused script
Date: Mon, 30 Nov 2026 16:43:29 +0000
Message-ID: <595660.patch.19d995c069db@nixpkgs.nixlore.dev>
In-Reply-To: <595660@nixpkgs.nixlore.dev>
References: <595660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595660/commits/19d995c069dbdb8b2e066363325e929fdec0f68e
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261130164329.USocBqvtOUpZEFAfczS_sDvfFNDcDPo7JS-rlxKroKg@z>

The `deterministic-git` script in the fetchgit directory doesn't seem to
be used or referenced anywhere at all, so remove it.
---
 pkgs/build-support/fetchgit/deterministic-git | 45 -------------------
 1 file changed, 45 deletions(-)
 delete mode 100755 pkgs/build-support/fetchgit/deterministic-git

diff --git a/pkgs/build-support/fetchgit/deterministic-git b/pkgs/build-support/fetchgit/deterministic-git
deleted file mode 100755
index 67f585559116..000000000000
--- a/pkgs/build-support/fetchgit/deterministic-git
+++ /dev/null
@@ -1,45 +0,0 @@
-#!/bin/sh
-
-# some git commands print to stdout, which would contaminate our JSON output
-clean_git(){
-    git "$@" >&2
-}
-
-# Remove all remote branches, remove tags not reachable from HEAD, do a full
-# repack and then garbage collect unreferenced objects.
-make_deterministic_repo(){
-    local repo="$1"
-
-    # run in sub-shell to not touch current working directory
-    (
-    cd "$repo"
-    # Remove files that contain timestamps or otherwise have non-deterministic
-    # properties.
-    rm -rf .git/logs/ .git/hooks/ .git/index .git/FETCH_HEAD .git/ORIG_HEAD \
-        .git/refs/remotes/origin/HEAD .git/config
-
-    # Remove all remote branches.
-    git branch -r | while read -r branch; do
-        clean_git branch -rD "$branch"
-    done
-
-    # Remove tags not reachable from HEAD. If we're exactly on a tag, don't
-    # delete it.
-    maybe_tag=$(git tag --points-at HEAD)
-    git tag --contains HEAD | while read -r tag; do
-        if [ "$tag" != "$maybe_tag" ]; then
-            clean_git tag -d "$tag"
-        fi
-    done
-
-    # Do a full repack. Must run single-threaded, or else we lose determinism.
-    clean_git config pack.threads 1
-    clean_git repack -A -d -f
-    rm -f .git/config
-
-    # Garbage collect unreferenced objects.
-    # Note: --keep-largest-pack prevents non-deterministic ordering of packs
-    #   listed in .git/objects/info/packs by only using a single pack
-    clean_git gc --prune=all --keep-largest-pack
-    )
-}
