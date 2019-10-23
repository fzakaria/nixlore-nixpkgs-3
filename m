From: "Ruud van Asseldonk" <dev@veniogames.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] acme-client: fix Linux build of new upstream
Date: Wed, 23 Oct 2019 19:49:33 +0000
Message-ID: <71853.patch.9191da3d7f89@nixpkgs.nixlore.dev>
In-Reply-To: <71853@nixpkgs.nixlore.dev>
References: <71853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71853/commits/9191da3d7f8986282f7d51765b54364a485d9e74
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new source does not include a configure script in the repository,
but we can generate it with automake. Also, the new acme-client-portable
has an OpenSSL compatibility layer, but that actually breaks building
against LibreSSL. Avoid this issue by patching the compatibility layer
to be less eager to define things when linking against LibreSSL. I will
also submit a pull request for that upstream.

I don't expect this to work on Darwin, and the current package suggests
it does, but if the upstream (portable) version is no longer maintained,
for Darwin, perhaps we should just drop support for it. But maybe it
will just work, CI or somebody with a Darwin system will have to try.
---
 .../tools/networking/acme-client/compat.patch | 29 +++++++++++++++++++
 pkgs/tools/networking/acme-client/default.nix | 11 +++++--
 2 files changed, 38 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/tools/networking/acme-client/compat.patch

diff --git a/pkgs/tools/networking/acme-client/compat.patch b/pkgs/tools/networking/acme-client/compat.patch
new file mode 100644
index 000000000000..01aff299c9d2
--- /dev/null
+++ b/pkgs/tools/networking/acme-client/compat.patch
@@ -0,0 +1,29 @@
+From 99f1c9d28b85510050797e7226b773247bc8de47 Mon Sep 17 00:00:00 2001
+From: Ruud van Asseldonk <dev@veniogames.com>
+Date: Wed, 23 Oct 2019 21:07:08 +0200
+Subject: [PATCH] Make compat.h compatible with LibreSSL
+
+The portable version of LibreSSL shipped in Nixpkgs does not define
+RSA_get0_n, but it does define an OPENSSL_VERSION_NUMBER greater than
+0x10100000L. Try to work around this by avoiding the compatibility
+definitions when building against LibreSSL.
+---
+ compat.h | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/compat.h b/compat.h
+index caad671..c499df6 100644
+--- a/compat.h
++++ b/compat.h
+@@ -3,7 +3,7 @@
+ 
+ #include <openssl/rsa.h>
+ 
+-#if OPENSSL_VERSION_NUMBER < 0x10100000L
++#if OPENSSL_VERSION_NUMBER < 0x10100000L || defined(LIBRESSL_VERSION_NUMBER)
+ # define COMPAT_OPENSSL_get_n(r) (r->n)
+ # define COMPAT_OPENSSL_get_e(r) (r->e)
+ # define COMPAT_OPENSSL_pkey_type(pkey) (EVP_PKEY_type(pkey->type))
+-- 
+2.23.0
+
diff --git a/pkgs/tools/networking/acme-client/default.nix b/pkgs/tools/networking/acme-client/default.nix
index ad6bbacda153..65582296f891 100644
--- a/pkgs/tools/networking/acme-client/default.nix
+++ b/pkgs/tools/networking/acme-client/default.nix
@@ -1,9 +1,11 @@
 { stdenv
 , fetchFromGitHub
+, autoconf
+, automake
+, bison
 , apple_sdk ? null
 , cacert
 , defaultCaFile ? "${cacert}/etc/ssl/certs/ca-bundle.crt"
-, fetchurl
 , libbsd
 , libressl
 , pkgconfig
@@ -22,12 +24,17 @@ stdenv.mkDerivation rec {
     sha256 = "0lncvpjhj7vfpfcjc2i0ccs0as1p2078g5sw4y4qwccvx2fgj2nc";
   };
 
-  buildInputs = [ libbsd libressl pkgconfig ]
+  # Required to build against LibreSSL. Submitted upstream at
+  # https://github.com/graywolf/acme-client-portable/pull/1
+  patches = [ ./compat.patch ];
+
+  buildInputs = [ autoconf automake bison libbsd libressl pkgconfig ]
     ++ optional stdenv.isDarwin apple_sdk.sdk;
 
   CFLAGS = "-DDEFAULT_CA_FILE='\"${defaultCaFile}\"'";
 
   preConfigure = ''
+    autoreconf --install
     export PREFIX="$out"
   '';
 
