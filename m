From: "Uli Baum" <xeji@cat3.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] nixos/networkd: don't wait for systemd-udev-settle
Date: Sun, 22 Apr 2018 09:26:49 +0000
Message-ID: <39329.patch.dcb5a9e42677@nixpkgs.nixlore.dev>
In-Reply-To: <39329@nixpkgs.nixlore.dev>
References: <39329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39329/commits/dcb5a9e426775f0f60e1789b029f95a14cfc792a
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not necessary if stateVersion >= 18.09
as devices are already renamed in stage 1
---
 nixos/modules/system/boot/networkd.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
index c11aaeaeb6dc..79eb69ff1c99 100644
--- a/nixos/modules/system/boot/networkd.nix
+++ b/nixos/modules/system/boot/networkd.nix
@@ -844,7 +844,10 @@ in
     systemd.services.systemd-networkd = {
       wantedBy = [ "multi-user.target" ];
       restartTriggers = map (f: f.source) (unitFiles);
+    } // optionalAttrs (versionOlder config.system.stateVersion "18.09") {
       # prevent race condition with interface renaming (#39069)
+      # This is not necessary for newer configs (stateVersion>=18.09)
+      # since they do interface renaming in stage 1
       requires = [ "systemd-udev-settle.service" ];
       after = [ "systemd-udev-settle.service" ];
     };
