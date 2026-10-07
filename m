From: "Hans Joachim Kliemeck" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openssl: add FIPS 140-3 support via enableFIPS override
Date: Wed, 07 Oct 2026 20:38:17 +0000
Message-ID: <571493.patch.f615d60299c4@nixpkgs.nixlore.dev>
In-Reply-To: <571493@nixpkgs.nixlore.dev>
References: <571493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571493/commits/f615d60299c407423b916a4db48415ce49d7d859
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Add enableFIPS and buildFIPSFromSrc parameters to openssl default.nix
- Build fipsProvider from OpenSSL 3.5.9 (FIPS 140-3 certified version)
- FIPS provider is compatible with OpenSSL 3.0+ and 4.x per upstream:
  https://github.com/openssl/openssl/commit/93a175f15adfad7f469f98cd2455cd65551e4eb6
- Expose openssl_3_5_fips and openssl_4_1_fips in all-packages.nix
---
 doc/release-notes/rl-2705.section.md          |  1 +
 .../development/libraries/openssl/default.nix | 80 ++++++++++++++++++-
 pkgs/top-level/all-packages.nix               |  3 +
 3 files changed, 82 insertions(+), 2 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index a4eba145ec3e..ea2addab0f02 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -11,6 +11,7 @@
   Node.js 26 no longer ships Corepack, so `nodejs` no longer provides a `corepack` executable; use the standalone `corepack` package instead.
 - LLVM has been updated from 21 to 23.
   This introduces some backwards‐incompatible changes; see the [upstream release notes](https://releases.llvm.org/) for details.
+- OpenSSL 3.x and 4.x now support FIPS 140-3 via the `enableFIPS` override parameter.
 - OpenSSH has been updated to 10.7p2. This changes the default type of ssh-keygen to P-384, supports hybrid ML-DSA/P-384 certificates,
   supports the `sk-ecdsa-sha2-nistp384@openssh.com` FIDO2 algorithm for supported security keys, and fixes several bugs.
   See the [changelog](https://www.openssh.org/txt/release-10.7) for more details about the new features in OpenSSH 10.7.
diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index 218584ce8fdc..e0e0d4e3f325 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -11,6 +11,10 @@
   cryptodev,
   withZlib ? false,
   zlib,
+  # use the FIPS 140-3 validated provider
+  enableFIPS ? false,
+  # build and activate fips.so from this package's own source (not FIPS 140-3 certified)
+  buildFIPSFromSrc ? false,
   enableSSL2 ? false,
   enableSSL3 ? false,
   enableMD2 ? false,
@@ -244,7 +248,10 @@ let
       ]
       # tests are not being installed, it makes no sense
       # to build them if check is disabled, e.g. on cross.
-      ++ lib.optional (!finalAttrs.finalPackage.doCheck) "disable-tests";
+      ++ lib.optional (!finalAttrs.finalPackage.doCheck) "disable-tests"
+      ++ lib.optional (enableFIPS && buildFIPSFromSrc) "enable-fips";
+
+      installTargets = "install" + lib.optionalString (enableFIPS && buildFIPSFromSrc) " install_fips";
 
       makeFlags = [
         "MANDIR=$(man)/share/man"
@@ -265,6 +272,29 @@ let
         export HARNESS_JOBS=''${enableParallelChecking:+$NIX_BUILD_CORES}
       '';
 
+      doInstallCheck = enableFIPS;
+      installCheckPhase = lib.optionalString enableFIPS ''
+        runHook preInstallCheck
+
+        export OPENSSL_CONF=$etc/etc/ssl/openssl.cnf
+        export OPENSSL_MODULES=$out/lib/ossl-modules
+
+        # the fips provider should be present if installed correctly
+        $bin/bin/openssl list -providers \
+         | grep -qi 'fips' \
+         || { echo "FIPS provider did not load" >&2; exit 1; }
+
+        echo 'openssl-fips-smoke-test' | $bin/bin/openssl sha256 > /dev/null
+
+        # algorithms like MD5 should be rejected under FIPS mode
+        if echo 'md5-smoke-test' | $bin/bin/openssl md5 2>/dev/null; then
+          echo "FIPS provider should have rejected MD5" >&2
+          exit 1
+        fi
+
+        runHook postInstallCheck
+      '';
+
       __darwinAllowLocalNetworking = true;
 
       postInstall =
@@ -315,7 +345,18 @@ let
         + lib.optionalString (conf != null) ''
           cat ${conf} > $etc/etc/ssl/openssl.cnf
         ''
-
+        + lib.optionalString (enableFIPS && !buildFIPSFromSrc) ''
+          # Copy the FIPS 140-3 validated provider
+          cp ${fipsProvider}/lib/ossl-modules/fips.so $out/lib/ossl-modules/
+        ''
+        + lib.optionalString enableFIPS ''
+          sed -E \
+               -e "s|^# \.include fipsmodule\.cnf|.include $etc/etc/ssl/fipsmodule.cnf|" \
+               -e "s|^# fips =|fips =|" \
+               -e "/^fips =/a base = base_sect\n[base_sect]\nactivate = 1\n" \
+               -e "s|^# activate = 1|activate = 0|" \
+               < $etc/etc/ssl/openssl.cnf.dist > $etc/etc/ssl/openssl.cnf
+        ''
         # Replace the config's default provider section with the providers we wish
         # to automatically load
         + lib.optionalString autoloadProviders ''
@@ -369,6 +410,11 @@ let
           # cleanup cmake helpers for now (for OpenSSL >= 3.3), only rely on pkg-config.
           # pkg-config gets its paths fixed correctly
           rm -rf $dev/lib/cmake
+        ''
+        + lib.optionalString enableFIPS ''
+          OPENSSL_CONF=/dev/null $bin/bin/openssl fipsinstall \
+            -out $etc/etc/ssl/fipsmodule.cnf \
+            -module $out/lib/ossl-modules/fips.so
         '';
 
       passthru.tests = {
@@ -406,6 +452,36 @@ let
       // extraMeta;
     });
 
+  # FIPS 140-3 validated provider built from OpenSSL 3.5.9.
+  # A provider built from any validated release is compatible with any OpenSSL 3.0+ library,
+  # including future major releases: https://github.com/openssl/openssl/commit/93a175f15adfad7f469f98cd2455cd65551e4eb6
+  # We build this once and copy fips.so into whichever package has enableFIPS = true.
+  fipsProvider =
+    (common {
+      version = "3.5.9";
+      hash = "sha256-YD9WAuLu8A13+9Qp003NWCK7MBdXobyc2yTGcPHrhZo=";
+      patches = [
+        ./3.5/nix-ssl-cert-file.patch
+        ./3.5/openssl-disable-kernel-detection.patch
+        ./3.5/use-etc-ssl-certs.patch
+      ];
+    }).overrideAttrs
+      (o: {
+        # enable-fips is required to build the fips provider module
+        configureFlags = o.configureFlags ++ [ "enable-fips" ];
+        # only install fips.so — skip the full library, binaries, headers, and man pages
+        installTargets = "install_fips";
+        # install_fips only writes lib/ossl-modules/fips.so, so only the default output is needed
+        outputs = [ "out" ];
+        # skip the test suite, we only need the provider module, not a verified OpenSSL install
+        doCheck = false;
+        doInstallCheck = false;
+        # common's postInstall moves bin/include/etc between outputs — those dirs don't exist after install_fips which only writes lib/ossl-modules/fips.so
+        postInstall = "";
+        # common's postFixup checks for perl references in $out/$etc, with only fips.so present those paths are incomplete and the check would fail
+        postFixup = "";
+      });
+
 in
 {
   # intended version "policy":
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7ed1a708fbcd..c398226a87db 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5780,6 +5780,9 @@ with pkgs;
     openssl_4_1
     ;
 
+  openssl_3_5_fips = openssl_3_5.override { enableFIPS = true; };
+  openssl_4_1_fips = openssl_4_1.override { enableFIPS = true; };
+
   inherit
     (callPackage ../development/libraries/physfs {
     })
