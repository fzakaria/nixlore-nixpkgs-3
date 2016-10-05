From: "Christian Albrecht" <christian.albrecht@mayflower.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] virtualbox: 5.1.2 -> 5.1.4
Date: Wed, 05 Oct 2016 15:05:54 +0000
Message-ID: <19263.patch.6879a12a3d28@nixpkgs.nixlore.dev>
In-Reply-To: <19263@nixpkgs.nixlore.dev>
References: <19263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19263/commits/6879a12a3d284ed044fa0f8126ab31c9d6465ea4
X-GitHub-Login: oida
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/virtualbox/default.nix            | 10 +++++-----
 .../virtualbox/guest-additions/default.nix           |  2 +-
 .../virtualization/virtualbox/libressl.patch         | 12 ++++++------
 3 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/virtualization/virtualbox/default.nix b/pkgs/applications/virtualization/virtualbox/default.nix
index 5c74be465841..161e3ab35bd3 100644
--- a/pkgs/applications/virtualization/virtualbox/default.nix
+++ b/pkgs/applications/virtualization/virtualbox/default.nix
@@ -20,7 +20,7 @@ let
   # revision/hash as well. See
   # http://download.virtualbox.org/virtualbox/${version}/SHA256SUMS
   # for hashes.
-  version = "5.1.2";
+  version = "5.1.4";
 
   forEachModule = action: ''
     for mod in \
@@ -41,12 +41,12 @@ let
   '';
 
   # See https://github.com/NixOS/nixpkgs/issues/672 for details
-  extpackRevision = "108956";
+  extpackRevision = "110228";
   extensionPack = requireFile rec {
     name = "Oracle_VM_VirtualBox_Extension_Pack-${version}-${extpackRevision}.vbox-extpack";
     # IMPORTANT: Hash must be base16 encoded because it's used as an input to
     # VBoxExtPackHelperApp!
-    sha256 = "394d933be4022b2b15225670fe6e2a4486f34e5a565a719e0de5984089ccd975";
+    sha256 = "9462ff1b567c37ad9a33c0c7ca1925776615ec89b5a72563f29a8cc8514cf316";
     message = ''
       In order to use the extension pack, you need to comply with the VirtualBox Personal Use
       and Evaluation License (PUEL) available at:
@@ -70,7 +70,7 @@ in stdenv.mkDerivation {
 
   src = fetchurl {
     url = "http://download.virtualbox.org/virtualbox/${version}/VirtualBox-${version}.tar.bz2";
-    sha256 = "03c92e3000d4b905d5b18a6abed757998125a37e5efa7864e62eae2baeabe010";
+    sha256 = "b9a14a7771059c55c44b97f8d4eef9bea84544f3e215e0caa563bc35e2f16aaf";
   };
 
   buildInputs =
@@ -113,7 +113,7 @@ in stdenv.mkDerivation {
 
   postPatch = ''
     sed -i -e 's|/sbin/ifconfig|${nettools}/bin/ifconfig|' \
-      src/apps/adpctl/VBoxNetAdpCtl.cpp
+      src/VBox/HostDrivers/adpctl/VBoxNetAdpCtl.cpp
   '';
 
   # first line: ugly hack, and it isn't yet clear why it's a problem
diff --git a/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix b/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix
index 1b5784564e10..0a6293462b82 100644
--- a/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix
+++ b/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation {
 
   src = fetchurl {
     url = "http://download.virtualbox.org/virtualbox/${version}/VBoxGuestAdditions_${version}.iso";
-    sha256 = "5dc6c570f3b90085e99a881c866a41d9a298a12552cbed7d81f43d1a5d27e096";
+    sha256 = "e385b698338003595f6cdeee7b631ec6713058ba1227d1f2a1da342bdf741982";
   };
 
   KERN_DIR = "${kernel.dev}/lib/modules/*/build";
diff --git a/pkgs/applications/virtualization/virtualbox/libressl.patch b/pkgs/applications/virtualization/virtualbox/libressl.patch
index fc36ef9d92bc..db9b7e7a59d9 100644
--- a/pkgs/applications/virtualization/virtualbox/libressl.patch
+++ b/pkgs/applications/virtualization/virtualbox/libressl.patch
@@ -1,17 +1,17 @@
 diff --git a/src/VBox/Runtime/common/crypto/digest-builtin.cpp b/src/VBox/Runtime/common/crypto/digest-builtin.cpp
-index 997523c..26d5c1b 100644
+index 66b4304..1aaceff 100644
 --- a/src/VBox/Runtime/common/crypto/digest-builtin.cpp
 +++ b/src/VBox/Runtime/common/crypto/digest-builtin.cpp
-@@ -552,7 +552,7 @@ static PCRTCRDIGESTDESC const g_apDigestOps[] =
+@@ -561,7 +561,7 @@ static PCRTCRDIGESTDESC const g_apDigestOps[] =
   * OpenSSL EVP.
   */
-     
+ 
 -# if OPENSSL_VERSION_NUMBER >= 0x10100000
 +# if OPENSSL_VERSION_NUMBER >= 0x10100000 && !defined(LIBRESSL_VERSION_NUMBER)
  /** @impl_interface_method{RTCRDIGESTDESC::pfnNew} */
  static DECLCALLBACK(void*) rtCrDigestOsslEvp_New(void)
  {
-@@ -588,7 +588,7 @@ static DECLCALLBACK(int) rtCrDigestOsslEvp_Init(void *pvState, void *pvOpaque, b
+@@ -597,7 +597,7 @@ static DECLCALLBACK(int) rtCrDigestOsslEvp_Init(void *pvState, void *pvOpaque, b
      if (fReInit)
      {
          pEvpType = EVP_MD_CTX_md(pThis);
@@ -20,7 +20,7 @@ index 997523c..26d5c1b 100644
          EVP_MD_CTX_reset(pThis);
  # else
          EVP_MD_CTX_cleanup(pThis);
-@@ -607,7 +607,7 @@ static DECLCALLBACK(int) rtCrDigestOsslEvp_Init(void *pvState, void *pvOpaque, b
+@@ -616,7 +616,7 @@ static DECLCALLBACK(int) rtCrDigestOsslEvp_Init(void *pvState, void *pvOpaque, b
  static DECLCALLBACK(void) rtCrDigestOsslEvp_Delete(void *pvState)
  {
      EVP_MD_CTX *pThis = (EVP_MD_CTX *)pvState;
@@ -29,7 +29,7 @@ index 997523c..26d5c1b 100644
      EVP_MD_CTX_reset(pThis);
  # else
      EVP_MD_CTX_cleanup(pThis);
-@@ -652,13 +652,13 @@ static RTCRDIGESTDESC const g_rtCrDigestOpenSslDesc =
+@@ -661,13 +661,13 @@ static RTCRDIGESTDESC const g_rtCrDigestOpenSslDesc =
      NULL,
      RTDIGESTTYPE_UNKNOWN,
      EVP_MAX_MD_SIZE,
