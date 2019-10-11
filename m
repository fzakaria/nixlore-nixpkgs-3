From: "Eelco Dolstra" <edolstra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] VM tests: Check system closure size
Date: Fri, 11 Oct 2019 14:52:12 +0000
Message-ID: <70981.patch.a42d7f2897fb@nixpkgs.nixlore.dev>
In-Reply-To: <70981@nixpkgs.nixlore.dev>
References: <70981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70981/commits/a42d7f2897fbb51e349a38720188ea041b51db4a
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/build-vms.nix                  |  1 +
 nixos/modules/virtualisation/qemu-vm.nix | 23 +++++++++++++++++++++--
 nixos/tests/simple.nix                   |  1 +
 3 files changed, 23 insertions(+), 2 deletions(-)

diff --git a/nixos/lib/build-vms.nix b/nixos/lib/build-vms.nix
index ab1daa30251e..561af43dd0e7 100644
--- a/nixos/lib/build-vms.nix
+++ b/nixos/lib/build-vms.nix
@@ -43,6 +43,7 @@ rec {
             # Ensure that NixOS configurations don't have -dev paths
             # or gcc.out in their closures.
             system.forbiddenDependencies = mkDefault "(-dev$)|(-gcc-[0-9\.]+$)|(gcc-wrapper)";
+            system.maxClosureSize = mkDefault (1024 * 1024 * 1024);
           }
         ] ++ optional minimal ../modules/testing/minimal-kernel.nix;
     };
diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index 88dcb186b091..0c4b672d5796 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -421,6 +421,16 @@ in
       '';
     };
 
+    system.maxClosureSize = mkOption {
+      default = null;
+      example = "-dev$";
+      type = types.nullOr types.int;
+      description = ''
+        The maximum size of the system closure in bytes (computed as the sum of
+        the NAR serializations of the store paths in the closure).
+      '';
+    };
+
   };
 
   config = {
@@ -550,13 +560,22 @@ in
     system.build.vm = pkgs.runCommand "nixos-vm"
       { preferLocalBuild = true;
         closureInfo = pkgs.closureInfo { rootPaths = [ config.system.build.toplevel ]; };
-        inherit (config.system) forbiddenDependencies;
+        inherit (config.system) forbiddenDependencies maxClosureSize;
         inherit (config.system.build) toplevel;
       }
       ''
         if [[ -n $forbiddenDependencies ]]; then
           if devPaths="$(grep -E -- "$forbiddenDependencies" $closureInfo/store-paths)"; then
-            printf "VM has the following disallowed paths in its system closure %s:\n%s" "$toplevel" "$devPaths"
+            printf "System closure '%s' contains the following disallowed paths:\n%s" "$toplevel" "$devPaths"
+            exit 1
+          fi
+        fi
+
+        # FIXME: implement using outputChecks.out.maxClosureSize.
+        if [[ -n $maxClosureSize ]]; then
+          closureSize="$(cat $closureInfo/total-nar-size)"
+          if [[ $closureSize -gt $maxClosureSize ]]; then
+            printf "System closure '%s' is %d bytes but only %d are allowed." "$toplevel" "$closureSize" "$maxClosureSize"
             exit 1
           fi
         fi
diff --git a/nixos/tests/simple.nix b/nixos/tests/simple.nix
index 84c5621d962f..5d1f54871e93 100644
--- a/nixos/tests/simple.nix
+++ b/nixos/tests/simple.nix
@@ -6,6 +6,7 @@ import ./make-test.nix ({ pkgs, ...} : {
 
   machine = { ... }: {
     imports = [ ../modules/profiles/minimal.nix ];
+    system.maxClosureSize = 640 * 1024 * 1024;
   };
 
   testScript =
