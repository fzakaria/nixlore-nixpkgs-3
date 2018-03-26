From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xfsprogs: replace glibc-2.27 patch w/upstream variant
Date: Mon, 26 Mar 2018 19:54:31 +0000
Message-ID: <37888.patch.06e093c270f0@nixpkgs.nixlore.dev>
In-Reply-To: <37888@nixpkgs.nixlore.dev>
References: <37888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37888/commits/06e093c270f01981ff1b835bc995425adbdeea79
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This version also works w/musl :)

https://git.kernel.org/pub/scm/fs/xfs/xfsprogs-dev.git/patch/?id=8041435de7ed028a27ecca64302945ad455c69a6
---
 .../filesystems/xfsprogs/glibc-2.27.patch     | 66 ++++++++++++-------
 1 file changed, 41 insertions(+), 25 deletions(-)

diff --git a/pkgs/tools/filesystems/xfsprogs/glibc-2.27.patch b/pkgs/tools/filesystems/xfsprogs/glibc-2.27.patch
index 757ea81c9279..1f398b1daa85 100644
--- a/pkgs/tools/filesystems/xfsprogs/glibc-2.27.patch
+++ b/pkgs/tools/filesystems/xfsprogs/glibc-2.27.patch
@@ -1,37 +1,53 @@
-diff -Naur a/io/copy_file_range.c b/io/copy_file_range.c
---- a/io/copy_file_range.c	1969-12-31 19:00:01.000000000 -0500
-+++ b/io/copy_file_range.c	2018-02-26 07:39:21.533535821 -0500
-@@ -42,24 +42,6 @@
+From 8041435de7ed028a27ecca64302945ad455c69a6 Mon Sep 17 00:00:00 2001
+From: "Darrick J. Wong" <darrick.wong@oracle.com>
+Date: Mon, 5 Feb 2018 14:38:02 -0600
+Subject: xfs_io: fix copy_file_range symbol name collision
+
+glibc 2.27 has a copy_file_range wrapper, so we need to change our
+internal function out of the way to avoid compiler warnings.
+
+Reported-by: fredrik@crux.nu
+Signed-off-by: Darrick J. Wong <darrick.wong@oracle.com>
+Reviewed-by: Eric Sandeen <sandeen@redhat.com>
+Signed-off-by: Eric Sandeen <sandeen@sandeen.net>
+---
+ io/copy_file_range.c | 11 ++++++++---
+ 1 file changed, 8 insertions(+), 3 deletions(-)
+
+diff --git a/io/copy_file_range.c b/io/copy_file_range.c
+index d1dfc5a..99fba20 100644
+--- a/io/copy_file_range.c
++++ b/io/copy_file_range.c
+@@ -42,13 +42,18 @@ copy_range_help(void)
  "));
  }
  
--static loff_t
++/*
++ * Issue a raw copy_file_range syscall; for our test program we don't want the
++ * glibc buffered copy fallback.
++ */
+ static loff_t
 -copy_file_range(int fd, loff_t *src, loff_t *dst, size_t len)
--{
--	loff_t ret;
--
--	do {
--		ret = syscall(__NR_copy_file_range, fd, src, file->fd, dst, len, 0);
--		if (ret == -1) {
--			perror("copy_range");
--			return errno;
--		} else if (ret == 0)
--			break;
--		len -= ret;
--	} while (len > 0);
--
--	return 0;
--}
--
- static off64_t
- copy_src_filesize(int fd)
++copy_file_range_cmd(int fd, loff_t *src, loff_t *dst, size_t len)
  {
-@@ -130,7 +112,7 @@
+ 	loff_t ret;
+ 
+ 	do {
+-		ret = syscall(__NR_copy_file_range, fd, src, file->fd, dst, len, 0);
++		ret = syscall(__NR_copy_file_range, fd, src, file->fd, dst,
++				len, 0);
+ 		if (ret == -1) {
+ 			perror("copy_range");
+ 			return errno;
+@@ -130,7 +135,7 @@ copy_range_f(int argc, char **argv)
  		copy_dst_truncate();
  	}
  
 -	ret = copy_file_range(fd, &src, &dst, len);
-+	ret = copy_file_range(fd, &src, file->fd, &dst, len, 0);
++	ret = copy_file_range_cmd(fd, &src, &dst, len);
  	close(fd);
  	return ret;
  }
+-- 
+cgit v1.1
+
