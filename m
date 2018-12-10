From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pkgs.nixos, pkgs.nixosTest: Optionally avoid impurity
Date: Mon, 10 Dec 2018 22:31:00 +0000
Message-ID: <51852.patch.21b0ca42b6c9@nixpkgs.nixlore.dev>
In-Reply-To: <51852@nixpkgs.nixlore.dev>
References: <51852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51852/commits/21b0ca42b6c988b052472f86607699ffb49f9793
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This avoids the NIXOS_EXTRA_MODULE_PATH impurity in NixOS when
Nixpkgs is invoked 'purely' via pkgs/top-level/default.nix, but
passed the impurity along if invoked impurely via /default.nix
or nixpkgs/top-level/impure.nix.

pkgs.nixosTests is impure by necessity until a possible future
optimization that will make it call pkgs.nixosTest, therefore
inheriting its behavior.
---
 nixos/lib/build-vms.nix         |  7 ++++---
 nixos/lib/eval-config.nix       |  2 ++
 nixos/lib/testing.nix           |  6 ++++--
 pkgs/top-level/all-packages.nix |  6 +++++-
 pkgs/top-level/impure.nix       | 13 +++++++++++--
 5 files changed, 26 insertions(+), 8 deletions(-)

diff --git a/nixos/lib/build-vms.nix b/nixos/lib/build-vms.nix
index 024f4414ebeb..2819128b90ef 100644
--- a/nixos/lib/build-vms.nix
+++ b/nixos/lib/build-vms.nix
@@ -6,7 +6,8 @@
   # Nixpkgs, for qemu, lib and more
 , pkgs
 , # NixOS configuration to add to the VMs
-  extraConfigurations ? []
+  extraConfigurations ? let e = builtins.getEnv "NIXOS_EXTRA_MODULE_PATH";
+                        in if e == "" then [] else [(import e)]
 }:
 
 with pkgs.lib;
@@ -37,9 +38,9 @@ rec {
           ../modules/testing/test-instrumentation.nix # !!! should only get added for automated test runs
           { key = "no-manual"; documentation.nixos.enable = false; }
           { key = "qemu"; system.build.qemu = qemu; }
-        ] ++ optional minimal ../modules/testing/minimal-kernel.nix
-          ++ extraConfigurations;
+        ] ++ optional minimal ../modules/testing/minimal-kernel.nix;
       extraArgs = { inherit nodes; };
+      extraModules = extraConfigurations;
     };
 
 
diff --git a/nixos/lib/eval-config.nix b/nixos/lib/eval-config.nix
index ce90c81df6e5..69ead7cbd6e6 100644
--- a/nixos/lib/eval-config.nix
+++ b/nixos/lib/eval-config.nix
@@ -24,6 +24,8 @@
   check ? true
 , prefix ? []
 , lib ? import ../../lib
+  # Extra modules to include. Defaults to NIXOS_EXTRA_MODULE_PATH.
+  # Otherwise equivalent to adding to modules.
 , extraModules ? let e = builtins.getEnv "NIXOS_EXTRA_MODULE_PATH";
                  in if e == "" then [] else [(import e)]
 }:
diff --git a/nixos/lib/testing.nix b/nixos/lib/testing.nix
index 0bb3fd53e853..733bd8ea9f29 100644
--- a/nixos/lib/testing.nix
+++ b/nixos/lib/testing.nix
@@ -4,8 +4,10 @@
 , minimal ? false
   # Ignored
 , config ? null
-  # Modules to add to each VM
-, extraConfigurations ? [] }:
+, # NixOS configuration to add to the VMs
+  extraConfigurations ? let e = builtins.getEnv "NIXOS_EXTRA_MODULE_PATH";
+                        in if e == "" then [] else [(import e)]
+}:
 
 with import ./build-vms.nix { inherit system pkgs minimal extraConfigurations; };
 with pkgs;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d85a1ddf9a1a..1dd0d109d604 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22362,6 +22362,10 @@ in
                   then configuration
                   else [configuration]
                 );
+
+      # The NIXOS_EXTRA_MODULE_PATH environment variable if Nixpkgs
+      # was invoked via impure.nix.
+      extraModules = config.nixosExtraModules or [];
     }).config.system.build;
 
 
@@ -22405,7 +22409,7 @@ in
             { lib, ... }: {
               config.nixpkgs.pkgs = lib.mkDefault pkgs;
             }
-          )];
+          )] ++ config.nixosExtraModules or [];
         });
     in
       test:
diff --git a/pkgs/top-level/impure.nix b/pkgs/top-level/impure.nix
index dafa351c4e41..56d6979dc4f0 100644
--- a/pkgs/top-level/impure.nix
+++ b/pkgs/top-level/impure.nix
@@ -72,6 +72,11 @@ in
         else overlays homeOverlaysDir
       else []
 
+  # An impurity in NixOS to pass on when invoking pkgs.nixos,
+  # pkgs.nixosTest, pkgs.nixosTests.
+, nixosExtraModules ? let e = builtins.getEnv "NIXOS_EXTRA_MODULE_PATH";
+                      in if e == "" then [] else [(import e)]
+
 , ...
 } @ args:
 
@@ -79,8 +84,12 @@ in
 # not be passed.
 assert args ? localSystem -> !(args ? system || args ? platform);
 
-import ./. (builtins.removeAttrs args [ "system" "platform" ] // {
-  inherit config overlays crossSystem;
+import ./. (builtins.removeAttrs args [ "system" "platform" "nixosExtraModules" ] // {
+  inherit overlays crossSystem;
+  config = config //
+    (if nixosExtraModules == [] then {} else {
+      nixosExtraModules = config.nixosExtraModules or [] ++ nixosExtraModules;
+    });
   # Fallback: Assume we are building packages on the current (build, in GNU
   # Autotools parlance) system.
   localSystem = (if args ? localSystem then {}
