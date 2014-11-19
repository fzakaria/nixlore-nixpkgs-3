From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <vcunat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/80] stdenv lib64-moving: fail instead of overwriting
Date: Wed, 19 Nov 2014 17:06:23 +0000
Message-ID: <5052.patch.8e44ae5bd448@nixpkgs.nixlore.dev>
In-Reply-To: <5052@nixpkgs.nixlore.dev>
References: <5052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5052/commits/8e44ae5bd4489c1c8342b43687e7026b2e521b21
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Silent overwriting is dangerous and it bit us straightaway on gcc_multi.
https://github.com/NixOS/nixpkgs/commit/51f1b4ec48d5
---
 pkgs/build-support/setup-hooks/move-lib64.sh | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/setup-hooks/move-lib64.sh b/pkgs/build-support/setup-hooks/move-lib64.sh
index 46c90fcea6bd..7724be369c9c 100644
--- a/pkgs/build-support/setup-hooks/move-lib64.sh
+++ b/pkgs/build-support/setup-hooks/move-lib64.sh
@@ -3,6 +3,7 @@
 # $output/lib. The rationale is that lib64 directories are unnecessary
 # in Nix (since 32-bit and 64-bit builds of a package are in different
 # store paths anyway).
+# If the move would overwrite anything, it should fail on rmdir.
 
 fixupOutputHooks+=(_moveLib64)
 
@@ -13,7 +14,7 @@ _moveLib64() {
     mkdir -p $prefix/lib
     shopt -s dotglob
     for i in $prefix/lib64/*; do
-        mv "$i" $prefix/lib
+        mv --no-clobber "$i" $prefix/lib
     done
     shopt -u dotglob
     rmdir $prefix/lib64
