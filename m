From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] gn: src: ensure .git is always cleared with postCheckout
Date: Mon, 21 Dec 2026 21:33:43 +0000
Message-ID: <605724.patch.38664b730e8c@nixpkgs.nixlore.dev>
In-Reply-To: <605724@nixpkgs.nixlore.dev>
References: <605724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605724/commits/38664b730e8c7beebb8fe8951f8be21ab02c99e2
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gn/package.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gn/gn/package.nix b/pkgs/by-name/gn/gn/package.nix
index b3f154d00ab1..aa9149623f91 100644
--- a/pkgs/by-name/gn/gn/package.nix
+++ b/pkgs/by-name/gn/gn/package.nix
@@ -25,14 +25,20 @@ stdenv.mkDerivation {
   src = fetchgit {
     url = "https://gn.googlesource.com/gn";
     inherit rev hash;
-    leaveDotGit = true;
+    leaveDotGit = false;
     deepClone = true;
-    postFetch = ''
-      cd "$out"
+    # deepClone used to imply fetchTags in nix-prefetch-git (fetchgit)'s implementation.
+    # Such behaviour was dropped when leaveDotGit == false following the introduction of postCheckout.
+    # `git describe` need tags when the tag is not specified,
+    # so set manually.
+    # TODO(@ShamrockLee): Count the revision without `git describe` and disable fetchTags.
+    fetchTags = true;
+    postCheckout = ''
+      pushd "$out"
       mkdir .nix-files
       git rev-parse --short=12 HEAD > .nix-files/REV_SHORT
       git describe --match initial-commit | cut -d- -f3 > .nix-files/REV_NUM
-      find "$out" -name .git -print0 | xargs -0 rm -rf
+      popd
     '';
   };
 
