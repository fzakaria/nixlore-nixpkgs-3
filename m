From: "Burke Libbey" <burke@libbey.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] wip
Date: Mon, 29 Apr 2019 21:47:13 +0000
Message-ID: <60439.patch.d054de704b58@nixpkgs.nixlore.dev>
In-Reply-To: <60439@nixpkgs.nixlore.dev>
References: <60439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60439/commits/d054de704b58b6bb32264d4441624ecd9419e75a
X-GitHub-Login: burke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../apple-source-releases/ICU/clang-5.patch   | 22 -----------------
 .../Security/default.nix                      | 24 +++++++++----------
 .../darwin/apple-source-releases/default.nix  |  7 +++++-
 3 files changed, 17 insertions(+), 36 deletions(-)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/ICU/clang-5.patch b/pkgs/os-specific/darwin/apple-source-releases/ICU/clang-5.patch
index fd9df8129407..e69de29bb2d1 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/ICU/clang-5.patch
+++ b/pkgs/os-specific/darwin/apple-source-releases/ICU/clang-5.patch
@@ -1,22 +0,0 @@
-diff --git a/icuSources/i18n/ucoleitr.cpp b/icuSources/i18n/ucoleitr.cpp
-index ecc94c9..936452f 100644
---- a/icuSources/i18n/ucoleitr.cpp
-+++ b/icuSources/i18n/ucoleitr.cpp
-@@ -320,7 +320,7 @@ ucol_nextProcessed(UCollationElements *elems,
-                    int32_t            *ixHigh,
-                    UErrorCode         *status)
- {
--    return (UCollationPCE::UCollationPCE(elems)).nextProcessed(ixLow, ixHigh, status);
-+    return (UCollationPCE(elems)).nextProcessed(ixLow, ixHigh, status);
- }
- 
- 
-@@ -384,7 +384,7 @@ ucol_previousProcessed(UCollationElements *elems,
-                    int32_t            *ixHigh,
-                    UErrorCode         *status)
- {
--    return (UCollationPCE::UCollationPCE(elems)).previousProcessed(ixLow, ixHigh, status);
-+    return (UCollationPCE(elems)).previousProcessed(ixLow, ixHigh, status);
- }
- 
- U_NAMESPACE_BEGIN
diff --git a/pkgs/os-specific/darwin/apple-source-releases/Security/default.nix b/pkgs/os-specific/darwin/apple-source-releases/Security/default.nix
index 86851235dc59..d6e497eef088 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/Security/default.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/Security/default.nix
@@ -28,8 +28,6 @@ appleDerivation {
 
     set -x
 
-    ls
-
     cp OSX/libsecurity_asn1/lib/SecAsn1Coder.h     $dest
     cp OSX/libsecurity_asn1/lib/SecAsn1Templates.h $dest
     cp OSX/libsecurity_asn1/lib/SecAsn1Types.h     $dest
@@ -81,24 +79,24 @@ appleDerivation {
     cp OSX/libsecurity_keychain/lib/SecACL.h                $dest
     cp OSX/libsecurity_keychain/lib/SecAccess.h             $dest
     cp OSX/libsecurity_keychain/lib/SecBase64P.h            $dest
-    cp OSX/libsecurity_keychain/lib/SecCertificate.h        $dest
-    cp OSX/libsecurity_keychain/lib/SecCertificatePriv.h    $dest # Private
+    cp OSX/libsecurity_keychain/lib/Certificate.h        $dest
+    # cp OSX/libsecurity_keychain/lib/SecCertificatePriv.h    $dest # Private
     cp OSX/libsecurity_keychain/lib/SecCertificateOIDs.h    $dest
-    cp OSX/libsecurity_keychain/lib/SecIdentity.h           $dest
+    cp OSX/libsecurity_keychain/lib/Identity.h           $dest
     cp OSX/libsecurity_keychain/lib/SecIdentitySearch.h     $dest
-    cp OSX/libsecurity_keychain/lib/SecImportExport.h       $dest
-    cp OSX/libsecurity_keychain/lib/SecItem.h               $dest
-    cp OSX/libsecurity_keychain/lib/SecKey.h                $dest
+    # cp OSX/libsecurity_keychain/lib/SecImportExport.h       $dest
+    cp OSX/libsecurity_keychain/lib/Item.h               $dest
+    # cp OSX/libsecurity_keychain/lib/SecKey.h                $dest
     cp OSX/libsecurity_keychain/lib/SecKeychain.h           $dest
     cp OSX/libsecurity_keychain/lib/SecKeychainItem.h       $dest
     cp OSX/libsecurity_keychain/lib/SecKeychainSearch.h     $dest
-    cp OSX/libsecurity_keychain/lib/SecPolicy.h             $dest
+    # cp OSX/libsecurity_keychain/lib/SecPolicy.h             $dest
     cp OSX/libsecurity_keychain/lib/SecPolicySearch.h       $dest
-    cp OSX/libsecurity_keychain/lib/SecRandom.h             $dest
-    cp OSX/libsecurity_keychain/lib/SecTrust.h              $dest
-    cp OSX/libsecurity_keychain/lib/SecTrustSettings.h      $dest
+    # cp OSX/libsecurity_keychain/lib/SecRandom.h             $dest
+    # cp OSX/libsecurity_keychain/lib/SecTrust.h              $dest
+    # cp OSX/libsecurity_keychain/lib/SecTrustSettings.h      $dest
     cp OSX/libsecurity_keychain/lib/SecTrustedApplication.h $dest
-    cp OSX/libsecurity_keychain/lib/Security.h              $dest
+    # cp OSX/libsecurity_keychain/lib/Security.h              $dest
 
     cp OSX/libsecurity_manifest/lib/SecureDownload.h $dest
 
diff --git a/pkgs/os-specific/darwin/apple-source-releases/default.nix b/pkgs/os-specific/darwin/apple-source-releases/default.nix
index c9d3e93b539d..a846c5be0cf2 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/default.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/default.nix
@@ -77,6 +77,10 @@ let
       # Latest release as of 2019-04-29, not listed in 10.12 - 10.14.1
       SmartCardServices = "55111";
     };
+    "osx-10.10.5" = {
+      # Derivation needs some work to get the 10.14.1 one working.
+      ICU = "531.48";
+    };
     # Released September 2014
     "osx-10.9.5" = {
       # Latest releases as of 2019-04-29, not listed in 10.10 - 10.14.1
@@ -228,7 +232,8 @@ let
     dtrace-xcode   = applePackage "dtrace/xcode.nix" "macos-10.14.1"   "01qfg70w2s1qmywbrra7h2m2y6fig61x93a81jkpdsp9fjcc100r" {};
     dyld           = applePackage "dyld"             "macos-10.14.1"   "0dyx4xyl7rzavvizaym3jwxrfkwljkg6f6l8pjvp1d8cpxbg54g8" {};
     eap8021x       = applePackage "eap8021x"         "macos-10.14.1"   "14hqawac3cvmgw6y3bgf4lhqvslf3fyi5fzvws70r77726v5z6p8" {};
-    ICU            = applePackage "ICU"              "macos-10.14.1"   "0hqsw6mnrm42p2w09r6kbkzxcyxgwkqxdp9djssi4jz1wbv71wrb" {};
+
+    ICU            = applePackage "ICU"              "osx-10.10.5"     "1qihlp42n5g4dl0sn0f9pc0bkxy1452dxzf0vr6y5gqpshlzy03p" {};
 
     # TODO(burke): sum will need update
     IOKit   = applePackage "IOKit"   "macos-10.14.1" "0kcbrlyxcyirvg5p95hjd9k8a01k161zg0bsfgfhkb90kh2s8x00" { inherit IOKitSrcs; };
