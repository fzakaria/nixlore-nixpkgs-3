From: "Clemens Fruhwirth" <clemens@endorphin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Set virtualisation.libvirtd.qemuOvmf to false as the OVMF closure-size is too large for true to be the default.
Date: Wed, 17 May 2017 11:26:58 +0000
Message-ID: <25855.patch.8d63c92ae5e6@nixpkgs.nixlore.dev>
In-Reply-To: <25855@nixpkgs.nixlore.dev>
References: <25855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25855/commits/8d63c92ae5e62cb107807eed4d11e3df91a0d252
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/libvirtd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/libvirtd.nix b/nixos/modules/virtualisation/libvirtd.nix
index 58581eed74a1..d53b7bbb533c 100644
--- a/nixos/modules/virtualisation/libvirtd.nix
+++ b/nixos/modules/virtualisation/libvirtd.nix
@@ -68,7 +68,7 @@ in {
 
     virtualisation.libvirtd.qemuOvmf = mkOption {
       type = types.bool;
-      default = true;
+      default = false;
       description = ''
         Allows libvirtd to take advantage of OVMF when creating new
         QEMU VMs with UEFI boot.
