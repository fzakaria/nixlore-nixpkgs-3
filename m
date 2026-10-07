From: "Hans Joachim Kliemeck" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openssl: FIPS update to 3.5.9, expose via top level attribute
Date: Wed, 07 Oct 2026 20:38:18 +0000
Message-ID: <571493.patch.0cd537ac4e63@nixpkgs.nixlore.dev>
In-Reply-To: <571493@nixpkgs.nixlore.dev>
References: <571493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571493/commits/0cd537ac4e637f6e32cd52ef69a0fd87fd95fd8b
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2611.section.md          |  2 --
 doc/release-notes/rl-2705.section.md          |  2 ++
 .../openssl/3.1/use-etc-ssl-certs.patch       | 12 ----------
 .../development/libraries/openssl/default.nix | 22 ++++++++-----------
 pkgs/top-level/all-packages.nix               |  3 +++
 5 files changed, 14 insertions(+), 27 deletions(-)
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
index 2f1cfcc0217f..d78d713f941c 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -12,6 +12,8 @@
 - LLVM has been updated from 21 to 23.
   This introduces some backwards‐incompatible changes; see the [upstream release notes](https://releases.llvm.org/) for details.
 
+- OpenSSL 3.x and 4.x now support FIPS 140-3 via the `enableFIPS` override parameter.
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
index 8218a216ff62..008f1febc43a 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -346,7 +346,7 @@ let
           cat ${conf} > $etc/etc/ssl/openssl.cnf
         ''
         + lib.optionalString (enableFIPS && !buildFIPSFromSrc) ''
-          # Copy the FIPS 140-3 validated provider from OpenSSL 3.1.2
+          # Copy the FIPS 140-3 validated provider from OpenSSL 3.5.9
           cp ${fipsProvider}/lib/ossl-modules/fips.so $out/lib/ossl-modules/
         ''
         + lib.optionalString enableFIPS ''
@@ -451,22 +451,18 @@ let
       // extraMeta;
     });
 
-  # FIPS 140-3 validated provider built from OpenSSL 3.1.2.
-  # OpenSSL policy: a provider built from a validated 3.x release can be used with any other 3.x release.
-  # We build this once and copy fips.so into whichever package has enableFIPS = true (3.x only).
+  # FIPS 140-3 validated provider built from OpenSSL 3.5.9.
+  # A provider built from any validated release is compatible with any OpenSSL 3.0+ library,
+  # including future major releases: https://github.com/openssl/openssl/commit/93a175f15adfad7f469f98cd2455cd65551e4eb6
+  # We build this once and copy fips.so into whichever package has enableFIPS = true.
   fipsProvider =
     (common {
-      version = "3.1.2";
-      hash = "sha256-oM5puLl+pqNblodSNapFO5Zro8uory3iNlfYtnZ9ZTk=";
+      version = "3.5.9";
+      hash = "sha256-YD9WAuLu8A13+9Qp003NWCK7MBdXobyc2yTGcPHrhZo=";
       patches = [
         ./3.5/nix-ssl-cert-file.patch
         ./3.5/openssl-disable-kernel-detection.patch
-        (
-          if stdenv.hostPlatform.isDarwin then
-            ./3.5/use-etc-ssl-certs-darwin.patch
-          else
-            ./3.1/use-etc-ssl-certs.patch
-        )
+        ./3.5/use-etc-ssl-certs.patch
       ];
     }).overrideAttrs
       (o: {
@@ -476,7 +472,7 @@ let
         installTargets = "install_fips";
         # install_fips only writes lib/ossl-modules/fips.so, so only the default output is needed
         outputs = [ "out" ];
-        # skip the test suite, we only need the provider module, not a verified OpenSSL 3.1.2 install
+        # skip the test suite, we only need the provider module, not a verified OpenSSL 3.5.9 install
         doCheck = false;
         doInstallCheck = false;
         # common's postInstall moves bin/include/etc between outputs — those dirs don't exist after install_fips which only writes lib/ossl-modules/fips.so
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f7aed8e3c32c..a64cc3ab2e26 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5799,6 +5799,9 @@ with pkgs;
     openssl_4_1
     ;
 
+  openssl_3_5_fips = openssl_3_5.override { enableFIPS = true; };
+  openssl_4_1_fips = openssl_4_1.override { enableFIPS = true; };
+
   inherit
     (callPackage ../development/libraries/physfs {
     })
