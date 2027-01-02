From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libssh2: fix CVE-2026-35100
Date: Sat, 02 Jan 2027 16:34:24 +0000
Message-ID: <610673.patch.7440e64c82e6@nixpkgs.nixlore.dev>
In-Reply-To: <610673@nixpkgs.nixlore.dev>
References: <610673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610673/commits/7440e64c82e69a9db994fad723d4a38d5f2e24ad
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libssh2/CVE-2026-35100.patch | 68 ++++++++++++++++++++
 pkgs/by-name/li/libssh2/package.nix          |  3 +
 2 files changed, 71 insertions(+)
 create mode 100644 pkgs/by-name/li/libssh2/CVE-2026-35100.patch

diff --git a/pkgs/by-name/li/libssh2/CVE-2026-35100.patch b/pkgs/by-name/li/libssh2/CVE-2026-35100.patch
new file mode 100644
index 000000000000..ff71979d0a86
--- /dev/null
+++ b/pkgs/by-name/li/libssh2/CVE-2026-35100.patch
@@ -0,0 +1,68 @@
+From 18c3a345520be0ec00194cd1401815574dbcb559 Mon Sep 17 00:00:00 2001
+From: Will Cosgrove <will@panic.com>
+Date: Fri, 6 Mar 2026 09:30:28 -0800
+Subject: [PATCH] transport.c: Handle invalid etm packet padding (#1814)
+
+1) Make sure `padding_length` is reset when using etm encryption when we
+get the first packet data.
+2) Validate `padding_length` coming from the packet payload is less than
+the packet length when using etm encryption.
+3) Make sure various variables are initialized to default values in
+error cases.
+
+Credit:
+wilfried.pascault@orange.com
+
+Co-authored-by: Will Cosgrove <will@everydaysoftware.net>
+---
+ src/transport.c | 16 ++++++++++++++--
+ 1 file changed, 14 insertions(+), 2 deletions(-)
+
+diff --git a/src/transport.c b/src/transport.c
+index 9deaa1d583..c458c53cd6 100644
+--- a/src/transport.c
++++ b/src/transport.c
+@@ -187,6 +187,8 @@ fullpacket(LIBSSH2_SESSION * session, int encrypted /* 1 or 0 */ )
+     const LIBSSH2_MAC_METHOD *remote_mac = NULL;
+     uint32_t seq = session->remote.seqno;
+ 
++    memset(macbuf, '\0', sizeof(macbuf));
++
+     if(!encrypted || (!CRYPT_FLAG_R(session, REQUIRES_FULL_PACKET) &&
+                       !CRYPT_FLAG_R(session, INTEGRATED_MAC))) {
+         remote_mac = session->remote.mac;
+@@ -258,6 +260,12 @@ fullpacket(LIBSSH2_SESSION * session, int encrypted /* 1 or 0 */ )
+                 /* grab padding length and copy anything else
+                    into target buffer */
+                 p->padding_length = first_block[0];
++
++                if(p->padding_length > p->packet_length - 1) {
++                    LIBSSH2_FREE(session, decrypt_buffer);
++                    return LIBSSH2_ERROR_PROTO;
++                }
++
+                 if(blocksize > 1) {
+                     memcpy(decrypt_buffer, first_block + 1, blocksize - 1);
+                 }
+@@ -301,8 +309,8 @@ fullpacket(LIBSSH2_SESSION * session, int encrypted /* 1 or 0 */ )
+              * cannot decompress.
+              */
+ 
+-            unsigned char *data;
+-            size_t data_len;
++            unsigned char *data = NULL;
++            size_t data_len = 0;
+             rc = session->remote.comp->decomp(session,
+                                               &data, &data_len,
+                                               LIBSSH2_PACKET_MAXDECOMP,
+@@ -608,6 +616,10 @@ int _libssh2_transport_read(LIBSSH2_SESSION * session)
+                 }
+ 
+                 if(etm) {
++                    /* don't know what padding is until we decrypt the full
++                     packet */
++                    p->padding_length = 0;
++
+                     /* we collect entire undecrypted packet including the
+                        packet length field that we run MAC over */
+                     p->packet_length = _libssh2_ntohu32(block);
diff --git a/pkgs/by-name/li/libssh2/package.nix b/pkgs/by-name/li/libssh2/package.nix
index 1e2299e9075e..2b51b1754bb4 100644
--- a/pkgs/by-name/li/libssh2/package.nix
+++ b/pkgs/by-name/li/libssh2/package.nix
@@ -27,6 +27,9 @@ stdenv.mkDerivation (finalAttrs: {
     # https://github.com/libssh2/libssh2/commit/256d04b60d80bf1190e96b0ad1e91b2174d744b1
     ./CVE-2026-7598.patch
 
+    # https://github.com/libssh2/libssh2/commit/18c3a345520be0ec00194cd1401815574dbcb559
+    ./CVE-2026-35100.patch
+
     # backport of https://github.com/libssh2/libssh2/commit/2dae3024897e1898d389835151f4e9606227721d
     (fetchurl {
       name = "CVE-2025-15661.patch";
