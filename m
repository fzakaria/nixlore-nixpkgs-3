From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Revert "installer: Disable udisks"
Date: Sat, 27 Oct 2018 14:28:35 +0000
Message-ID: <49270.patch.f6d6ba582b14@nixpkgs.nixlore.dev>
In-Reply-To: <49270@nixpkgs.nixlore.dev>
References: <49270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49270/commits/f6d6ba582b145b332cda2713413c7f2f25a0caf0
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 571fb74f449aa173e231166515b41feb778524b8.

The dependencay on gtk2 was removed.
---
 nixos/modules/profiles/installation-device.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/profiles/installation-device.nix b/nixos/modules/profiles/installation-device.nix
index 370db2b08452..3cca1e29f6f6 100644
--- a/nixos/modules/profiles/installation-device.nix
+++ b/nixos/modules/profiles/installation-device.nix
@@ -33,7 +33,6 @@ with lib;
 
     # Disable some other stuff we don't need.
     security.sudo.enable = mkDefault false;
-    services.udisks2.enable = mkDefault false;
 
     # Automatically log in at the virtual consoles.
     services.mingetty.autologinUser = "root";
