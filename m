From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/network-interfaces: add virtualMultiQueue option
Date: Thu, 24 Dec 2026 11:28:00 +0000
Message-ID: <606863.patch.0d0913f3b6ab@nixpkgs.nixlore.dev>
In-Reply-To: <606863@nixpkgs.nixlore.dev>
References: <606863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606863/commits/0d0913f3b6ab9957cadf97bd5f0c02bb1ed6b4af
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 nixos/modules/tasks/network-interfaces-scripted.nix |  4 +++-
 nixos/modules/tasks/network-interfaces-systemd.nix  |  3 +++
 nixos/modules/tasks/network-interfaces.nix          | 10 ++++++++++
 nixos/tests/networking/networkd-and-scripted.nix    |  8 ++++++++
 4 files changed, 24 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/tasks/network-interfaces-scripted.nix b/nixos/modules/tasks/network-interfaces-scripted.nix
index 001f98a99e28..8fb7a6faa26d 100644
--- a/nixos/modules/tasks/network-interfaces-scripted.nix
+++ b/nixos/modules/tasks/network-interfaces-scripted.nix
@@ -346,7 +346,9 @@ let
             script = ''
               ip tuntap add dev "${i.name}" mode "${i.virtualType}" ${
                 lib.optionalString (i.virtualOwner != null) ''user "${i.virtualOwner}"''
-              } ${lib.optionalString (i.virtualGroup != null) ''group "${i.virtualGroup}"''}
+              } ${
+                lib.optionalString (i.virtualGroup != null) ''group "${i.virtualGroup}"''
+              } ${lib.optionalString i.virtualMultiQueue "multi_queue"}
             '';
             postStop = ''
               ip link del dev ${i.name} || true
diff --git a/nixos/modules/tasks/network-interfaces-systemd.nix b/nixos/modules/tasks/network-interfaces-systemd.nix
index 6b86fb704334..cce9ec50302d 100644
--- a/nixos/modules/tasks/network-interfaces-systemd.nix
+++ b/nixos/modules/tasks/network-interfaces-systemd.nix
@@ -98,6 +98,9 @@ let
             }
             // optionalAttrs (i.virtualGroup != null) {
               Group = i.virtualGroup;
+            }
+            // optionalAttrs i.virtualMultiQueue {
+              MultiQueue = true;
             };
         };
       };
diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
index 7a22a45548f4..50b4606f787f 100644
--- a/nixos/modules/tasks/network-interfaces.nix
+++ b/nixos/modules/tasks/network-interfaces.nix
@@ -364,6 +364,16 @@ let
           '';
         };
 
+        virtualMultiQueue = mkOption {
+          default = false;
+          type = types.bool;
+          description = ''
+            In case of a virtual device, whether to create it with multi-queue
+            support. This must match the mode in which the program that
+            attaches to the device opens it.
+          '';
+        };
+
         virtualType = mkOption {
           default = if hasPrefix "tun" name then "tun" else "tap";
           defaultText = literalExpression ''if hasPrefix "tun" name then "tun" else "tap"'';
diff --git a/nixos/tests/networking/networkd-and-scripted.nix b/nixos/tests/networking/networkd-and-scripted.nix
index ac0970728701..995b4421874b 100644
--- a/nixos/tests/networking/networkd-and-scripted.nix
+++ b/nixos/tests/networking/networkd-and-scripted.nix
@@ -1168,6 +1168,11 @@ let
           virtualOwner = null;
           virtualGroup = "root";
         };
+        networking.interfaces.tun2 = {
+          virtual = true;
+          virtualOwner = null;
+          virtualMultiQueue = true;
+        };
       };
 
       testScript = ''
@@ -1175,6 +1180,7 @@ let
         tap0: tap persist
         tun0: tun persist user 0
         tun1: tun persist group 0
+        tun2: tun multi_queue persist
         """.strip()
 
         with subtest("Wait for networking to come up"):
@@ -1227,6 +1233,8 @@ let
             machine.sleep(10)
             machine.succeed("systemctl stop tun1-netdev")
             machine.sleep(10)
+            machine.succeed("systemctl stop tun2-netdev")
+            machine.sleep(10)
             residue = machine.succeed("ip tuntap list")
             assert (
                 residue == ""
