From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libeufin: remove all .git entries from src
Date: Thu, 17 Dec 2026 10:00:44 +0000
Message-ID: <603615.patch.7ac3fb4f2799@nixpkgs.nixlore.dev>
In-Reply-To: <603615@nixpkgs.nixlore.dev>
References: <603615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603615/commits/7ac3fb4f279918f22b610830999f9e2d8594401a
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For consistency with the behaviour when using fetchgit without
leaveDotGit, remove all .git directory entries from the source output,
not just the one at the root of the source directory.
---
 pkgs/by-name/li/libeufin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libeufin/package.nix b/pkgs/by-name/li/libeufin/package.nix
index 16e128d8670c..867626735c95 100644
--- a/pkgs/by-name/li/libeufin/package.nix
+++ b/pkgs/by-name/li/libeufin/package.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchgit {
     url = "https://git.taler.net/libeufin.git/";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bt1NBoiN52CX2Itg8lQ/b0V/MZulBTaD8luNlH4Mwss=";
+    hash = "sha256-CCIWmdThOsl3aKKzP5EYzbaLUIVczxUCwS6BzJC9YXA=";
     fetchSubmodules = true;
     leaveDotGit = true; # required for correct submodule fetching
     # Save the HEAD short commit hash in a file so it can be retrieved later for versioning.
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
     postFetch = ''
       pushd $out
       git rev-parse HEAD > ./libeufin-common/src/main/resources/HEAD.txt
-      rm -rf .git
+      find -name .git -prune -exec rm -rf {} +
       popd
     '';
   };
