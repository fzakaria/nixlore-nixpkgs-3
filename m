From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openbsd.makefs: fix size parsing on Linux
Date: Sun, 20 Dec 2026 20:29:47 +0000
Message-ID: <605189.patch.c99befe87a59@nixpkgs.nixlore.dev>
In-Reply-To: <605189@nixpkgs.nixlore.dev>
References: <605189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605189/commits/c99befe87a592a003da88f10bc75a866c4ff3fc7
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 .../bsd/openbsd/pkgs/makefs/compat.patch      | 283 +++---------------
 .../bsd/openbsd/pkgs/makefs/package.nix       |  37 ++-
 2 files changed, 77 insertions(+), 243 deletions(-)

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/makefs/compat.patch b/pkgs/os-specific/bsd/openbsd/pkgs/makefs/compat.patch
index 241a1c77f2fc..ee543b5db08b 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/makefs/compat.patch
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/makefs/compat.patch
@@ -1,163 +1,50 @@
-diff --git a/usr.sbin/makefs/cd9660.c b/usr.sbin/makefs/cd9660.c
-index 9fbcc5d0dbc..6b68508585a 100644
---- a/usr.sbin/makefs/cd9660.c
-+++ b/usr.sbin/makefs/cd9660.c
-@@ -97,6 +97,7 @@
-   */
- 
- #include <sys/queue.h>
-+#include <sys/param.h>
- 
- #include <string.h>
- #include <ctype.h>
-diff --git a/usr.sbin/makefs/cd9660.h b/usr.sbin/makefs/cd9660.h
-index f3b8d2238be..178ab84bf04 100644
---- a/usr.sbin/makefs/cd9660.h
-+++ b/usr.sbin/makefs/cd9660.h
-@@ -37,7 +37,7 @@
- #define _MAKEFS_CD9660_H
- 
- #include <sys/queue.h>
--#include <sys/endian.h>
-+#include <sys/param.h>
- 
- #include <assert.h>
- #include <errno.h>
-diff --git a/usr.sbin/makefs/cd9660/cd9660_conversion.c b/usr.sbin/makefs/cd9660/cd9660_conversion.c
-index d010c4002cf..6722891d77d 100644
---- a/usr.sbin/makefs/cd9660/cd9660_conversion.c
-+++ b/usr.sbin/makefs/cd9660/cd9660_conversion.c
-@@ -34,9 +34,9 @@
-  */
- #include "cd9660.h"
- 
--#define bswap16 swap16
--#define bswap32 swap32
--
-+#include <arpa/inet.h>
-+#define bswap16 htons
-+#define bswap32 htonl
- 
- static char cd9660_compute_gm_offset(time_t);
- 
-diff --git a/usr.sbin/makefs/cd9660/cd9660_strings.c b/usr.sbin/makefs/cd9660/cd9660_strings.c
-index dd0622e0f10..acc9006848b 100644
---- a/usr.sbin/makefs/cd9660/cd9660_strings.c
-+++ b/usr.sbin/makefs/cd9660/cd9660_strings.c
-@@ -34,6 +34,7 @@
-  */
- 
- #include <ctype.h>
-+#include <stdint.h>
- 
- #include "makefs.h"
- 
-diff --git a/usr.sbin/makefs/cd9660/iso.h b/usr.sbin/makefs/cd9660/iso.h
-index 3ed58d1dedc..96e7b96b35a 100644
---- a/usr.sbin/makefs/cd9660/iso.h
-+++ b/usr.sbin/makefs/cd9660/iso.h
-@@ -46,6 +46,8 @@
- #ifndef _ISOFS_CD9660_ISO_H_
- #define _ISOFS_CD9660_ISO_H_
- 
-+#include "compat.h"
-+
- #define ISODCL(from, to) (to - from + 1)
- 
- struct iso_volume_descriptor {
+diff --git a/usr.sbin/makefs/Makefile b/usr.sbin/makefs/Makefile
+--- a/usr.sbin/makefs/Makefile
++++ b/usr.sbin/makefs/Makefile
+@@ -19,8 +19,9 @@ MAN=	makefs.8
+-CPPFLAGS+=	-I${.CURDIR}
++CPPFLAGS+=	-I${.CURDIR} -I${.CURDIR}/include -include compat.h
+ #CPPFLAGS+=	-DMSDOSFS_DEBUG
+
+-DPADD+= ${LIBUTIL}
+-LDADD+= -lutil
++LDADD+= -lbsd
++SRCS+= fmt_scaled.c
++.PATH: ${.CURDIR}/../../lib/libutil
+
+ .PATH:	${.CURDIR}/cd9660 ${.CURDIR}/ffs ${.CURDIR}/msdos
+
 diff --git a/usr.sbin/makefs/compat.h b/usr.sbin/makefs/compat.h
 new file mode 100644
-index 00000000000..8cc830662bd
+index 00000000000..cced84d0a97
 --- /dev/null
 +++ b/usr.sbin/makefs/compat.h
-@@ -0,0 +1,73 @@
-+#pragma once
-+#ifndef __OpenBSD__
+@@ -0,0 +1,21 @@
++#include <sys/param.h>
++#include <sys/stat.h>
++#include <sys/types.h>
++#include <bsd/err.h>
++#include <bsd/stdlib.h>
++#include <byteswap.h>
 +#include <stdint.h>
-+#include <stddef.h>
-+#include <stdio.h>
-+#include <errno.h>
-+#include <stdlib.h>
++#include <time.h>
++
++#ifndef __daddr_t_defined
++typedef int64_t daddr_t;
++#endif
 +
-+#define u_int8_t uint8_t
-+#define u_int16_t uint16_t
-+#define u_int32_t uint32_t
-+#define u_int64_t uint64_t
-+typedef unsigned char u_char;
-+typedef unsigned short u_short;
-+typedef unsigned int u_int;
-+typedef unsigned long u_long;
-+typedef uint64_t dev_t;
-+typedef int64_t off_t;
 +#define __unused
 +#define __dead
 +#define pledge(x, y) 0
 +#define unveil(x, y) 0
 +#define srandom_deterministic srandom
-+#define     MAXBSIZE        (64 * 1024)
-+
-+static inline void errc(int status, int code, const char *fmt, ...) {
-+	// TODO
-+	printf("You're outta here!\n");
-+	exit(status);
-+}
-+
-+static inline void warnc(int code, const char *fmt, ...) {
-+	// TODO
-+	printf("You're outta here!\n");
-+}
-+
-+static inline int scan_scaled(char* number_w_scale, long long *result) {
-+	int number, fraction = 0;
-+	char scale[3];
-+	long long tresult;
-+	if (sscanf(number_w_scale, "%d.%1d%2s", &number, &fraction, &scale[0]) == 3 ||
-+	    sscanf(number_w_scale, "%d%2s", &number, &scale[0]) == 2) {
-+		tresult = number * 10 + fraction;
-+		switch (scale[0]) {
-+			case 'E':
-+				tresult *= 1024;
-+			case 'P':
-+				tresult *= 1024;
-+			case 'T':
-+				tresult *= 1024;
-+			case 'G':
-+				tresult *= 1024;
-+			case 'M':
-+				tresult *= 1024;
-+			case 'K':
-+				tresult *= 1024;
-+			case 'B':
-+			case ' ':
-+			case '\0':
-+				break;
-+			default:
-+				errno = EINVAL;
-+				return -1;
-+		}
-+		tresult /= 10;
-+		*result = tresult;
-+		return 0;
-+	} else {
-+		errno = EINVAL;
-+		return -1;
-+	}
-+}
-+#endif
++#define swap16 bswap_16
++#define swap32 bswap_32
++#define MAXBSIZE (64 * 1024)
 diff --git a/usr.sbin/makefs/ffs.c b/usr.sbin/makefs/ffs.c
-index b055c62a598..c99cbfef5a7 100644
 --- a/usr.sbin/makefs/ffs.c
 +++ b/usr.sbin/makefs/ffs.c
-@@ -198,7 +198,7 @@ ffs_parse_opts(const char *option, fsinfo_t *fsopts)
- 	if (strcmp(ffs_options[rv].name, "disklabel") == 0) {
- 		struct disklabel *dp;
- 
--		dp = getdiskbyname(buf);
-+		dp = NULL;
- 		if (dp == NULL)
- 			errx(1, "unknown disk type: %s", buf);
- 
-@@ -603,8 +603,8 @@ ffs_build_dinode1(struct ufs1_dinode *dinp, dirbuf_t *dbufp, fsnode *cur,
+@@ -604,8 +604,8 @@ ffs_build_dinode1(struct ufs1_dinode *dinp, dirbuf_t *dbufp, fsnode *cur,
  	dinp->di_mode = cur->inode->st.st_mode;
  	dinp->di_nlink = cur->inode->nlink;
  	dinp->di_size = cur->inode->st.st_size;
@@ -168,7 +55,7 @@ index b055c62a598..c99cbfef5a7 100644
  	dinp->di_uid = cur->inode->st.st_uid;
  	dinp->di_gid = cur->inode->st.st_gid;
  
-@@ -645,8 +645,8 @@ ffs_build_dinode2(struct ufs2_dinode *dinp, dirbuf_t *dbufp, fsnode *cur,
+@@ -646,8 +646,8 @@ ffs_build_dinode2(struct ufs2_dinode *dinp, dirbuf_t *dbufp, fsnode *cur,
  	dinp->di_mode = cur->inode->st.st_mode;
  	dinp->di_nlink = cur->inode->nlink;
  	dinp->di_size = cur->inode->st.st_size;
@@ -179,18 +66,6 @@ index b055c62a598..c99cbfef5a7 100644
  	dinp->di_uid = cur->inode->st.st_uid;
  	dinp->di_gid = cur->inode->st.st_gid;
  
-diff --git a/usr.sbin/makefs/ffs/buf.c b/usr.sbin/makefs/ffs/buf.c
-index ce512c7d389..8130f7e9cbc 100644
---- a/usr.sbin/makefs/ffs/buf.c
-+++ b/usr.sbin/makefs/ffs/buf.c
-@@ -47,6 +47,7 @@
- 
- #include "makefs.h"
- #include "buf.h"
-+#include "compat.h"
- 
- TAILQ_HEAD(buftailhead,mkfsbuf) buftail;
- 
 diff --git a/usr.sbin/makefs/include/machine/disklabel.h b/usr.sbin/makefs/include/machine/disklabel.h
 new file mode 100644
 index 00000000000..7c5aa45c998
@@ -227,38 +102,31 @@ index 00000000000..f382f87226c
 +#include <bsdroot/sys/sys/disklabel.h>
 diff --git a/usr.sbin/makefs/include/sys/endian.h b/usr.sbin/makefs/include/sys/endian.h
 new file mode 100644
-index 00000000000..be462c1715e
+index 00000000000..2dc4d830850
 --- /dev/null
 +++ b/usr.sbin/makefs/include/sys/endian.h
-@@ -0,0 +1,5 @@
-+#ifdef __OpenBSD__
-+#include_next <sys/endian.h>
-+#else
+@@ -0,0 +1 @@
 +#include <endian.h>
-+#endif
 diff --git a/usr.sbin/makefs/include/sys/uuid.h b/usr.sbin/makefs/include/sys/uuid.h
 new file mode 100644
-index 00000000000..7c2abace377
+index 00000000000..49ebddb0965
 --- /dev/null
 +++ b/usr.sbin/makefs/include/sys/uuid.h
-@@ -0,0 +1,2 @@
-+#include "compat.h"
+@@ -0,0 +1 @@
 +#include <bsdroot/sys/sys/uuid.h>
 diff --git a/usr.sbin/makefs/include/ufs/ffs/fs.h b/usr.sbin/makefs/include/ufs/ffs/fs.h
 new file mode 100644
-index 00000000000..d7905d33c2a
+index 00000000000..c60fd0fd0f2
 --- /dev/null
 +++ b/usr.sbin/makefs/include/ufs/ffs/fs.h
-@@ -0,0 +1,2 @@
-+#include "compat.h"
+@@ -0,0 +1 @@
 +#include <bsdroot/sys/ufs/ffs/fs.h>
 diff --git a/usr.sbin/makefs/include/ufs/ufs/dinode.h b/usr.sbin/makefs/include/ufs/ufs/dinode.h
 new file mode 100644
-index 00000000000..0d29007bdd1
+index 00000000000..88c7d604d80
 --- /dev/null
 +++ b/usr.sbin/makefs/include/ufs/ufs/dinode.h
-@@ -0,0 +1,2 @@
-+#include "compat.h"
+@@ -0,0 +1 @@
 +#include <bsdroot/sys/ufs/ufs/dinode.h>
 diff --git a/usr.sbin/makefs/include/ufs/ufs/dir.h b/usr.sbin/makefs/include/ufs/ufs/dir.h
 new file mode 100644
@@ -269,69 +137,14 @@ index 00000000000..9ec3e81be3d
 +#include <bsdroot/sys/ufs/ufs/dir.h>
 diff --git a/usr.sbin/makefs/include/util.h b/usr.sbin/makefs/include/util.h
 new file mode 100644
-index 00000000000..99058c68b50
+index 00000000000..625275ee997
 --- /dev/null
 +++ b/usr.sbin/makefs/include/util.h
 @@ -0,0 +1,3 @@
-+#ifdef __OpenBSD__
-+#include_next <util.h>
-+#endif
-diff --git a/usr.sbin/makefs/makefs.c b/usr.sbin/makefs/makefs.c
-index af39605d996..10d86fa10e2 100644
---- a/usr.sbin/makefs/makefs.c
-+++ b/usr.sbin/makefs/makefs.c
-@@ -44,8 +44,10 @@
- #include <string.h>
- #include <unistd.h>
- #include <util.h>
-+#include <time.h>
- 
- #include "makefs.h"
-+#include "compat.h"
- 
- /*
-  * list of supported file systems and dispatch functions
-diff --git a/usr.sbin/makefs/makefs.h b/usr.sbin/makefs/makefs.h
-index 303ec7a2c46..6d72859532e 100644
---- a/usr.sbin/makefs/makefs.h
-+++ b/usr.sbin/makefs/makefs.h
-@@ -41,6 +41,8 @@
- 
- #include <sys/stat.h>
- #include <err.h>
-+#include <stdint.h>
-+#include <stddef.h>
- 
- /*
-  * fsnode -
-diff --git a/usr.sbin/makefs/msdos/denode.h b/usr.sbin/makefs/msdos/denode.h
-index 48cdf968945..baf3dc3d807 100644
---- a/usr.sbin/makefs/msdos/denode.h
-+++ b/usr.sbin/makefs/msdos/denode.h
-@@ -50,6 +50,8 @@
- #ifndef _MSDOSFS_DENODE_H_
- #define _MSDOSFS_DENODE_H_
- 
-+#include "compat.h"
++#define FMT_SCALED_STRSIZE 7
 +
- struct genfs_node {
- };
- struct mkfsvnode;
-diff --git a/usr.sbin/makefs/msdos/direntry.h b/usr.sbin/makefs/msdos/direntry.h
-index 77f8d7dd657..9c3a19bae8c 100644
---- a/usr.sbin/makefs/msdos/direntry.h
-+++ b/usr.sbin/makefs/msdos/direntry.h
-@@ -48,6 +48,8 @@
-  * October 1992
-  */
- 
-+#include "compat.h"
-+
- /*
-  * Structure of a dos directory entry.
-  */
++int scan_scaled(char *, long long *);
 diff --git a/usr.sbin/makefs/msdos/mkfs_msdos.c b/usr.sbin/makefs/msdos/mkfs_msdos.c
-index c9aa0877b7a..e72f1680585 100644
 --- a/usr.sbin/makefs/msdos/mkfs_msdos.c
 +++ b/usr.sbin/makefs/msdos/mkfs_msdos.c
 @@ -596,7 +596,6 @@ mkfs_msdos(const char *fname, const char *dtype, const struct msdos_options *op)
@@ -343,17 +156,15 @@ index c9aa0877b7a..e72f1680585 100644
          if (got_siginfo) {
              fprintf(stderr,"%s: writing sector %u of %u (%u%%)\n",
 diff --git a/usr.sbin/makefs/msdos/msdosfs_conv.c b/usr.sbin/makefs/msdos/msdosfs_conv.c
-index 7b73c19bd6e..d38f035a87c 100644
 --- a/usr.sbin/makefs/msdos/msdosfs_conv.c
 +++ b/usr.sbin/makefs/msdos/msdosfs_conv.c
-@@ -52,8 +52,8 @@
+@@ -52,8 +52,7 @@
   * System include files.
   */
  #include <sys/time.h>
 -#include <sys/dirent.h>
 -#include <sys/lock.h>
-+#include <sys/param.h>  // howmany
-+#include "compat.h"
++#include <sys/param.h>
  
  /*
   * MSDOSFS include files.
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/makefs/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/makefs/package.nix
index bf55902dd9dc..e2a473a20d1d 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/makefs/package.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/makefs/package.nix
@@ -1,17 +1,40 @@
-{ mkDerivation, lib }:
+{
+  lib,
+  mkDerivation,
+  stdenv,
+  libbsd,
+}:
 mkDerivation {
   path = "usr.sbin/makefs";
-  extraPaths = [
+
+  extraPaths = lib.optionals stdenv.hostPlatform.isLinux [
+    "lib/libutil/fmt_scaled.c"
     "sys/sys"
     "sys/ufs"
     "sys/msdosfs"
     "sys/dev"
   ];
-  patches = [ ./compat.patch ];
-  preBuild = ''
-    mkdir -p $BSDSRCDIR/usr.sbin/makefs/include
-    ln -s $BSDSRCDIR $BSDSRCDIR/usr.sbin/makefs/include/bsdroot
-    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -I$BSDSRCDIR/usr.sbin/makefs/include"
+
+  patches = lib.optional stdenv.hostPlatform.isLinux ./compat.patch;
+
+  buildInputs = lib.optional stdenv.hostPlatform.isLinux libbsd;
+
+  preBuild = lib.optionalString stdenv.hostPlatform.isLinux ''
+    ln -s "$BSDSRCDIR" include/bsdroot
   '';
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    mkdir input
+    for size in 4194304 4m; do
+      "$out/bin/makefs" -t ffs -s "$size" image input
+      test "$(wc -c < image)" -eq 4194304
+    done
+
+    runHook postInstallCheck
+  '';
+
   meta.platforms = lib.platforms.openbsd ++ lib.platforms.linux;
 }
