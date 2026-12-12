From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] stoken: nettle -> nettle_4
Date: Sat, 12 Dec 2026 15:19:54 +0000
Message-ID: <601400.patch.7be8b20d0c24@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/7be8b20d0c24f2bec19b5603c77b205beaa43a0d
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151954.IHbolT4DnOdNLuEMlfu2dlfYMTlgGsH8wrvXbka7yx4@z>

---
 pkgs/tools/security/stoken/default.nix        |  9 +++-
 .../security/stoken/nettle-4-compat.patch     | 41 +++++++++++++++++++
 2 files changed, 48 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/tools/security/stoken/nettle-4-compat.patch

diff --git a/pkgs/tools/security/stoken/default.nix b/pkgs/tools/security/stoken/default.nix
index 2723f1e7beb8..f3c3b83f40ea 100644
--- a/pkgs/tools/security/stoken/default.nix
+++ b/pkgs/tools/security/stoken/default.nix
@@ -5,7 +5,7 @@
   autoreconfHook,
   pkg-config,
   libxml2,
-  nettle,
+  nettle_4,
   withGTK3 ? !stdenv.hostPlatform.isStatic,
   gtk3,
 }:
@@ -21,6 +21,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-8N7TXdBu37eXWIKCBdaXVW0pvN094oRWrdlcy9raddI=";
   };
 
+  patches = [
+    # https://github.com/stoken-dev/stoken/pull/83
+    ./nettle-4-compat.patch
+  ];
+
   strictDeps = true;
 
   nativeBuildInputs = [
@@ -30,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libxml2
-    nettle
+    nettle_4
   ]
   ++ lib.optionals withGTK3 [
     gtk3
diff --git a/pkgs/tools/security/stoken/nettle-4-compat.patch b/pkgs/tools/security/stoken/nettle-4-compat.patch
new file mode 100644
index 000000000000..f67368131508
--- /dev/null
+++ b/pkgs/tools/security/stoken/nettle-4-compat.patch
@@ -0,0 +1,41 @@
+From 15f7f4d31bdc919793479bec83535bfe676171e7 Mon Sep 17 00:00:00 2001
+From: Wesley Chan <6881437+Wesley-Chan@users.noreply.github.com>
+Date: Wed, 2 Sep 2026 16:34:03 +0800
+Subject: [PATCH] Upgrade nettle from 3 to 4.
+
+---
+ src/stc-nettle.c | 7 ++++---
+ 1 file changed, 4 insertions(+), 3 deletions(-)
+
+diff --git a/src/stc-nettle.c b/src/stc-nettle.c
+index ab7876d..c58c2e9 100644
+--- a/src/stc-nettle.c
++++ b/src/stc-nettle.c
+@@ -35,7 +35,8 @@
+ #include <nettle/cbc.h>
+ #include <nettle/hmac.h>
+ #include <nettle/rsa.h>
+-#include <nettle/sha.h>
++#include <nettle/sha1.h>
++#include <nettle/sha2.h>
+ 
+ #include "stoken-internal.h"
+ 
+@@ -93,7 +94,7 @@ void stc_sha1_hash(uint8_t *out, ...)
+ 		sha1_update(&md, in_len, in);
+ 	}
+ 	va_end(ap);
+-	sha1_digest(&md, SHA1_DIGEST_SIZE, out);
++	sha1_digest(&md, out);
+ }
+ 
+ void stc_sha256_hash(uint8_t *out, ...)
+@@ -113,7 +114,7 @@ void stc_sha256_hash(uint8_t *out, ...)
+ 		sha256_update(&md, in_len, in);
+ 	}
+ 	va_end(ap);
+-	sha256_digest(&md, SHA256_DIGEST_SIZE, out);
++	sha256_digest(&md, out);
+ }
+ 
+ int stc_b64_encode(const uint8_t *in,  unsigned long len,
