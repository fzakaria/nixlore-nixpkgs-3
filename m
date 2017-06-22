From: "Maximilian K" <maximilian.you@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] network interfaces: restore bridge slaves
Date: Thu, 22 Jun 2017 13:54:55 +0000
Message-ID: <26765.patch.147f7e87b0f8@nixpkgs.nixlore.dev>
In-Reply-To: <26765@nixpkgs.nixlore.dev>
References: <26765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26765/commits/147f7e87b0f8e4a5e994ec16d79ebd66e604b565
X-GitHub-Login: mxxz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/network-interfaces-scripted.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/tasks/network-interfaces-scripted.nix b/nixos/modules/tasks/network-interfaces-scripted.nix
index f6f104ce7a68..8976c6af7dd7 100644
--- a/nixos/modules/tasks/network-interfaces-scripted.nix
+++ b/nixos/modules/tasks/network-interfaces-scripted.nix
@@ -232,7 +232,7 @@ let
             before = [ "network-setup.service" (subsystemDevice n) ];
             serviceConfig.Type = "oneshot";
             serviceConfig.RemainAfterExit = true;
-            path = [ pkgs.iproute ];
+            path = with pkgs; [ iproute gawk ];
             script = ''
               # Remove Dead Interfaces
               echo "Removing old bridge ${n}..."
@@ -251,6 +251,11 @@ let
                 ${i}
               '')}" > /run/${n}.interfaces
 
+              # Enslave previously attached interfaces
+              [ -f /run/${n}.slaves ] && for ifname in `cat /run/${n}.slaves`; do
+                ip link set "$ifname" master "${n}"
+              done
+
               # Enable stp on the interface
               ${optionalString v.rstp ''
                 echo 2 >/sys/class/net/${n}/bridge/stp_state
@@ -263,6 +268,10 @@ let
               ip link del "${n}" || true
               rm -f /run/${n}.interfaces
             '';
+            preStop = ''
+              # Save currently attached slaves
+              ip link | grep master | awk '{print $2,$9}' | grep "${n}" | cut -d ":" -f 1 > /run/${n}.slaves
+            '';
             reload = ''
               # Un-enslave child interfaces (old list of interfaces)
               for interface in `cat /run/${n}.interfaces`; do
