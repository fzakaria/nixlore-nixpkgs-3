From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 083/100] nixos/tests/installer: disable vlans for initial VM
Date: Sat, 14 Mar 2020 19:46:14 +0000
Message-ID: <82609.patch.3ec58fad00d9@nixpkgs.nixlore.dev>
In-Reply-To: <82609@nixpkgs.nixlore.dev>
References: <82609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82609/commits/3ec58fad00d9c8c80a6726d73887d88cd27ce77b
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This saves 10-15 minutes of waiting for things to time out later.
---
 nixos/tests/installer.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index 364c69fcf09a..ea2b2d04ed19 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -299,6 +299,13 @@ let
           virtualisation.qemu.diskInterface =
             if grubVersion == 1 then "scsi" else "virtio";
 
+          # We don't want to have any networking in the guest whatsoever.
+          # Also, if any vlans are enabled, the guest will reboot
+          # (with a different configuration for legacy reasons),
+          # and spend 5 minutes waiting for the vlan interface to show up
+          # (which will never happen).
+          virtualisation.vlans = [];
+
           boot.loader.systemd-boot.enable = mkIf (bootLoader == "systemd-boot") true;
 
           hardware.enableAllFirmware = mkForce false;
