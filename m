From: "Burke Libbey" <burke@libbey.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] wip
Date: Mon, 29 Apr 2019 21:47:12 +0000
Message-ID: <60439.patch.50e88fa5fbca@nixpkgs.nixlore.dev>
In-Reply-To: <60439@nixpkgs.nixlore.dev>
References: <60439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60439/commits/50e88fa5fbca7fb3fcd064044354c8c6921f03e1
X-GitHub-Login: burke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 asdf.nix                                      |   9 +
 .../CommonCrypto/default.nix                  |   2 +-
 .../Security/default.nix                      | 176 +++++++++---------
 .../darwin/apple-source-releases/default.nix  |   6 +-
 .../libdispatch/default.nix                   |   3 +-
 5 files changed, 106 insertions(+), 90 deletions(-)
 create mode 100644 asdf.nix

diff --git a/asdf.nix b/asdf.nix
new file mode 100644
index 000000000000..be73204c45c5
--- /dev/null
+++ b/asdf.nix
@@ -0,0 +1,9 @@
+with import ./default.nix{};
+
+stdenv.mkDerivation rec {
+  name = "welp";
+
+  buildInputs = [
+    darwin.Libsystem
+  ];
+}
diff --git a/pkgs/os-specific/darwin/apple-source-releases/CommonCrypto/default.nix b/pkgs/os-specific/darwin/apple-source-releases/CommonCrypto/default.nix
index ad51f1df2bcd..f15b447164c1 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/CommonCrypto/default.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/CommonCrypto/default.nix
@@ -3,7 +3,7 @@
 appleDerivation {
   installPhase = ''
     mkdir -p $out/include/CommonCrypto
-    cp include/* $out/include/CommonCrypto
+    cp -r include/* $out/include/CommonCrypto
   '';
 
   meta = with stdenv.lib; {
diff --git a/pkgs/os-specific/darwin/apple-source-releases/Security/default.nix b/pkgs/os-specific/darwin/apple-source-releases/Security/default.nix
index e04142b8b11e..86851235dc59 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/Security/default.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/Security/default.nix
@@ -26,91 +26,97 @@ appleDerivation {
     export dest=$out/Library/Frameworks/Security.framework/Headers
     mkdir -p $dest
 
-    cp libsecurity_asn1/lib/SecAsn1Coder.h     $dest
-    cp libsecurity_asn1/lib/SecAsn1Templates.h $dest
-    cp libsecurity_asn1/lib/SecAsn1Types.h     $dest
-    cp libsecurity_asn1/lib/oidsalg.h          $dest
-    cp libsecurity_asn1/lib/oidsattr.h         $dest
-
-    cp libsecurity_authorization/lib/AuthSession.h         $dest
-    cp libsecurity_authorization/lib/Authorization.h       $dest
-    cp libsecurity_authorization/lib/AuthorizationDB.h     $dest
-    cp libsecurity_authorization/lib/AuthorizationPlugin.h $dest
-    cp libsecurity_authorization/lib/AuthorizationTags.h   $dest
-
-    cp libsecurity_cms/lib/CMSDecoder.h $dest
-    cp libsecurity_cms/lib/CMSEncoder.h $dest
-
-    cp libsecurity_codesigning/lib/CSCommon.h       $dest
-    cp libsecurity_codesigning/lib/CodeSigning.h    $dest
-    cp libsecurity_codesigning/lib/SecCode.h        $dest
-    cp libsecurity_codesigning/lib/SecCodeHost.h    $dest
-    cp libsecurity_codesigning/lib/SecRequirement.h $dest
-    cp libsecurity_codesigning/lib/SecStaticCode.h  $dest
-    cp libsecurity_codesigning/lib/SecTask.h        $dest
-
-    cp libsecurity_cssm/lib/certextensions.h $dest
-    cp libsecurity_cssm/lib/cssm.h           $dest
-    cp libsecurity_cssm/lib/cssmaci.h        $dest
-    cp libsecurity_cssm/lib/cssmapi.h        $dest
-    cp libsecurity_cssm/lib/cssmapple.h      $dest
-    cp libsecurity_cssm/lib/cssmcli.h        $dest
-    cp libsecurity_cssm/lib/cssmconfig.h     $dest
-    cp libsecurity_cssm/lib/cssmcspi.h       $dest
-    cp libsecurity_cssm/lib/cssmdli.h        $dest
-    cp libsecurity_cssm/lib/cssmerr.h        $dest
-    cp libsecurity_cssm/lib/cssmkrapi.h      $dest
-    cp libsecurity_cssm/lib/cssmkrspi.h      $dest
-    cp libsecurity_cssm/lib/cssmspi.h        $dest
-    cp libsecurity_cssm/lib/cssmtpi.h        $dest
-    cp libsecurity_cssm/lib/cssmtype.h       $dest
-    cp libsecurity_cssm/lib/eisl.h           $dest
-    cp libsecurity_cssm/lib/emmspi.h         $dest
-    cp libsecurity_cssm/lib/emmtype.h        $dest
-    cp libsecurity_cssm/lib/oidsbase.h       $dest
-    cp libsecurity_cssm/lib/oidscert.h       $dest
-    cp libsecurity_cssm/lib/oidscrl.h        $dest
-    cp libsecurity_cssm/lib/x509defs.h       $dest
-
-    cp libsecurity_keychain/lib/SecACL.h                $dest
-    cp libsecurity_keychain/lib/SecAccess.h             $dest
-    cp libsecurity_keychain/lib/SecBase.h               $dest
-    cp libsecurity_keychain/lib/SecCertificate.h        $dest
-    cp libsecurity_keychain/lib/SecCertificatePriv.h    $dest # Private
-    cp libsecurity_keychain/lib/SecCertificateOIDs.h    $dest
-    cp libsecurity_keychain/lib/SecIdentity.h           $dest
-    cp libsecurity_keychain/lib/SecIdentitySearch.h     $dest
-    cp libsecurity_keychain/lib/SecImportExport.h       $dest
-    cp libsecurity_keychain/lib/SecItem.h               $dest
-    cp libsecurity_keychain/lib/SecKey.h                $dest
-    cp libsecurity_keychain/lib/SecKeychain.h           $dest
-    cp libsecurity_keychain/lib/SecKeychainItem.h       $dest
-    cp libsecurity_keychain/lib/SecKeychainSearch.h     $dest
-    cp libsecurity_keychain/lib/SecPolicy.h             $dest
-    cp libsecurity_keychain/lib/SecPolicySearch.h       $dest
-    cp libsecurity_keychain/lib/SecRandom.h             $dest
-    cp libsecurity_keychain/lib/SecTrust.h              $dest
-    cp libsecurity_keychain/lib/SecTrustSettings.h      $dest
-    cp libsecurity_keychain/lib/SecTrustedApplication.h $dest
-    cp libsecurity_keychain/lib/Security.h              $dest
-
-    cp libsecurity_manifest/lib/SecureDownload.h $dest
-
-    cp libsecurity_mds/lib/mds.h        $dest
-    cp libsecurity_mds/lib/mds_schema.h $dest
-
-    cp libsecurity_ssl/lib/CipherSuite.h     $dest
-    cp libsecurity_ssl/lib/SecureTransport.h $dest
-
-    cp libsecurity_transform/lib/SecCustomTransform.h        $dest
-    cp libsecurity_transform/lib/SecDecodeTransform.h        $dest
-    cp libsecurity_transform/lib/SecDigestTransform.h        $dest
-    cp libsecurity_transform/lib/SecEncodeTransform.h        $dest
-    cp libsecurity_transform/lib/SecEncryptTransform.h       $dest
-    cp libsecurity_transform/lib/SecReadTransform.h          $dest
-    cp libsecurity_transform/lib/SecSignVerifyTransform.h    $dest
-    cp libsecurity_transform/lib/SecTransform.h              $dest
-    cp libsecurity_transform/lib/SecTransformReadTransform.h $dest
+    set -x
+
+    ls
+
+    cp OSX/libsecurity_asn1/lib/SecAsn1Coder.h     $dest
+    cp OSX/libsecurity_asn1/lib/SecAsn1Templates.h $dest
+    cp OSX/libsecurity_asn1/lib/SecAsn1Types.h     $dest
+    cp OSX/libsecurity_asn1/lib/oidsalg.h          $dest
+    cp OSX/libsecurity_asn1/lib/oidsattr.h         $dest
+
+    cp OSX/libsecurity_authorization/lib/AuthSession.h         $dest
+    cp OSX/libsecurity_authorization/lib/Authorization.h       $dest
+    cp OSX/libsecurity_authorization/lib/AuthorizationDB.h     $dest
+    cp OSX/libsecurity_authorization/lib/AuthorizationPlugin.h $dest
+    cp OSX/libsecurity_authorization/lib/AuthorizationTags.h   $dest
+
+    cp OSX/libsecurity_cms/lib/CMSDecoder.h $dest
+    cp OSX/libsecurity_cms/lib/CMSEncoder.h $dest
+
+    cp OSX/libsecurity_codesigning/lib/CSCommon.h       $dest
+    cp OSX/libsecurity_codesigning/lib/CodeSigning.h    $dest
+    cp OSX/libsecurity_codesigning/lib/SecCode.h        $dest
+    cp OSX/libsecurity_codesigning/lib/SecCodeHost.h    $dest
+    cp OSX/libsecurity_codesigning/lib/SecRequirement.h $dest
+    cp OSX/libsecurity_codesigning/lib/SecStaticCode.h  $dest
+    # TODO(burke): removed in 10.14.1. Is there an equivalent?
+    # cp OSX/libsecurity_codesigning/lib/SecTask.h        $dest
+
+    # TODO(burke): removed in 10.14.1. Is there an equivalent?
+    # cp OSX/libsecurity_cssm/lib/certextensions.h $dest
+    cp OSX/libsecurity_cssm/lib/cssm.h           $dest
+    cp OSX/libsecurity_cssm/lib/cssmaci.h        $dest
+    cp OSX/libsecurity_cssm/lib/cssmapi.h        $dest
+    cp OSX/libsecurity_cssm/lib/cssmapplePriv.h  $dest # Private
+    cp OSX/libsecurity_cssm/lib/cssmcli.h        $dest
+    cp OSX/libsecurity_cssm/lib/cssmconfig.h     $dest
+    cp OSX/libsecurity_cssm/lib/cssmcspi.h       $dest
+    cp OSX/libsecurity_cssm/lib/cssmdli.h        $dest
+    cp OSX/libsecurity_cssm/lib/cssmerr.h        $dest
+    cp OSX/libsecurity_cssm/lib/cssmkrapi.h      $dest
+    cp OSX/libsecurity_cssm/lib/cssmkrspi.h      $dest
+    cp OSX/libsecurity_cssm/lib/cssmspi.h        $dest
+    cp OSX/libsecurity_cssm/lib/cssmtpi.h        $dest
+    cp OSX/libsecurity_cssm/lib/cssmtype.h       $dest
+    cp OSX/libsecurity_cssm/lib/eisl.h           $dest
+    cp OSX/libsecurity_cssm/lib/emmspi.h         $dest
+    cp OSX/libsecurity_cssm/lib/emmtype.h        $dest
+    cp OSX/libsecurity_cssm/lib/oidsbase.h       $dest
+    cp OSX/libsecurity_cssm/lib/oidscert.h       $dest
+    cp OSX/libsecurity_cssm/lib/oidscrl.h        $dest
+    cp OSX/libsecurity_cssm/lib/x509defs.h       $dest
+
+    cp OSX/libsecurity_keychain/lib/SecACL.h                $dest
+    cp OSX/libsecurity_keychain/lib/SecAccess.h             $dest
+    cp OSX/libsecurity_keychain/lib/SecBase64P.h            $dest
+    cp OSX/libsecurity_keychain/lib/SecCertificate.h        $dest
+    cp OSX/libsecurity_keychain/lib/SecCertificatePriv.h    $dest # Private
+    cp OSX/libsecurity_keychain/lib/SecCertificateOIDs.h    $dest
+    cp OSX/libsecurity_keychain/lib/SecIdentity.h           $dest
+    cp OSX/libsecurity_keychain/lib/SecIdentitySearch.h     $dest
+    cp OSX/libsecurity_keychain/lib/SecImportExport.h       $dest
+    cp OSX/libsecurity_keychain/lib/SecItem.h               $dest
+    cp OSX/libsecurity_keychain/lib/SecKey.h                $dest
+    cp OSX/libsecurity_keychain/lib/SecKeychain.h           $dest
+    cp OSX/libsecurity_keychain/lib/SecKeychainItem.h       $dest
+    cp OSX/libsecurity_keychain/lib/SecKeychainSearch.h     $dest
+    cp OSX/libsecurity_keychain/lib/SecPolicy.h             $dest
+    cp OSX/libsecurity_keychain/lib/SecPolicySearch.h       $dest
+    cp OSX/libsecurity_keychain/lib/SecRandom.h             $dest
+    cp OSX/libsecurity_keychain/lib/SecTrust.h              $dest
+    cp OSX/libsecurity_keychain/lib/SecTrustSettings.h      $dest
+    cp OSX/libsecurity_keychain/lib/SecTrustedApplication.h $dest
+    cp OSX/libsecurity_keychain/lib/Security.h              $dest
+
+    cp OSX/libsecurity_manifest/lib/SecureDownload.h $dest
+
+    cp OSX/libsecurity_mds/lib/mds.h        $dest
+    cp OSX/libsecurity_mds/lib/mds_schema.h $dest
+
+    cp OSX/libsecurity_ssl/lib/CipherSuite.h     $dest
+    cp OSX/libsecurity_ssl/lib/SecureTransport.h $dest
+
+    cp OSX/libsecurity_transform/lib/SecCustomTransform.h        $dest
+    cp OSX/libsecurity_transform/lib/SecDecodeTransform.h        $dest
+    cp OSX/libsecurity_transform/lib/SecDigestTransform.h        $dest
+    cp OSX/libsecurity_transform/lib/SecEncodeTransform.h        $dest
+    cp OSX/libsecurity_transform/lib/SecEncryptTransform.h       $dest
+    cp OSX/libsecurity_transform/lib/SecReadTransform.h          $dest
+    cp OSX/libsecurity_transform/lib/SecSignVerifyTransform.h    $dest
+    cp OSX/libsecurity_transform/lib/SecTransform.h              $dest
+    cp OSX/libsecurity_transform/lib/SecTransformReadTransform.h $dest
 
   '';
 }
diff --git a/pkgs/os-specific/darwin/apple-source-releases/default.nix b/pkgs/os-specific/darwin/apple-source-releases/default.nix
index df2347d7d90e..c9d3e93b539d 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/default.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/default.nix
@@ -218,7 +218,7 @@ let
     inherit (adv_cmds) ps locale;
     architecture   = applePackage "architecture"     "macos-10.14.1"   "0qglcmhnn96ibfhzk9l6yjminnvzcswrhfvhqjzw7b1vcmwgh3p4" {};
     bootstrap_cmds = applePackage "bootstrap_cmds"   "dev-tools-10.1"  "1v5dv2q3af1xwj5kz0a5g54fd5dm6j4c9dd2g66n4kc44ixyrhp3" {};
-    bsdmake        = applePackage "bsdmake"          "dev-tools-3.2.6" "11a9kkhz5bfgi1i8kpdkis78lhc6b5vxmhd598fcdgra1jw4iac2" {};
+    bsdmake        = applePackage "bsdmake"          "dev-tools-4.2"   "11a9kkhz5bfgi1i8kpdkis78lhc6b5vxmhd598fcdgra1jw4iac2" {};
     CarbonHeaders  = applePackage "CarbonHeaders"    "osx-10.6.8"      "1zam29847cxr6y9rnl76zqmkbac53nx0szmqm9w5p469a6wzjqar" {};
     CommonCrypto   = applePackage "CommonCrypto"     "macos-10.14.1"   "1hsv6pwx99b2bzacwrbkdm33rx4d5sga9aai1jhnl0dy9fd4hrvq" {};
     configd        = applePackage "configd"          "macos-10.14.1"   "04mcj4vvfmqpwp756nb0lpmq5n963cw2xbx00wxabg4lhcn7v2sh" {};
@@ -234,13 +234,13 @@ let
     IOKit   = applePackage "IOKit"   "macos-10.14.1" "0kcbrlyxcyirvg5p95hjd9k8a01k161zg0bsfgfhkb90kh2s8x00" { inherit IOKitSrcs; };
     launchd = applePackage "launchd" "osx-10.9.5"    "0w30hvwqq8j5n90s3qyp0fccxflvrmmjnicjri4i1vd2g196jdgj" {};
     libauto = applePackage "libauto" "macos-10.14.1" "1v0drlaflgsm9k7l2lpv2ksy3l7c7i25z7hirqmc1mywzp776r0f" {};
-    # TODO(burke): What.
-    Libc            = applePackage "Libc"              "osx-10.11.5"     "1qv7r0dgz06jy9i5agbqzxgdibb0m8ylki6g5n5pary88lzrawfd" {
+    Libc    = applePackage "Libc"    "macos-10.14.1" "1c9gqhq36a1frpy7wxry2zbm9537r3pjn05fw6acznz3kb9krvml" {
       Libc_10-9 = fetchzip {
         url    = "http://www.opensource.apple.com/tarballs/Libc/Libc-997.90.3.tar.gz";
         sha256 = "1xchgxkxg5288r2b9yfrqji2gsgdap92k4wx2dbjwslixws12pq7";
       };
     };
+
     Libc_old        = applePackage "Libc/825_40_1.nix"  "osx-10.8.5"     "0xsx1im52gwlmcrv4lnhhhn9dyk5ci6g27k6yvibn9vj8fzjxwcf" {};
     libclosure      = applePackage "libclosure"         "macos-10.14.1"  "0fjbj2f0g1v078l3dmqvbi4csbjk4njkvr8wznbxr180ip2gki80" {};
     libdispatch     = applePackage "libdispatch"        "macos-10.14.1"  "1qshl1qmyqsjn4zm7mmaq5f922y4xqxg6hwmwxjxkd3v88gf78xw" {};
diff --git a/pkgs/os-specific/darwin/apple-source-releases/libdispatch/default.nix b/pkgs/os-specific/darwin/apple-source-releases/libdispatch/default.nix
index 46e9e592ddc6..b4934db35a84 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/libdispatch/default.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/libdispatch/default.nix
@@ -6,8 +6,9 @@ appleDerivation {
   installPhase = ''
     mkdir -p $out/include/dispatch $out/include/os
 
+    # TODO(burke): this doesn't exist anymore
     # Move these headers so CF can find <os/voucher_private.h>
-    mv private/voucher*.h  $out/include/os
+    # mv private/voucher*.h  $out/include/os
     cp -r private/*.h  $out/include/dispatch
 
     cp -r dispatch/*.h $out/include/dispatch
