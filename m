From: "Arnold Krille" <arnold@arnoldarts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] clean up the containers.
Date: Sun, 31 Jan 2016 21:26:40 +0000
Message-ID: <12736.patch.58aa9bfe8ee8@nixpkgs.nixlore.dev>
In-Reply-To: <12736@nixpkgs.nixlore.dev>
References: <12736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12736/commits/58aa9bfe8ee8e7054623188315bc98fa87d74cb0
X-GitHub-Login: kampfschlaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hostBridge now takes precedence over hostAddress and hostAddress6.
---
 nixos/modules/virtualisation/containers.nix | 50 ++++++++++-----------
 1 file changed, 23 insertions(+), 27 deletions(-)

diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
index 0e750436fd28..56944d02c343 100644
--- a/nixos/modules/virtualisation/containers.nix
+++ b/nixos/modules/virtualisation/containers.nix
@@ -101,12 +101,22 @@ in
               '';
             };
 
+            hostBridge = mkOption {
+              type = types.nullOr types.string;
+              default = null;
+              example = "br0";
+              description = ''
+                Put the host-side of the veth-pair into the named bridge.
+                Only one of hostAddress* or hostBridge can be given.
+              '';
+            };
             hostAddress = mkOption {
               type = types.nullOr types.string;
               default = null;
               example = "10.231.136.1";
               description = ''
                 The IPv4 address assigned to the host interface.
+                (Not used when hostBridge is set.)
               '';
             };
 
@@ -116,19 +126,10 @@ in
               example = "fc00::1";
               description = ''
                 The IPv6 address assigned to the host interface.
+                (Not used when hostBridge is set.)
               '';
             };
 
-            hostBridge = mkOption {
-              type = types.nullOr types.string;
-              default = null;
-              example = "br0";
-              description = ''
-                Put the host-side of the veth-pair into the named bridge.
-                CAUTION: only one of hostAddress or hostBridge can be given.
-                         hostAddress currently takes precedence
-              '';
-            };
 
             localAddress = mkOption {
               type = types.nullOr types.string;
@@ -229,11 +230,6 @@ in
             # Clean up existing machined registration and interfaces.
             machinectl terminate "$INSTANCE" 2> /dev/null || true
 
-            if [ "$PRIVATE_NETWORK" = 1 ]; then
-              ip link del dev "ve-$INSTANCE" 2> /dev/null || true
-            fi
-
-
             if [ "$PRIVATE_NETWORK" = 1 ]; then
               ip link del dev "ve-$INSTANCE" 2> /dev/null || true
             fi
@@ -300,21 +296,21 @@ in
             if [ "$PRIVATE_NETWORK" = 1 ]; then
               ifaceHost=ve-$INSTANCE
               ip link set dev $ifaceHost up
-              if [ -n "$HOST_ADDRESS" ]; then
-                ip addr add $HOST_ADDRESS dev $ifaceHost
+              if [ -n "$HOST_BRIDGE" ]; then
+                ip link set dev $ifaceHost master $HOST_BRIDGE
+              else
+                if [ -n "$HOST_ADDRESS" ]; then
+                  ip addr add $HOST_ADDRESS dev $ifaceHost
+                fi
                 if [ -n "$HOST_ADDRESS6" ]; then
-                  ip addr add $HOST_ADDRESS6 dev $ifaceHost
+                  ip -6 addr add $HOST_ADDRESS6 dev $ifaceHost
                 fi
-              else
-                if [ -n "$HOST_BRIDGE" ]; then
-                  ip link set dev $ifaceHost master $HOST_BRIDGE
+                if [ -n "$LOCAL_ADDRESS" ]; then
+                  ip route add $LOCAL_ADDRESS dev $ifaceHost
+                fi
+                if [ -n "$LOCAL_ADDRESS6" ]; then
+                  ip -6 route add $LOCAL_ADDRESS6 dev $ifaceHost
                 fi
-              fi
-              if [ -n "$LOCAL_ADDRESS" -a -z "$HOST_BRIDGE" ]; then
-                ip route add $LOCAL_ADDRESS dev $ifaceHost
-              fi
-              if [ -n "$LOCAL_ADDRESS6" -a -z "$HOST_BRIDGE" ]; then
-                ip route add $LOCAL_ADDRESS6 dev $ifaceHost
               fi
             fi
 
