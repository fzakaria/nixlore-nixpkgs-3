From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-prefetch-git: set deepClone if leaveDotGit is set
Date: Sun, 07 Dec 2014 20:04:42 +0000
Message-ID: <5252.patch.8b1a154f6a6a@nixpkgs.nixlore.dev>
In-Reply-To: <5252@nixpkgs.nixlore.dev>
References: <5252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5252/commits/8b1a154f6a6a33c67466f0654d1ea537f2e7cb25
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without deepClone, things like "git describe" doesn't work. To make
leaveDotGit more useful, this commit enables deepClone if leaveDotGit is
set.

You can still disable deepClone by adding --no-deepClone after the
--leave-dotGit flag. No such option exist for fetchgit though, but I
think there is little reason to skip the deepClone if you have
set leaveDotGit.

Update the hash of libcouchbase, the only package in nixpkgs that uses
leaveDotGit.
---
 pkgs/build-support/fetchgit/nix-prefetch-git        | 3 ++-
 pkgs/development/libraries/libcouchbase/default.nix | 2 +-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/fetchgit/nix-prefetch-git b/pkgs/build-support/fetchgit/nix-prefetch-git
index 01605b35ef32..c118874f9d19 100755
--- a/pkgs/build-support/fetchgit/nix-prefetch-git
+++ b/pkgs/build-support/fetchgit/nix-prefetch-git
@@ -19,6 +19,7 @@ if test "$leaveDotGit" != 1; then
     leaveDotGit=
 else
     leaveDotGit=true
+    deepClone=true
 fi
 
 
@@ -33,7 +34,7 @@ for arg; do
             --hash) argfun=set_hashType;;
             --deepClone) deepClone=true;;
             --no-deepClone) deepClone=false;;
-            --leave-dotGit) leaveDotGit=true;;
+            --leave-dotGit) leaveDotGit=true; deepClone=true;;
             --fetch-submodules) fetchSubmodules=true;;
             --builder) builder=true;;
             *)
diff --git a/pkgs/development/libraries/libcouchbase/default.nix b/pkgs/development/libraries/libcouchbase/default.nix
index a29107c38967..180ddaffedd7 100644
--- a/pkgs/development/libraries/libcouchbase/default.nix
+++ b/pkgs/development/libraries/libcouchbase/default.nix
@@ -6,7 +6,7 @@ stdenv.mkDerivation {
   src = fetchgit {
     url = "https://github.com/couchbase/libcouchbase.git";
     rev = "bd3a20f9e18a69dca199134956fd4ad3e1b80ca8";
-    sha256 = "0gimvfxvbmhm6zy4vgs2630ygilhryxl8apfmv3iqs23pafwzm8r";
+    sha256 = "1a1hg9zvnl1icw59xib5wnk3s120isf8c5awm8id6icvhxjv40hd";
     leaveDotGit = true;
   };
 
