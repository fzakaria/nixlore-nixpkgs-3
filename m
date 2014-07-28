From: "Georges Dubus" <georges.dubus@compiletoi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Made fetchgit with leaveDotGit deterministic
Date: Mon, 28 Jul 2014 07:40:13 +0000
Message-ID: <3392.patch.4aab16fdb5eb@nixpkgs.nixlore.dev>
In-Reply-To: <3392@nixpkgs.nixlore.dev>
References: <3392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3392/commits/4aab16fdb5eb65414f3fdc9b14b2403863a6bff3
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There was a few files containing timestamp, so we now remove them.

It shouldn't be a problem for logs. However, index might be. Anyway,
that's better than nothing.
---
 pkgs/build-support/fetchgit/nix-prefetch-git | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/build-support/fetchgit/nix-prefetch-git b/pkgs/build-support/fetchgit/nix-prefetch-git
index bd1d8b5c1af0..4ddf8a4cb9f3 100755
--- a/pkgs/build-support/fetchgit/nix-prefetch-git
+++ b/pkgs/build-support/fetchgit/nix-prefetch-git
@@ -226,6 +226,9 @@ clone_user_rev() {
     if test -z "$leaveDotGit"; then
 	echo "removing \`.git'..." >&2
         find $dir -name .git\* | xargs rm -rf
+    else
+        # The logs and index contain timestamps
+        find $dir -name .git | xargs -I {} rm -rf {}/logs {}/index
     fi
 }
 
