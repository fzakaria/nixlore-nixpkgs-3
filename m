From: "Rok Garbas" <rok@garbas.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] force to turn off services.timesyncd.enable
Date: Wed, 19 Sep 2018 16:07:15 +0000
Message-ID: <46902.patch.4533beb5c766@nixpkgs.nixlore.dev>
In-Reply-To: <46902@nixpkgs.nixlore.dev>
References: <46902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46902/commits/4533beb5c76676f8b102a746cc0f92e90c72d885
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

otherwise `nixos-rebuild build-vm` will complain that option
`services.timesyncd.enable` is conflicting
---
 nixos/modules/virtualisation/qemu-vm.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index 4e9c87222d0a..d0f3391325ea 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -529,7 +529,7 @@ in
     boot.initrd.luks.devices = mkVMOverride {};
 
     # Don't run ntpd in the guest.  It should get the correct time from KVM.
-    services.timesyncd.enable = false;
+    services.timesyncd.enable = lib.mkForce false;
 
     services.qemuGuest.enable = cfg.qemu.guestAgent.enable;
 
