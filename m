From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Revert "modemmanager: rename ModemManager.service to modem-manager.service"
Date: Sun, 02 Dec 2018 12:24:48 +0000
Message-ID: <51382.patch.3f9ac24d5310@nixpkgs.nixlore.dev>
In-Reply-To: <51382@nixpkgs.nixlore.dev>
References: <51382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51382/commits/3f9ac24d531090a6b49afd212b5cf2b78c825b94
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit c6882b2cf9fa13579f64d5c33cbc071fa5d5e884.
---
 pkgs/tools/networking/modem-manager/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/tools/networking/modem-manager/default.nix b/pkgs/tools/networking/modem-manager/default.nix
index cb63b2be1525..6f0732b8cfdf 100644
--- a/pkgs/tools/networking/modem-manager/default.nix
+++ b/pkgs/tools/networking/modem-manager/default.nix
@@ -33,12 +33,9 @@ stdenv.mkDerivation rec {
   doCheck = true;
 
   postInstall = ''
-    # rename to modem-manager to be in style
-    mv $out/etc/systemd/system/ModemManager.service $out/etc/systemd/system/modem-manager.service
-
     # systemd in NixOS doesn't use `systemctl enable`, so we need to establish
     # aliases ourselves.
-    ln -s $out/etc/systemd/system/modem-manager.service \
+    ln -s $out/etc/systemd/system/ModemManager.service \
       $out/etc/systemd/system/dbus-org.freedesktop.ModemManager1.service
   '';
 
