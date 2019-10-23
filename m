From: "Ruud van Asseldonk" <dev@veniogames.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] acme-client: 0.2.3 -> 0.2.4
Date: Wed, 23 Oct 2019 19:49:34 +0000
Message-ID: <71853.patch.2786604a284b@nixpkgs.nixlore.dev>
In-Reply-To: <71853@nixpkgs.nixlore.dev>
References: <71853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71853/commits/2786604a284b514026ac073aa764b91c86107e64
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My LibreSSL compatibility patch has been merged upstream into
acme-client-portable, and version 0.2.4 that includes it has been
released, so we can remove the patch here.
---
 .../tools/networking/acme-client/compat.patch | 29 -------------------
 pkgs/tools/networking/acme-client/default.nix |  8 ++---
 2 files changed, 2 insertions(+), 35 deletions(-)
 delete mode 100644 pkgs/tools/networking/acme-client/compat.patch

diff --git a/pkgs/tools/networking/acme-client/compat.patch b/pkgs/tools/networking/acme-client/compat.patch
deleted file mode 100644
index 01aff299c9d2..000000000000
--- a/pkgs/tools/networking/acme-client/compat.patch
+++ /dev/null
@@ -1,29 +0,0 @@
-From 99f1c9d28b85510050797e7226b773247bc8de47 Mon Sep 17 00:00:00 2001
-From: Ruud van Asseldonk <dev@veniogames.com>
-Date: Wed, 23 Oct 2019 21:07:08 +0200
-Subject: [PATCH] Make compat.h compatible with LibreSSL
-
-The portable version of LibreSSL shipped in Nixpkgs does not define
-RSA_get0_n, but it does define an OPENSSL_VERSION_NUMBER greater than
-0x10100000L. Try to work around this by avoiding the compatibility
-definitions when building against LibreSSL.
----
- compat.h | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/compat.h b/compat.h
-index caad671..c499df6 100644
---- a/compat.h
-+++ b/compat.h
-@@ -3,7 +3,7 @@
- 
- #include <openssl/rsa.h>
- 
--#if OPENSSL_VERSION_NUMBER < 0x10100000L
-+#if OPENSSL_VERSION_NUMBER < 0x10100000L || defined(LIBRESSL_VERSION_NUMBER)
- # define COMPAT_OPENSSL_get_n(r) (r->n)
- # define COMPAT_OPENSSL_get_e(r) (r->e)
- # define COMPAT_OPENSSL_pkey_type(pkey) (EVP_PKEY_type(pkey->type))
--- 
-2.23.0
-
diff --git a/pkgs/tools/networking/acme-client/default.nix b/pkgs/tools/networking/acme-client/default.nix
index 65582296f891..c9751157e16c 100644
--- a/pkgs/tools/networking/acme-client/default.nix
+++ b/pkgs/tools/networking/acme-client/default.nix
@@ -15,19 +15,15 @@ with stdenv.lib;
 
 stdenv.mkDerivation rec {
   pname = "acme-client";
-  version = "0.2.3";
+  version = "0.2.4";
 
   src = fetchFromGitHub {
     owner = "graywolf";
     repo = "acme-client-portable";
     rev = "v${version}";
-    sha256 = "0lncvpjhj7vfpfcjc2i0ccs0as1p2078g5sw4y4qwccvx2fgj2nc";
+    sha256 = "1yq2lkrnjwjs0h9mijqysnjmr7kp4zcq1f4cxr9n1db7pw8446xb";
   };
 
-  # Required to build against LibreSSL. Submitted upstream at
-  # https://github.com/graywolf/acme-client-portable/pull/1
-  patches = [ ./compat.patch ];
-
   buildInputs = [ autoconf automake bison libbsd libressl pkgconfig ]
     ++ optional stdenv.isDarwin apple_sdk.sdk;
 
