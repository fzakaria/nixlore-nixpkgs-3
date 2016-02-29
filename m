From: =?utf-8?q?Val=C3=A9rian_Galliat?= <val@codejam.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-prefetch-git: add a --dry-run flag
Date: Mon, 29 Feb 2016 03:41:18 +0000
Message-ID: <13563.patch.a9f4d2a1ac5d@nixpkgs.nixlore.dev>
In-Reply-To: <13563@nixpkgs.nixlore.dev>
References: <13563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13563/commits/a9f4d2a1ac5d3b6998785c07587c8c8435ec370e
X-GitHub-Login: valeriangalliat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows running nix-prefetch-git without touching the Nix database.

Without this, running nix-prefetch-git in a nix-shell --pure or in a nix-build
phase would result in the following error, caused by the nix-store call:

    Nix database directory ‘/nix/var/nix/db’ is not writable: Permission denied
---
 pkgs/build-support/fetchgit/nix-prefetch-git | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/fetchgit/nix-prefetch-git b/pkgs/build-support/fetchgit/nix-prefetch-git
index 22a241d5e0e8..c9c2472000bd 100755
--- a/pkgs/build-support/fetchgit/nix-prefetch-git
+++ b/pkgs/build-support/fetchgit/nix-prefetch-git
@@ -41,6 +41,7 @@ Options:
       --no-deepClone  Make a shallow clone of just the required ref.
       --leave-dotGit  Keep the .git directories.
       --fetch-submodules Fetch submodules.
+      --dry-run       Do not actually store the repository.
       --builder       Clone as fetchgit does, but url, rev, and out option are mandatory.
 "
     exit 1
@@ -61,6 +62,7 @@ for arg; do
             --no-deepClone) deepClone=false;;
             --leave-dotGit) leaveDotGit=true;;
             --fetch-submodules) fetchSubmodules=true;;
+            --dry-run) dryRun=true;;
             --builder) builder=true;;
             --help) usage; exit;;
             *)
@@ -371,8 +373,10 @@ else
         # Compute the hash.
         hash=$(nix-hash --type $hashType --base32 $tmpFile)
 
-        # Add the downloaded file to the Nix store.
-        finalPath=$(nix-store --add-fixed --recursive "$hashType" "$tmpFile")
+        if test -z "$dryRun"; then
+            # Add the downloaded file to the Nix store.
+            finalPath=$(nix-store --add-fixed --recursive "$hashType" "$tmpFile")
+        fi
 
         if test -n "$expHash" -a "$expHash" != "$hash"; then
             print_metadata
