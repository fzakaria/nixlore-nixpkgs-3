From: "Arnold Krille" <arnold@arnoldarts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] Put the container-veth into a host bridge via the systemd-nspawn way.
Date: Sun, 31 Jan 2016 21:26:47 +0000
Message-ID: <12736.patch.8ccf1eee4ca6@nixpkgs.nixlore.dev>
In-Reply-To: <12736@nixpkgs.nixlore.dev>
References: <12736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12736/commits/8ccf1eee4ca600a10ed6b0b20b40b1faa6f78f37
X-GitHub-Login: kampfschlaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No need for own ip-calls when the container-solution already has that.
---
 nixos/modules/virtualisation/containers.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
index 69a5a074a236..488e6529e275 100644
--- a/nixos/modules/virtualisation/containers.nix
+++ b/nixos/modules/virtualisation/containers.nix
@@ -260,6 +260,9 @@ in
 
             if [ "$PRIVATE_NETWORK" = 1 ]; then
               extraFlags+=" --network-veth"
+              if [ -n "$HOST_BRIDGE" ]; then
+                extraFlags+=" --network-bridge=$HOST_BRIDGE"
+              fi
             fi
 
             for iface in $INTERFACES; do
@@ -303,11 +306,9 @@ in
         postStart =
           ''
             if [ "$PRIVATE_NETWORK" = 1 ]; then
-              ifaceHost=ve-$INSTANCE
-              ip link set dev $ifaceHost up
-              if [ -n "$HOST_BRIDGE" ]; then
-                ip link set dev $ifaceHost master $HOST_BRIDGE
-              else
+              if [ -z "$HOST_BRIDGE" ]; then
+                ifaceHost=ve-$INSTANCE
+                ip link set dev $ifaceHost up
                 if [ -n "$HOST_ADDRESS" ]; then
                   ip addr add $HOST_ADDRESS dev $ifaceHost
                 fi
