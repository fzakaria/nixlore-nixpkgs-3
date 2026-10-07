From: "Hans Joachim Kliemeck" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openssl: FIPS update to 3.5.9, expose via top level attribute
Date: Wed, 07 Oct 2026 20:38:18 +0000
Message-ID: <571493.patch.a61bd99885ed@nixpkgs.nixlore.dev>
In-Reply-To: <571493@nixpkgs.nixlore.dev>
References: <571493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571493/commits/a61bd99885ed190a52eb5af6c9c415ae19f1787e
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2611.section.md                 |  2 --
 doc/release-notes/rl-2705.section.md                 |  2 ++
 .../libraries/openssl/3.1/use-etc-ssl-certs.patch    | 12 ------------
 pkgs/development/libraries/openssl/default.nix       | 10 +++++-----
 pkgs/top-level/all-packages.nix                      |  2 ++
 5 files changed, 9 insertions(+), 19 deletions(-)
 delete mode 100644 pkgs/development/libraries/openssl/3.1/use-etc-ssl-certs.patch

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 4a669885adfe..6e96ac1d0c23 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -33,8 +33,6 @@
 
 - `sing-box` now supports NaïveProxy outbounds.
 
-- OpenSSL 3.x now supports FIPS 140-3 via the `enableFIPS` override parameter.
-
 ## Backward Incompatibilities {#sec-nixpkgs-release-26.11-incompatibilities}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 2f1cfcc0217f..a05ae7f08850 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -12,6 +12,8 @@
 - LLVM has been updated from 21 to 23.
   This introduces some backwards‐incompatible changes; see the [upstream release notes](https://releases.llvm.org/) for details.
 
+- OpenSSL 3.x now supports FIPS 140-3 via the `enableFIPS` override parameter.
+
 
 ## Backward Incompatibilities {#sec-nixpkgs-release-27.05-incompatibilities}
 
diff --git a/pkgs/development/libraries/openssl/3.1/use-etc-ssl-certs.patch b/pkgs/development/libraries/openssl/3.1/use-etc-ssl-certs.patch
deleted file mode 100644
index f8fb493adee8..000000000000
--- a/pkgs/development/libraries/openssl/3.1/use-etc-ssl-certs.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/include/internal/cryptlib.h b/include/internal/cryptlib.h
---- a/include/internal/cryptlib.h
-+++ b/include/internal/cryptlib.h
-@@ -68,7 +68,7 @@ DEFINE_LHASH_OF_EX(MEM);
- # ifndef OPENSSL_SYS_VMS
- #  define X509_CERT_AREA          OPENSSLDIR
- #  define X509_CERT_DIR           OPENSSLDIR "/certs"
--#  define X509_CERT_FILE          OPENSSLDIR "/cert.pem"
-+#  define X509_CERT_FILE          "/etc/ssl/certs/ca-certificates.crt"
- #  define X509_PRIVATE_DIR        OPENSSLDIR "/private"
- #  define CTLOG_FILE              OPENSSLDIR "/ct_log_list.cnf"
- # else
diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index 8218a216ff62..0b22c8f7260d 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -451,13 +451,13 @@ let
       // extraMeta;
     });
 
-  # FIPS 140-3 validated provider built from OpenSSL 3.1.2.
+  # FIPS 140-3 validated provider built from OpenSSL 3.5.9.
   # OpenSSL policy: a provider built from a validated 3.x release can be used with any other 3.x release.
   # We build this once and copy fips.so into whichever package has enableFIPS = true (3.x only).
   fipsProvider =
     (common {
-      version = "3.1.2";
-      hash = "sha256-oM5puLl+pqNblodSNapFO5Zro8uory3iNlfYtnZ9ZTk=";
+      version = "3.5.9";
+      hash = "sha256-YD9WAuLu8A13+9Qp003NWCK7MBdXobyc2yTGcPHrhZo=";
       patches = [
         ./3.5/nix-ssl-cert-file.patch
         ./3.5/openssl-disable-kernel-detection.patch
@@ -465,7 +465,7 @@ let
           if stdenv.hostPlatform.isDarwin then
             ./3.5/use-etc-ssl-certs-darwin.patch
           else
-            ./3.1/use-etc-ssl-certs.patch
+            ./3.5/use-etc-ssl-certs.patch
         )
       ];
     }).overrideAttrs
@@ -476,7 +476,7 @@ let
         installTargets = "install_fips";
         # install_fips only writes lib/ossl-modules/fips.so, so only the default output is needed
         outputs = [ "out" ];
-        # skip the test suite, we only need the provider module, not a verified OpenSSL 3.1.2 install
+        # skip the test suite, we only need the provider module, not a verified OpenSSL 3.5.9 install
         doCheck = false;
         doInstallCheck = false;
         # common's postInstall moves bin/include/etc between outputs — those dirs don't exist after install_fips which only writes lib/ossl-modules/fips.so
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f7aed8e3c32c..4306e5d3a0ef 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5799,6 +5799,8 @@ with pkgs;
     openssl_4_1
     ;
 
+  openssl_3_5_fips = openssl_3_5.override { enableFIPS = true; };
+
   inherit
     (callPackage ../development/libraries/physfs {
     })
