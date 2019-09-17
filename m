From: "Arian van Putten" <arian.vanputten@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/boot: Make sure interfaces are renamed in stage-1
Date: Tue, 17 Sep 2019 08:30:16 +0000
Message-ID: <68953.patch.daaef906445e@nixpkgs.nixlore.dev>
In-Reply-To: <68953@nixpkgs.nixlore.dev>
References: <68953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68953/commits/daaef906445edff0961116d6abb7aeee0251ea1c
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise we run into issues that udev cannot rename the interface in
stage-2 because the device is busy.

See :
* https://github.com/NixOS/nixpkgs/pull/39329
* https://discourse.nixos.org/t/predictable-network-interface-names-in-initrd/4055
* https://github.com/NixOS/nixpkgs/commit/1f03f6fc43a6f71b8204adf6cd02fb3685261add
---
 nixos/modules/system/boot/stage-1.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
index 4c2d130d5a5d..b138ce48d5d4 100644
--- a/nixos/modules/system/boot/stage-1.nix
+++ b/nixos/modules/system/boot/stage-1.nix
@@ -209,6 +209,8 @@ let
       cp -v ${udev}/lib/udev/rules.d/60-cdrom_id.rules $out/
       cp -v ${udev}/lib/udev/rules.d/60-persistent-storage.rules $out/
       cp -v ${udev}/lib/udev/rules.d/80-drivers.rules $out/
+      # Make sure interface is renamed in stage-1
+      cp -v ${udev}/lib/udev/rules.d/80-net-link-setup-link.rules $out/
       cp -v ${pkgs.lvm2}/lib/udev/rules.d/*.rules $out/
       ${config.boot.initrd.extraUdevRulesCommands}
 
