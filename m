From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] nixos/containers: fix bad merge
Date: Wed, 05 Oct 2016 15:05:27 +0000
Message-ID: <19263.patch.0fae418d4802@nixpkgs.nixlore.dev>
In-Reply-To: <19263@nixpkgs.nixlore.dev>
References: <19263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19263/commits/0fae418d4802a21e8cf0f00912bac694f6163a03
X-GitHub-Login: oida
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/containers.nix | 36 ++++++++-------------
 1 file changed, 13 insertions(+), 23 deletions(-)

diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
index e9b928e28fc2..cc193002ad53 100644
--- a/nixos/modules/virtualisation/containers.nix
+++ b/nixos/modules/virtualisation/containers.nix
@@ -348,7 +348,18 @@ in
                     let extraConfig =
                       { boot.isContainer = true;
                         networking.hostName = mkDefault name;
-                        networking.useDHCP = false;
+                        networking.useDHCP = mkDefault false;
+                        systemd.services.dhcpcd.preStart = ''
+                          # Fixes DHCP because dhcpcd fails if this sysctl is not writable
+                          echo 0 > /tmp/container_promote_secondaries
+                          ${pkgs.utillinux}/bin/mount -o bind /tmp/container_promote_secondaries /proc/sys/net/ipv4/conf/eth0/promote_secondaries
+
+                          # Remove nameservers provided by the host
+                          resolvconf -d host || true
+                        '';
+                        systemd.services.dhcpcd.postStop = ''
+                          ${pkgs.utillinux}/bin/umount /proc/sys/net/ipv4/conf/eth0/promote_secondaries
+                        '';
                       };
                     in [ extraConfig ] ++ (map (x: x.value) defs);
                   prefix = [ "containers" name ];
@@ -425,28 +436,7 @@ in
 
           config = mkMerge
             [ (mkIf options.config.isDefined {
-                path = (import ../../lib/eval-config.nix {
-                  inherit system;
-                  modules =
-                    let extraConfig =
-                      { boot.isContainer = true;
-                        networking.hostName = mkDefault name;
-                        networking.useDHCP = mkDefault false;
-                        systemd.services.dhcpcd.preStart = ''
-                          # Fixes DHCP because dhcpcd fails if this sysctl is not writable
-                          echo 0 > /tmp/container_promote_secondaries
-                          ${pkgs.utillinux}/bin/mount -o bind /tmp/container_promote_secondaries /proc/sys/net/ipv4/conf/eth0/promote_secondaries
-
-                          # Remove nameservers provided by the host
-                          resolvconf -d host || true
-                        '';
-                        systemd.services.dhcpcd.postStop = ''
-                          ${pkgs.utillinux}/bin/umount /proc/sys/net/ipv4/conf/eth0/promote_secondaries
-                        '';
-                      };
-                    in [ extraConfig config.config ];
-                  prefix = [ "containers" name ];
-                }).config.system.build.toplevel;
+                path = config.config.system.build.toplevel;
               })
             ];
         }));
