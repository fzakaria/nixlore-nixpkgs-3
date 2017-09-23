From: "Pascal Bach" <pascal.bach@nextrem.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] docker service: remove libvirt
Date: Sat, 23 Sep 2017 19:38:43 +0000
Message-ID: <29713.patch.bde83ae5b1c5@nixpkgs.nixlore.dev>
In-Reply-To: <29713@nixpkgs.nixlore.dev>
References: <29713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29713/commits/bde83ae5b1c56b01edcadeecf48b2e1eca62c6c7
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/docker.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/virtualisation/docker.nix b/nixos/modules/virtualisation/docker.nix
index 7f2ac5080f3b..d8157fdab31b 100644
--- a/nixos/modules/virtualisation/docker.nix
+++ b/nixos/modules/virtualisation/docker.nix
@@ -167,7 +167,7 @@ in
 
         driver = mkOption {
           # See: https://github.com/hyperhq/runv/blob/master/driverloader/driverloader_linux.go
-          type = types.enum [ "libvirt" "kvm" "qemu" ]; #TODO: Implement all drivers
+          type = types.enum [ "kvm" "qemu" ]; #TODO: Implement all drivers: libvirt, xenpv, xen, kvmtool
           default = "qemu";
           description = ''The driver to be used by runv.'';
         };
@@ -218,7 +218,8 @@ in
           ];
         };
         path = [ pkgs.kmod ] ++
-               (optional (builtins.any (x: cfg.runtime.runv.driver == x) [ "qemu" "kvm" ]) pkgs.qemu_kvm) ++
+               (optional (cfg.runtime.runv.driver == "kvm") pkgs.qemu_kvm) ++
+               (optional (cfg.runtime.runv.driver == "qemu") pkgs.qemu) ++
                (optional (cfg.storageDriver == "zfs") pkgs.zfs);
       };
 
