From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] openssl: touchup patch to apply, clone to accomodate whitespace >>.<<
Date: Tue, 20 Nov 2018 20:37:43 +0000
Message-ID: <50856.patch.e32fd221ee89@nixpkgs.nixlore.dev>
In-Reply-To: <50856@nixpkgs.nixlore.dev>
References: <50856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50856/commits/e32fd221ee89f755e394eac60055c61884b43d25
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/openssl/default.nix     |  2 +-
 .../libraries/openssl/nix-ssl-cert-file-2.patch    | 14 ++++++++++++++
 .../libraries/openssl/nix-ssl-cert-file.patch      |  7 ++++---
 3 files changed, 19 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/development/libraries/openssl/nix-ssl-cert-file-2.patch

diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index 22db4ab2c9ee..dc80cc6a2316 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -17,7 +17,7 @@ let
 
     patches =
       (args.patches or [])
-      ++ [ ./nix-ssl-cert-file.patch ]
+      ++ [(if versionOlder version "1.1.0" then ./nix-ssl-cert-file.patch else ./nix-ssl-cert-file-2.patch)]
       ++ optional (versionOlder version "1.1.0")
           (if stdenv.hostPlatform.isDarwin then ./use-etc-ssl-certs-darwin.patch else ./use-etc-ssl-certs.patch)
       ++ optional (versionOlder version "1.0.2" && stdenv.hostPlatform.isDarwin)
diff --git a/pkgs/development/libraries/openssl/nix-ssl-cert-file-2.patch b/pkgs/development/libraries/openssl/nix-ssl-cert-file-2.patch
new file mode 100644
index 000000000000..132278368c5c
--- /dev/null
+++ b/pkgs/development/libraries/openssl/nix-ssl-cert-file-2.patch
@@ -0,0 +1,14 @@
+diff -ru -x '*~' openssl-1.0.2j-orig/crypto/x509/by_file.c openssl-1.0.2j/crypto/x509/by_file.c
+--- openssl-1.0.2j-orig/crypto/x509/by_file.c	2016-09-26 11:49:07.000000000 +0200
++++ openssl-1.0.2j/crypto/x509/by_file.c	2016-10-13 16:54:31.400288302 +0200
+@@ -97,7 +97,9 @@
+     switch (cmd) {
+     case X509_L_FILE_LOAD:
+         if (argl == X509_FILETYPE_DEFAULT) {
+-            file = ossl_safe_getenv(X509_get_default_cert_file_env());
++            file = ossl_safe_getenv("NIX_SSL_CERT_FILE");
++            if (!file)
++                file = ossl_safe_getenv(X509_get_default_cert_file_env());
+             if (file)
+                 ok = (X509_load_cert_crl_file(ctx, file,
+                                               X509_FILETYPE_PEM) != 0);
diff --git a/pkgs/development/libraries/openssl/nix-ssl-cert-file.patch b/pkgs/development/libraries/openssl/nix-ssl-cert-file.patch
index 893fb3eb6643..c3c06c6e293b 100644
--- a/pkgs/development/libraries/openssl/nix-ssl-cert-file.patch
+++ b/pkgs/development/libraries/openssl/nix-ssl-cert-file.patch
@@ -5,10 +5,11 @@ diff -ru -x '*~' openssl-1.0.2j-orig/crypto/x509/by_file.c openssl-1.0.2j/crypto
      switch (cmd) {
      case X509_L_FILE_LOAD:
          if (argl == X509_FILETYPE_DEFAULT) {
--            file = getenv(X509_get_default_cert_file_env());
-+            file = getenv("NIX_SSL_CERT_FILE");
+-            file = ossl_safe_getenv(X509_get_default_cert_file_env());
++            file = ossl_safe_getenv("NIX_SSL_CERT_FILE");
 +            if (!file)
-+                file = getenv(X509_get_default_cert_file_env());
++                file = ossl_safe_getenv(X509_get_default_cert_file_env());
+
              if (file)
                  ok = (X509_load_cert_crl_file(ctx, file,
                                                X509_FILETYPE_PEM) != 0);
