From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] unbound: fix for nettle_4
Date: Sat, 12 Dec 2026 15:19:55 +0000
Message-ID: <601400.patch.7304df72d92d@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/7304df72d92dbda199a8d5637070932982fcdd09
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151955.U1dCM5UMOARbdPULRUjT2YlxmWLYMVigtYUwfnnAvrg@z>

---
 .../un/unbound/nettle-4-compatibility.patch   | 172 ++++++++++++++++++
 pkgs/by-name/un/unbound/package.nix           |  12 +-
 2 files changed, 179 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/by-name/un/unbound/nettle-4-compatibility.patch

diff --git a/pkgs/by-name/un/unbound/nettle-4-compatibility.patch b/pkgs/by-name/un/unbound/nettle-4-compatibility.patch
new file mode 100644
index 000000000000..6bd2f5ed01ed
--- /dev/null
+++ b/pkgs/by-name/un/unbound/nettle-4-compatibility.patch
@@ -0,0 +1,172 @@
+From c37bce01442ad7a35cc2fdf64cfc5b880f8786f9 Mon Sep 17 00:00:00 2001
+From: Jason Rhinelander <jason@imaginary.ca>
+Date: Thu, 17 Sep 2026 14:57:51 -0300
+Subject: [PATCH] Nettle 4 compatibility
+
+- Nettle 4 drops the digest size argument from sha<N>_digest calls: this
+  adds ifdef version checks to omit the argument under nettle 4.
+- Replaces the long-deprecated (and removed from nettle 4) `sha.h`
+  header with sha1.h/sha2.h includes (which work for both nettle 3 and
+  4).
+- Removes the dsa-compat.h header and replaces the
+  compatibility-shim-using code with the modern alternative that work in
+  both nettle 3 and 4.
+---
+ configure.ac            |  1 -
+ validator/val_secalgo.c | 60 ++++++++++++++++++++++++++++-------------
+ 2 files changed, 42 insertions(+), 19 deletions(-)
+
+diff --git a/configure.ac b/configure.ac
+index 788202e28..70fed1bea 100644
+--- a/configure.ac
++++ b/configure.ac
+@@ -1032,7 +1032,6 @@ AC_ARG_WITH([nettle], AS_HELP_STRING([--with-nettle=path],[use libnettle as cryp
+ 	[
+ 	USE_NETTLE="yes"
+ 	AC_DEFINE(HAVE_NETTLE, 1, [Use libnettle for crypto])
+-	AC_CHECK_HEADERS([nettle/dsa-compat.h],,, [AC_INCLUDES_DEFAULT])
+ 	if test "$withval" != "" -a "$withval" != "yes"; then
+ 		CPPFLAGS="$CPPFLAGS -I$withval/include/nettle"
+ 		LDFLAGS="$LDFLAGS -L$withval/lib"
+diff --git a/validator/val_secalgo.c b/validator/val_secalgo.c
+index d0d6d73d8..936f20aad 100644
+--- a/validator/val_secalgo.c
++++ b/validator/val_secalgo.c
+@@ -1480,14 +1480,13 @@ verify_canonrrset(sldns_buffer* buf, int algo, unsigned char* sigblock,
+ 
+ #elif defined(HAVE_NETTLE)
+ 
+-#include "sha.h"
++#include "version.h"
++#include "sha1.h"
++#include "sha2.h"
+ #include "bignum.h"
+ #include "macros.h"
+ #include "rsa.h"
+ #include "dsa.h"
+-#ifdef HAVE_NETTLE_DSA_COMPAT_H
+-#include "dsa-compat.h"
+-#endif
+ #include "asn1.h"
+ #ifdef USE_ECDSA
+ #include "ecdsa.h"
+@@ -1507,7 +1506,11 @@ _digest_nettle(int algo, uint8_t* buf, size_t len,
+ 			struct sha1_ctx ctx;
+ 			sha1_init(&ctx);
+ 			sha1_update(&ctx, len, buf);
+-			sha1_digest(&ctx, SHA1_DIGEST_SIZE, res);
++			sha1_digest(&ctx,
++#if NETTLE_VERSION_MAJOR < 4
++				SHA1_DIGEST_SIZE,
++#endif
++				res);
+ 			return 1;
+ 		}
+ 		case SHA256_DIGEST_SIZE:
+@@ -1515,7 +1518,11 @@ _digest_nettle(int algo, uint8_t* buf, size_t len,
+ 			struct sha256_ctx ctx;
+ 			sha256_init(&ctx);
+ 			sha256_update(&ctx, len, buf);
+-			sha256_digest(&ctx, SHA256_DIGEST_SIZE, res);
++			sha256_digest(&ctx,
++#if NETTLE_VERSION_MAJOR < 4
++				SHA256_DIGEST_SIZE,
++#endif
++				res);
+ 			return 1;
+ 		}
+ 		case SHA384_DIGEST_SIZE:
+@@ -1523,7 +1530,11 @@ _digest_nettle(int algo, uint8_t* buf, size_t len,
+ 			struct sha384_ctx ctx;
+ 			sha384_init(&ctx);
+ 			sha384_update(&ctx, len, buf);
+-			sha384_digest(&ctx, SHA384_DIGEST_SIZE, res);
++			sha384_digest(&ctx,
++#if NETTLE_VERSION_MAJOR < 4
++				SHA384_DIGEST_SIZE,
++#endif
++				res);
+ 			return 1;
+ 		}
+ 		case SHA512_DIGEST_SIZE:
+@@ -1531,7 +1542,11 @@ _digest_nettle(int algo, uint8_t* buf, size_t len,
+ 			struct sha512_ctx ctx;
+ 			sha512_init(&ctx);
+ 			sha512_update(&ctx, len, buf);
+-			sha512_digest(&ctx, SHA512_DIGEST_SIZE, res);
++			sha512_digest(&ctx,
++#if NETTLE_VERSION_MAJOR < 4
++				SHA512_DIGEST_SIZE,
++#endif
++				res);
+ 			return 1;
+ 		}
+ 		default:
+@@ -1624,7 +1639,10 @@ int secalgo_hash_final(struct secalgo_hash* hash, uint8_t* result,
+ 			return 0;
+ 		}
+ 		*resultlen = SHA384_DIGEST_SIZE;
+-		sha384_digest(&hash->ctx384, SHA384_DIGEST_SIZE,
++		sha384_digest(&hash->ctx384,
++#if NETTLE_VERSION_MAJOR < 4
++			SHA384_DIGEST_SIZE,
++#endif
+ 			(unsigned char*)result);
+ 	} else if(hash->active == 512) {
+ 		if(SHA512_DIGEST_SIZE > maxlen) {
+@@ -1633,7 +1651,10 @@ int secalgo_hash_final(struct secalgo_hash* hash, uint8_t* result,
+ 			return 0;
+ 		}
+ 		*resultlen = SHA512_DIGEST_SIZE;
+-		sha512_digest(&hash->ctx512, SHA512_DIGEST_SIZE,
++		sha512_digest(&hash->ctx512,
++#if NETTLE_VERSION_MAJOR < 4
++			SHA512_DIGEST_SIZE,
++#endif
+ 			(unsigned char*)result);
+ 	} else {
+ 		*resultlen = 0;
+@@ -1757,7 +1778,8 @@ _verify_nettle_dsa(sldns_buffer* buf, unsigned char* sigblock,
+ 	uint8_t key_t_value;
+ 	int res = 0;
+ 	size_t offset;
+-	struct dsa_public_key pubkey;
++	struct dsa_params params;
++	mpz_t y;
+ 	struct dsa_signature signature;
+ 	unsigned int expected_len;
+ 
+@@ -1813,24 +1835,26 @@ _verify_nettle_dsa(sldns_buffer* buf, unsigned char* sigblock,
+ 	}
+ 
+ 	/* Extract DSA pubkey from the record */
+-	nettle_dsa_public_key_init(&pubkey);
++	dsa_params_init(&params);
++	mpz_init(y);
+ 	offset = 1;
+-	nettle_mpz_set_str_256_u(pubkey.q, 20, key+offset);
++	nettle_mpz_set_str_256_u(params.q, 20, key+offset);
+ 	offset += 20;
+-	nettle_mpz_set_str_256_u(pubkey.p, (64 + key_t_value*8), key+offset);
++	nettle_mpz_set_str_256_u(params.p, (64 + key_t_value*8), key+offset);
+ 	offset += (64 + key_t_value*8);
+-	nettle_mpz_set_str_256_u(pubkey.g, (64 + key_t_value*8), key+offset);
++	nettle_mpz_set_str_256_u(params.g, (64 + key_t_value*8), key+offset);
+ 	offset += (64 + key_t_value*8);
+-	nettle_mpz_set_str_256_u(pubkey.y, (64 + key_t_value*8), key+offset);
++	nettle_mpz_set_str_256_u(y, (64 + key_t_value*8), key+offset);
+ 
+ 	/* Digest content of "buf" and verify its DSA signature in "sigblock"*/
+ 	res = _digest_nettle(SHA1_DIGEST_SIZE, (unsigned char*)sldns_buffer_begin(buf),
+ 						(unsigned int)sldns_buffer_limit(buf), (unsigned char*)digest);
+-	res &= dsa_sha1_verify_digest(&pubkey, digest, &signature);
++	res &= dsa_verify(&params, y, SHA1_DIGEST_SIZE, digest, &signature);
+ 
+ 	/* Clear and return */
+ 	nettle_dsa_signature_clear(&signature);
+-	nettle_dsa_public_key_clear(&pubkey);
++	dsa_params_clear(&params);
++	mpz_clear(y);
+ 	if (!res)
+ 		return "DSA signature verification failed";
+ 	else
diff --git a/pkgs/by-name/un/unbound/package.nix b/pkgs/by-name/un/unbound/package.nix
index 02dc97ff460e..60bbc5038169 100644
--- a/pkgs/by-name/un/unbound/package.nix
+++ b/pkgs/by-name/un/unbound/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   fetchpatch,
   openssl,
-  nettle,
+  nettle_4,
   expat,
   flex,
   libevent,
@@ -74,14 +74,16 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-2CcDPUwzBRjRFzkXVinc7N956Cieb5QSS3BqDfFGgz0=";
   };
 
-  # Fix build with SWIG 4.5
-  # FIXME: remove after update
   patches = [
+    # Fix build with SWIG 4.5
+    # FIXME: remove after update
     (fetchpatch {
       url = "https://github.com/NLnetLabs/unbound/commit/93a56205cfa6b9a6d34db7245aa71e5ca67d1fd7.diff";
       includes = [ "pythonmod/*" ];
       hash = "sha256-hHCFnoDgXUItZPSqP3pmdBz3GC/tujQrVND9LmMAf/8=";
     })
+    # https://github.com/NLnetLabs/unbound/pull/1509
+    ./nettle-4-compatibility.patch
   ];
 
   outputs = [
@@ -105,7 +107,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     openssl
-    nettle
+    nettle_4
     expat
     libevent
     bashNonInteractive
@@ -214,7 +216,7 @@ stdenv.mkDerivation (finalAttrs: {
       # Build libunbound again, but only against nettle instead of openssl.
       # This avoids gnutls.out -> unbound.lib -> lib.getLib openssl.
       ''
-        appendToVar configureFlags "--with-nettle=${nettle.dev}"
+        appendToVar configureFlags "--with-nettle=${nettle_4.dev}"
         appendToVar configureFlags "--with-libunbound-only"
         configurePhase
         buildPhase
