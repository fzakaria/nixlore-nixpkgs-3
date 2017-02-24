From: "Benjamin Staffin" <benley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qemu-vm: Make it possible to adjust RAM allocation at runtime
Date: Fri, 24 Feb 2017 02:21:12 +0000
Message-ID: <23129.patch.0bd5247d70fb@nixpkgs.nixlore.dev>
In-Reply-To: <23129@nixpkgs.nixlore.dev>
References: <23129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23129/commits/0bd5247d70fb58f2f4596860ce9baa3a903b4456
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is handy with things like `nixos-rebuild build-vm`, where there
isn't a good way to expose the memorySize parameter to the user.
---
 nixos/modules/virtualisation/qemu-vm.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index 56a05028b1d1..2384bf84e99c 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -74,7 +74,7 @@ let
       # Start QEMU.
       exec ${qemu}/bin/qemu-kvm \
           -name ${vmName} \
-          -m ${toString config.virtualisation.memorySize} \
+          -m ''${QEMU_RAM:-${toString config.virtualisation.memorySize}} \
           ${optionalString (pkgs.stdenv.system == "x86_64-linux") "-cpu kvm64"} \
           ${concatStringsSep " " config.virtualisation.qemu.networkingOptions} \
           -virtfs local,path=/nix/store,security_model=none,mount_tag=store \
