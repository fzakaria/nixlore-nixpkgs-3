From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] selinux-sandbox: 3.11 -> 3.12.1
Date: Thu, 24 Dec 2026 02:22:50 +0000
Message-ID: <606748.patch.39d7f1a3ce70@nixpkgs.nixlore.dev>
In-Reply-To: <606748@nixpkgs.nixlore.dev>
References: <606748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606748/commits/39d7f1a3ce7035f31cc2ffda9dd214ccfba3ff9c
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224022250.Whndt76HK2FtKKMDv_N0sS49zUIilYgUYKtG4YWsH6Y@z>

---
 pkgs/by-name/se/selinux-sandbox/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/se/selinux-sandbox/package.nix b/pkgs/by-name/se/selinux-sandbox/package.nix
index 1fcd25e74235..8b9c7a92a982 100644
--- a/pkgs/by-name/se/selinux-sandbox/package.nix
+++ b/pkgs/by-name/se/selinux-sandbox/package.nix
@@ -21,12 +21,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "selinux-sandbox";
-  version = "3.11";
+  version = "3.12.1";
   inherit (policycoreutils) se_url;
 
   src = fetchurl {
-    url = "${finalAttrs.se_url}/${finalAttrs.version}/selinux-sandbox-${finalAttrs.version}.tar.gz";
-    hash = "sha256-MnxiXev62tCi1Ek6PP7ZhS9GA5AhQrLLWHV1Z/LeOt8=";
+    url = "${finalAttrs.se_url}/v${finalAttrs.version}/selinux-sandbox-${finalAttrs.version}.tar.gz";
+    hash = "sha256-PBruJ2sfYe4Jj9KnzTrAHJKep82xoV/sIbFsee7SyVw=";
   };
 
   nativeBuildInputs = [
@@ -73,7 +73,6 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "#!/bin/sh" "#!${bash}/bin/sh" \
       --replace-fail "dbus-" "${dbus}/bin/dbus-" \
       --replace-fail "/usr/bin/xmodmap" "${xmodmap}/bin/xmodmap" \
-      --replace-fail "/usr/bin/shred" "${coreutils}/bin/shred" \
       --replace-fail "/usr/bin/test" "${coreutils}/bin/test"
     patchShebangs --host sandboxX.sh sandbox start sandbox.init
   '';
