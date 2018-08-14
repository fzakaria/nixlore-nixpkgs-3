From: "Imuli" <i@imu.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/networking: set broadcast address
Date: Tue, 14 Aug 2018 01:22:02 +0000
Message-ID: <45003.patch.74633687703f@nixpkgs.nixlore.dev>
In-Reply-To: <45003@nixpkgs.nixlore.dev>
References: <45003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45003/commits/74633687703f5d8c2dde85f0fdb29d2d38ccc065
X-GitHub-Login: imuli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes #34026, #26196
---
 nixos/modules/tasks/network-interfaces-scripted.nix | 5 +++--
 nixos/modules/tasks/network-interfaces-systemd.nix  | 7 +++++--
 nixos/modules/tasks/network-interfaces.nix          | 9 +++++++++
 3 files changed, 17 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/tasks/network-interfaces-scripted.nix b/nixos/modules/tasks/network-interfaces-scripted.nix
index f3f6a19318a2..f289a76f3f54 100644
--- a/nixos/modules/tasks/network-interfaces-scripted.nix
+++ b/nixos/modules/tasks/network-interfaces-scripted.nix
@@ -183,14 +183,15 @@ let
                 ${flip concatMapStrings ips (ip:
                   let
                     cidr = "${ip.address}/${toString ip.prefixLength}";
+                    brd = if ip ? broadcast then (if ip.broadcast == null then "brd +" else "brd ${ip.broadcast}") else "";
                   in
                   ''
                     echo "${cidr}" >> $state
                     echo -n "adding address ${cidr}... "
-                    if out=$(ip addr add "${cidr}" dev "${i.name}" 2>&1); then
+                    if out=$(ip addr add "${cidr}" ${brd} dev "${i.name}" 2>&1); then
                       echo "done"
                     elif ! echo "$out" | grep "File exists" >/dev/null 2>&1; then
-                      echo "'ip addr add "${cidr}" dev "${i.name}"' failed: $out"
+                      echo "'ip addr add "${cidr}" ${brd} dev "${i.name}"' failed: $out"
                       exit 1
                     fi
                   ''
diff --git a/nixos/modules/tasks/network-interfaces-systemd.nix b/nixos/modules/tasks/network-interfaces-systemd.nix
index 2318bdd1d582..89d95ae8d9d6 100644
--- a/nixos/modules/tasks/network-interfaces-systemd.nix
+++ b/nixos/modules/tasks/network-interfaces-systemd.nix
@@ -83,8 +83,11 @@ in
           name = mkDefault i.name;
           DHCP = mkForce (dhcpStr
             (if i.useDHCP != null then i.useDHCP else cfg.useDHCP && interfaceIps i == [ ]));
-          address = flip map (interfaceIps i)
-            (ip: "${ip.address}/${toString ip.prefixLength}");
+          addresses = flip map (interfaceIps i)
+            (ip: { addressConfig = {
+              Address = "${ip.address}/${toString ip.prefixLength}";
+              Broadcast = mkIf (ip ? "broadcast" && ip.broadcast != null) ip.broadcast;
+            }; } );
           networkConfig.IPv6PrivacyExtensions = "kernel";
         } ];
       })))
diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
index 20a740ce1f0c..c9a498c34acc 100644
--- a/nixos/modules/tasks/network-interfaces.nix
+++ b/nixos/modules/tasks/network-interfaces.nix
@@ -68,6 +68,15 @@ let
             bits in the prefix (<literal>${if v == 4 then "24" else "64"}</literal>).
           '';
         };
+      } // optionalAttrs (v == 4) {
+        broadcast = mkOption {
+          type = types.nullOr types.str;
+          default = null;
+          description = ''
+            Broadcast address of the interface, which is by default the highest address in the network.
+            For example, with an address/prefixLength of 192.0.2.23/24 the default broadcast address would be 192.0.2.255.
+          '';
+        };
       };
     };
 
