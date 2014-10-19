From: "Emery Hemingway" <emery@vfemail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] update cjdns from 20140922 to 20140928
Date: Sun, 19 Oct 2014 18:52:34 +0000
Message-ID: <4595.patch.2f9081a4b2ce@nixpkgs.nixlore.dev>
In-Reply-To: <4595@nixpkgs.nixlore.dev>
References: <4595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4595/commits/2f9081a4b2ce4b3eb596b9e167e0610248dfa365
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/cjdns/default.nix   |  27 +++---
 pkgs/tools/networking/cjdns/rfc5952.patch | 101 ++++++++++++++++++++++
 2 files changed, 115 insertions(+), 13 deletions(-)
 create mode 100644 pkgs/tools/networking/cjdns/rfc5952.patch

diff --git a/pkgs/tools/networking/cjdns/default.nix b/pkgs/tools/networking/cjdns/default.nix
index c56faac690c3..9f734f2f6d0f 100644
--- a/pkgs/tools/networking/cjdns/default.nix
+++ b/pkgs/tools/networking/cjdns/default.nix
@@ -1,30 +1,31 @@
-{ stdenv, fetchgit, nodejs, which, python27 }:
+{ stdenv, fetchFromGitHub, nodejs, which, python27 }:
 
 let
-  date = "20140922";
-  rev = "5ebca772b0582173127e8c1e61ee235c5ab3fb50";
+  date = "20140928";
+  rev = "e2b673698e471dbc82b4e9dbc04cb9e16f1f06a6";
 in
 stdenv.mkDerivation {
   name = "cjdns-${date}-${stdenv.lib.strings.substring 0 7 rev}";
 
-  src = fetchgit {
-    url = "https://github.com/cjdelisle/cjdns.git";
+  src = fetchFromGitHub {
+    owner = "cjdelisle";
+    repo = "cjdns";
     inherit rev;
-    sha256 = "04abf73f4aede12c35b70ae09a367b3d6352a63f818185f788ed13356d06197a";
+    sha256 = "0ql51845rni6678dda03zr18ary7xlqcs3khva9x80x815h1sy8v";
   };
 
-  buildInputs = [ which python27 nodejs];
+  patches = [ ./rfc5952.patch ];
 
-  patches = [ ./makekey.patch ];
+  buildInputs = [ which python27 nodejs];
 
   buildPhase = "bash do";
-  installPhase = "installBin cjdroute makekey";
+  installPhase = "installBin cjdroute makekeys privatetopublic publictoip6";
 
-  meta = {
+  meta = with stdenv.lib; {
     homepage = https://github.com/cjdelisle/cjdns;
     description = "Encrypted networking for regular people";
-    license = stdenv.lib.licenses.gpl3;
-    maintainers = with stdenv.lib.maintainers; [ viric emery ];
-    platforms = stdenv.lib.platforms.linux;
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ viric emery ];
+    platforms = platforms.unix;
   };
 }
diff --git a/pkgs/tools/networking/cjdns/rfc5952.patch b/pkgs/tools/networking/cjdns/rfc5952.patch
new file mode 100644
index 000000000000..738e810a4c65
--- /dev/null
+++ b/pkgs/tools/networking/cjdns/rfc5952.patch
@@ -0,0 +1,101 @@
+diff --git a/test/CryptoAddress_test.c b/test/CryptoAddress_test.c
+index a6341b0..2dea6d7 100644
+--- a/test/CryptoAddress_test.c
++++ b/test/CryptoAddress_test.c
+@@ -42,7 +42,7 @@ static const uint8_t publicKey[32] = {
+ };
+ 
+ static const char publicKeyBase32[] = "r6jzx210usqbgnm3pdtm1z6btd14pvdtkn5j8qnpgqzknpggkuw0";
+-static const char ipv6[] = "fc68:cb2c:60db:cb96:19ac:34a8:fd34:03fc";
++static const char ipv6[] = "fc68:cb2c:60db:cb96:19ac:34a8:fd34:3fc";
+ 
+ int main()
+ {
+diff --git a/util/AddrTools.h b/util/AddrTools.h
+index 858ced4..36184fe 100644
+--- a/util/AddrTools.h
++++ b/util/AddrTools.h
+@@ -21,6 +21,8 @@
+ #include "util/platform/Sockaddr.h"
+ 
+ #include <stdint.h>
++#include <stdio.h>
++#include <string.h>
+ 
+ /** Takes the path in host byte order. */
+ static inline void AddrTools_printPath(uint8_t out[20], uint64_t path)
+@@ -96,51 +98,31 @@ static inline int AddrTools_parsePath(uint64_t* out, const uint8_t netAddr[20])
+     return 0;
+ }
+ 
++/* From inet_ntop.c, FreeBSD
++ * Paul Vixie, 1996.
++ */
+ static inline void AddrTools_printIp(uint8_t output[40], const uint8_t binIp[16])
+ {
+-    uint8_t hex[32];
+-    Hex_encode(hex, 32, binIp, 16);
+-
+-    output[ 0] = hex[ 0];
+-    output[ 1] = hex[ 1];
+-    output[ 2] = hex[ 2];
+-    output[ 3] = hex[ 3];
+-    output[ 4] = ':';
+-    output[ 5] = hex[ 4];
+-    output[ 6] = hex[ 5];
+-    output[ 7] = hex[ 6];
+-    output[ 8] = hex[ 7];
+-    output[ 9] = ':';
+-    output[10] = hex[ 8];
+-    output[11] = hex[ 9];
+-    output[12] = hex[10];
+-    output[13] = hex[11];
+-    output[14] = ':';
+-    output[15] = hex[12];
+-    output[16] = hex[13];
+-    output[17] = hex[14];
+-    output[18] = hex[15];
+-    output[19] = ':';
+-    output[20] = hex[16];
+-    output[21] = hex[17];
+-    output[22] = hex[18];
+-    output[23] = hex[19];
+-    output[24] = ':';
+-    output[25] = hex[20];
+-    output[26] = hex[21];
+-    output[27] = hex[22];
+-    output[28] = hex[23];
+-    output[29] = ':';
+-    output[30] = hex[24];
+-    output[31] = hex[25];
+-    output[32] = hex[26];
+-    output[33] = hex[27];
+-    output[34] = ':';
+-    output[35] = hex[28];
+-    output[36] = hex[29];
+-    output[37] = hex[30];
+-    output[38] = hex[31];
+-    output[39] = '\0';
++  /* The chances of hitting :0:0: and breaking RFC5952
++   * are 1 in (1 / (2^16))^2 * 6.
++   */
++  char *p = output;
++
++  uint16_t words[8];
++  int i;
++
++  memset(words, '\0', sizeof words);
++  for (i = 0; i < 16; i++) {
++    words[i / 2] |= (binIp[i] << ((1 - (i %2)) << 3));
++  }
++
++  for (i = 0; i < 8; i++) {
++    if (i != 0) {
++      *p++= ':';
++    }
++    p += sprintf(p, "%x", words[i]);
++  }
++  *p++ = '\0';
+ }
+ 
+ /**
