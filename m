From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/polkit: open sandbox to USB only if fingerprints are accepted
Date: Sat, 26 Dec 2026 22:56:52 +0000
Message-ID: <607808.patch.2f1f8295452a@nixpkgs.nixlore.dev>
In-Reply-To: <607808@nixpkgs.nixlore.dev>
References: <607808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607808/commits/2f1f8295452a4987605cb2c990e16d2592a5137b
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The authentication helper got access to USB devices whenever fprintd was
enabled. polkit-1 no longer accepts fingerprints by default. Only grant
the access if `security.pam.services.polkit-1.fprintAuth` is set.
---
 nixos/modules/security/polkit.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/security/polkit.nix b/nixos/modules/security/polkit.nix
index dc26e956568d..0ad72b988bf0 100644
--- a/nixos/modules/security/polkit.nix
+++ b/nixos/modules/security/polkit.nix
@@ -158,7 +158,7 @@ in
         PrivateDevices = false;
         DeviceAllow = [ "char-hidraw rw" ];
       })
-      (mkIf config.services.fprintd.enable {
+      (mkIf pamService.fprintAuth {
         # Override upstream PrivateDevices=yes to allow access to /dev/bus/usb/**
         PrivateDevices = false;
         DeviceAllow = [ "char-usb_device rw" ];
