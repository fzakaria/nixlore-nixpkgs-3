From: "Ricardo M. Correia" <rcorreia@wizy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] make-initrd.sh: Fix extracting initrd as non-root user
Date: Thu, 05 Dec 2013 01:36:17 +0000
Message-ID: <1326.patch.19c7c2801bb1@nixpkgs.nixlore.dev>
In-Reply-To: <1326@nixpkgs.nixlore.dev>
References: <1326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1326/commits/19c7c2801bb14e903cd3e9b94370a26472e5bafe
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A non-root user cannot extract cpio archives that have read-only directories
with subdirectories or files unless these files appear in the archive
before the read-only directory.

The fix is to pass the -depth option to find, so that the contents of
directories get archived before the directories.
---
 pkgs/build-support/kernel/make-initrd.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/kernel/make-initrd.sh b/pkgs/build-support/kernel/make-initrd.sh
index f6cadaf02819..e4fc4b3c1cf7 100644
--- a/pkgs/build-support/kernel/make-initrd.sh
+++ b/pkgs/build-support/kernel/make-initrd.sh
@@ -36,7 +36,7 @@ storePaths=$(perl $pathsFromGraph closure-*)
 
 # Put the closure in a gzipped cpio archive.
 mkdir -p $out
-(cd root && find * -print0 | cpio -o -H newc --null | $compressor > $out/initrd)
+(cd root && find * -print0 -depth | cpio -o -H newc --null | $compressor > $out/initrd)
 
 if [ -n "$makeUInitrd" ]; then
     mv $out/initrd $out/initrd.gz
