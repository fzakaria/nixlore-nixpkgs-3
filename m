From: "Zack Piper" <zack.piper123@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lxd: `pkg.lxd` does not point to the binaries
Date: Sun, 19 Jun 2016 19:33:42 +0000
Message-ID: <16348.patch.f36c8f5f54ac@nixpkgs.nixlore.dev>
In-Reply-To: <16348@nixpkgs.nixlore.dev>
References: <16348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16348/commits/f36c8f5f54ac2c98dc447bfebe0f224600b882e7
X-GitHub-Login: zackp30
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkg.lxd.bin` does
---
 nixos/modules/virtualisation/lxd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/lxd.nix b/nixos/modules/virtualisation/lxd.nix
index 845f14352f3d..9d76b890872a 100644
--- a/nixos/modules/virtualisation/lxd.nix
+++ b/nixos/modules/virtualisation/lxd.nix
@@ -47,7 +47,7 @@ in
         # TODO(wkennington): Add lvm2 and thin-provisioning-tools
         path = with pkgs; [ acl rsync gnutar xz btrfs-progs ];
 
-        serviceConfig.ExecStart = "@${pkgs.lxd}/bin/lxd lxd --syslog --group lxd";
+        serviceConfig.ExecStart = "@${pkgs.lxd.bin}/bin/lxd lxd --syslog --group lxd";
         serviceConfig.Type = "simple";
         serviceConfig.KillMode = "process"; # when stopping, leave the containers alone
       };
