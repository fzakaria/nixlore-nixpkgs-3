From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nix-prefetch-git: match refs literally instead of building a sed script
Date: Wed, 09 Dec 2026 14:15:31 +0000
Message-ID: <599855.patch.5d62f1baa137@nixpkgs.nixlore.dev>
In-Reply-To: <599855@nixpkgs.nixlore.dev>
References: <599855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599855/commits/5d62f1baa13769257f9d1bcc2185dc3fc1944bdf
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchgit/nix-prefetch-git | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/fetchgit/nix-prefetch-git b/pkgs/build-support/fetchgit/nix-prefetch-git
index 5091980cda8d..0468936738fd 100755
--- a/pkgs/build-support/fetchgit/nix-prefetch-git
+++ b/pkgs/build-support/fetchgit/nix-prefetch-git
@@ -139,13 +139,13 @@ init_remote(){
 # Return the reference of an hash if it exists on the remote repository.
 ref_from_hash(){
     local hash=$1
-    git ls-remote origin | sed -n "\,$hash\t, { s,\(.*\)\t\(.*\),\2,; p; q}"
+    git ls-remote origin | awk -F'\t' -v hash="$hash" '$1 == hash { print $2; exit }'
 }
 
 # Return the hash of a reference if it exists on the remote repository.
 hash_from_ref(){
     local ref=$1
-    git ls-remote origin | sed -n "\,\t$ref, { s,\(.*\)\t\(.*\),\1,; p; q}"
+    git ls-remote origin | awk -F'\t' -v ref="$ref" '$2 == ref { print $1; exit }'
 }
 
 # Returns a name based on the url and reference
