From: "Eelco Dolstra" <edolstra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] VM tests: Check that system closures don't contain -dev paths
Date: Fri, 11 Oct 2019 14:52:11 +0000
Message-ID: <70981.patch.811b699df0d6@nixpkgs.nixlore.dev>
In-Reply-To: <70981@nixpkgs.nixlore.dev>
References: <70981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70981/commits/811b699df0d61f8b695ddca5042ceb5cf3a86cce
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/build-vms.nix                  | 11 +++++++---
 nixos/modules/virtualisation/qemu-vm.nix | 27 ++++++++++++++++++++++--
 2 files changed, 33 insertions(+), 5 deletions(-)

diff --git a/nixos/lib/build-vms.nix b/nixos/lib/build-vms.nix
index 1bad63b9194c..ab1daa30251e 100644
--- a/nixos/lib/build-vms.nix
+++ b/nixos/lib/build-vms.nix
@@ -36,9 +36,14 @@ rec {
       baseModules =  (import ../modules/module-list.nix) ++
         [ ../modules/virtualisation/qemu-vm.nix
           ../modules/testing/test-instrumentation.nix # !!! should only get added for automated test runs
-          { key = "no-manual"; documentation.nixos.enable = false; }
-          { key = "qemu"; system.build.qemu = qemu; }
-          { key = "nodes"; _module.args.nodes = nodes; }
+          { key = "vm";
+            documentation.nixos.enable = false;
+            system.build.qemu = qemu;
+            _module.args.nodes = nodes;
+            # Ensure that NixOS configurations don't have -dev paths
+            # or gcc.out in their closures.
+            system.forbiddenDependencies = mkDefault "(-dev$)|(-gcc-[0-9\.]+$)|(gcc-wrapper)";
+          }
         ] ++ optional minimal ../modules/testing/minimal-kernel.nix;
     };
 
diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index ed3431554be4..88dcb186b091 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -410,6 +410,17 @@ in
           '';
       };
 
+    # FIXME: should move this to top-level.nix.
+    system.forbiddenDependencies = mkOption {
+      default = null;
+      example = "-dev$";
+      type = types.nullOr types.str;
+      description = ''
+        An extended regular expression that matches store paths that
+        should not appear in the system closure.
+      '';
+    };
+
   };
 
   config = {
@@ -536,10 +547,22 @@ in
 
     services.qemuGuest.enable = cfg.qemu.guestAgent.enable;
 
-    system.build.vm = pkgs.runCommand "nixos-vm" { preferLocalBuild = true; }
+    system.build.vm = pkgs.runCommand "nixos-vm"
+      { preferLocalBuild = true;
+        closureInfo = pkgs.closureInfo { rootPaths = [ config.system.build.toplevel ]; };
+        inherit (config.system) forbiddenDependencies;
+        inherit (config.system.build) toplevel;
+      }
       ''
+        if [[ -n $forbiddenDependencies ]]; then
+          if devPaths="$(grep -E -- "$forbiddenDependencies" $closureInfo/store-paths)"; then
+            printf "VM has the following disallowed paths in its system closure %s:\n%s" "$toplevel" "$devPaths"
+            exit 1
+          fi
+        fi
+
         mkdir -p $out/bin
-        ln -s ${config.system.build.toplevel} $out/system
+        ln -s "$toplevel" $out/system
         ln -s ${pkgs.writeScript "run-nixos-vm" startVM} $out/bin/run-${vmName}-vm
       '';
 
