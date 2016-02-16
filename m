From: "Nathan Zadoks" <nathan@nathan7.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glibc: fix cve-2015-7547.patch so it applies cleanly
Date: Tue, 16 Feb 2016 16:23:54 +0000
Message-ID: <13040.patch.fc48bf5a2ceb@nixpkgs.nixlore.dev>
In-Reply-To: <13040@nixpkgs.nixlore.dev>
References: <13040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13040/commits/fc48bf5a2ceb908b73dc035374e2ec5a31086aa2
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/glibc/cve-2015-7547.patch | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/glibc/cve-2015-7547.patch b/pkgs/development/libraries/glibc/cve-2015-7547.patch
index 1f10aafe0c05..9bf0bcc388cb 100644
--- a/pkgs/development/libraries/glibc/cve-2015-7547.patch
+++ b/pkgs/development/libraries/glibc/cve-2015-7547.patch
@@ -316,7 +316,7 @@ index a968b95..21843f1 100644
 -	// int anssiz = *anssizp;
 -	HEADER *anhp = (HEADER *) ans;
 +	HEADER *anhp = (HEADER *) *ansp;
- 	struct sockaddr *nsap = get_nsaddr (statp, ns);
+	struct sockaddr_in6 *nsap = EXT(statp).nsaddrs[ns];
  	int truncating, connreset, n;
  	/* On some architectures compiler might emit a warning indicating
 @@ -731,6 +817,8 @@ send_vc(res_state statp,
@@ -328,7 +328,7 @@ index a968b95..21843f1 100644
  	int recvresp2 = buf2 == NULL;
  	uint16_t rlen16;
   read_len:
-@@ -767,36 +855,14 @@ send_vc(res_state statp,
+@@ -767,40 +855,14 @@ send_vc(res_state statp,
  	u_char **thisansp;
  	int *thisresplenp;
  	if ((recvresp1 | recvresp2) == 0 || buf2 == NULL) {
@@ -344,8 +344,10 @@ index a968b95..21843f1 100644
 -			/* No buffer allocated for the first
 -			   reply.  We can try to use the rest
 -			   of the user-provided buffer.  */
+-#if __GNUC_PREREQ (4, 7)
 -			DIAG_PUSH_NEEDS_COMMENT;
 -			DIAG_IGNORE_NEEDS_COMMENT (5, "-Wmaybe-uninitialized");
+-#endif
 -#if _STRING_ARCH_unaligned
 -			*anssizp2 = orig_anssizp - resplen;
 -			*ansp2 = *ansp + resplen;
@@ -356,7 +358,9 @@ index a968b95..21843f1 100644
 -			*anssizp2 = orig_anssizp - aligned_resplen;
 -			*ansp2 = *ansp + aligned_resplen;
 -#endif
+-#if __GNUC_PREREQ (4, 7)
 -			DIAG_POP_NEEDS_COMMENT;
+-#endif
 -		} else {
 -			/* The first reply did not fit into the
 -			   user-provided buffer.  Maybe the second
