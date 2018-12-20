From: "Ali Abrar" <aliabrar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ipxe: Add options to specify trusted root certificate and enable image trust management
Date: Thu, 20 Dec 2018 21:29:07 +0000
Message-ID: <52593.patch.37aa57eb31c8@nixpkgs.nixlore.dev>
In-Reply-To: <52593@nixpkgs.nixlore.dev>
References: <52593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52593/commits/37aa57eb31c86b18f82fe55f5148f4ebc6d8d2b1
X-GitHub-Login: ali-abrar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These changes are necessary for the "Trusted root certificates" and
"Code signing" sections of ipxe's Cryptography configuration guide
(http://ipxe.org/crypto).

"DOWNLOAD_PROTO_HTTPS" is defaulted to `true` for backward
compatibility (it was hard-coded before).
---
 pkgs/tools/misc/ipxe/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/ipxe/default.nix b/pkgs/tools/misc/ipxe/default.nix
index d34ccaa4b9e9..83dfe7673bfb 100644
--- a/pkgs/tools/misc/ipxe/default.nix
+++ b/pkgs/tools/misc/ipxe/default.nix
@@ -1,5 +1,8 @@
 { stdenv, lib, fetchgit, perl, cdrkit, syslinux, xz, openssl
 , embedScript ? null
+, trustedRootCert ? null
+, optionDownloadProtoHttps ? true
+, optionImageTrustCmd ? false
 }:
 
 let
@@ -27,10 +30,12 @@ stdenv.mkDerivation {
     [ "ECHO_E_BIN_ECHO=echo" "ECHO_E_BIN_ECHO_E=echo" # No /bin/echo here.
       "ISOLINUX_BIN_LIST=${syslinux}/share/syslinux/isolinux.bin"
       "LDLINUX_C32=${syslinux}/share/syslinux/ldlinux.c32"
-    ] ++ lib.optional (embedScript != null) "EMBED=${embedScript}";
+    ] ++ lib.optional (trustedRootCert != null) "TRUST=${trustedRootCert}"
+      ++ lib.optional (embedScript != null) "EMBED=${embedScript}";
 
 
-  enabledOptions = [ "DOWNLOAD_PROTO_HTTPS" ];
+  enabledOptions = lib.optional optionDownloadProtoHttps "DOWNLOAD_PROTO_HTTPS"
+    ++ lib.optional optionImageTrustCmd "IMAGE_TRUST_CMD";
 
   configurePhase = ''
     runHook preConfigure
