From: "Kirill Elagin" <kirelagin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] systemd: Expose many config options as parameters
Date: Mon, 04 Nov 2019 22:30:58 +0000
Message-ID: <72802.patch.09b013502dcb@nixpkgs.nixlore.dev>
In-Reply-To: <72802@nixpkgs.nixlore.dev>
References: <72802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72802/commits/09b013502dcbb119dbdb9c814f42baf7b628b3fe
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allowd for a minimalistic build of systemd for embedded
applications or stage1 initramfs.
---
 pkgs/os-specific/linux/systemd/default.nix | 60 ++++++++++++++--------
 1 file changed, 39 insertions(+), 21 deletions(-)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 4128c750ec9b..7a69dd510783 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -25,26 +25,42 @@
 , withLibseccomp ? lib.any (lib.meta.platformMatch stdenv.hostPlatform) libseccomp.meta.platforms, libseccomp
 , withKexectools ? lib.any (lib.meta.platformMatch stdenv.hostPlatform) kexectools.meta.platforms, kexectools
 
+, withResolved ? true
+, withLogind ? true
+, withHostnamed ? true
+, withLocaled ? true
+, withNetworkd ? true
+, withTimedated ? true
+, withTimesyncd ? true
+, withHwdb ? true
+
 , bashInteractive
 
 , libxslt, docbook_xsl, docbook_xml_dtd_42, docbook_xml_dtd_45
 }:
 
-let gnupg-minimal = gnupg.override {
-  enableMinimal = true;
-  guiSupport = false;
-  pcsclite = null;
-  sqlite = null;
-  pinentry = null;
-  adns = null;
-  gnutls = null;
-  libusb = null;
-  openldap = null;
-  readline = null;
-  zlib = null;
-  bzip2 = null;
-};
-in stdenv.mkDerivation {
+assert withResolved -> (libgcrypt != null && libgpgerror != null);
+
+let
+  trueFalse = cond: if cond then "true" else "false";
+
+  gnupg-minimal = gnupg.override {
+    enableMinimal = true;
+    guiSupport = false;
+    pcsclite = null;
+    sqlite = null;
+    pinentry = null;
+    adns = null;
+    gnutls = null;
+    libusb = null;
+    openldap = null;
+    readline = null;
+    zlib = null;
+    bzip2 = null;
+  };
+in
+
+stdenv.mkDerivation {
   version = "243";
   pname = "systemd";
 
@@ -118,15 +134,17 @@ in stdenv.mkDerivation {
     # while we do not run tests we should also not build them. Removes about 600 targets
     "-Dtests=false"
 
-    "-Dresolve=true"
-    "-Dhostnamed=true"
-    "-Dlocaled=true"
-    "-Dnetworkd=true"
-    "-Dtimedated=true"
-    "-Dtimesyncd=true"
+    "-Dresolve=${trueFalse withResolved}"
+    "-Dlogind=${trueFalse withLogind}"
+    "-Dhostnamed=${trueFalse withHostnamed}"
+    "-Dlocaled=${trueFalse withLocaled}"
+    "-Dnetworkd=${trueFalse withNetworkd}"
+    "-Dtimedated=${trueFalse withTimedated}"
+    "-Dtimesyncd=${trueFalse withTimesyncd}"
     "-Dfirstboot=false"
     "-Dquotacheck=false"
     "-Dsysusers=false"
+    "-Dhwdb=${trueFalse withHwdb}"
     "-Dldconfig=false"
     "-Dsmack=true"
 
