From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/55] vms module: add vcpus option
Date: Sat, 10 Feb 2018 22:15:22 +0000
Message-ID: <34823.patch.bc5c5be794d6@nixpkgs.nixlore.dev>
In-Reply-To: <34823@nixpkgs.nixlore.dev>
References: <34823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34823/commits/bc5c5be794d601bb920847fb7e8f984be2d124f8
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/vms.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/virtualisation/vms.nix b/nixos/modules/virtualisation/vms.nix
index 01fc277ada54..997fe319d8cc 100644
--- a/nixos/modules/virtualisation/vms.nix
+++ b/nixos/modules/virtualisation/vms.nix
@@ -9,7 +9,6 @@ let
 
   machineOpts = { name, config, ... }: {
     options = {
-      # TODO: allow leaving these field unset and auto-fill it with a valid value
       ip4 = mkOption {
         type = types.str;
         description =
@@ -67,7 +66,11 @@ let
         default = 1024;
         description = "Amount of RAM (in MiB) allocated to this VM.";
       };
-      # TODO: add number of VCPUs
+      vcpus = mkOption {
+        type = types.int;
+        default = 1;
+        description = "Number of cores available to this VM.";
+      };
 
       # TODO: hide this option as it's not oriented towards end-user
       store = mkOption {
@@ -203,6 +206,7 @@ let
         ''${pkgs.qemu}/bin/qemu-kvm''
         ''-name ${name}''
         ''-m ${toString mcfg.memorySize}''
+        ''-smp ${toString mcfg.vcpus}''
         ''${optionalString (pkgs.stdenv.system == "x86_64-linux") "-cpu kvm64"}''
         # Run headless
         ''-nographic -serial unix:"${cfg.consolePath}/${name}/socket.unix",server,nowait''
