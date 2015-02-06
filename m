From: =?utf-8?q?Val=C3=A9rian_Galliat?= <val@codejam.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Support IPv6 inside containers
Date: Fri, 06 Feb 2015 23:08:27 +0000
Message-ID: <6208.patch.c40932add9c4@nixpkgs.nixlore.dev>
In-Reply-To: <6208@nixpkgs.nixlore.dev>
References: <6208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6208/commits/c40932add9c4e31751e6e3058a7de14c1bcaa03f
X-GitHub-Login: valeriangalliat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/containers.nix | 40 +++++++++++++++++++++
 1 file changed, 40 insertions(+)

diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
index c461cf8c00cb..b9b65f989095 100644
--- a/nixos/modules/virtualisation/containers.nix
+++ b/nixos/modules/virtualisation/containers.nix
@@ -30,6 +30,13 @@ let
         if [ -n "$LOCAL_ADDRESS" ]; then
           ip addr add $LOCAL_ADDRESS dev eth0
         fi
+        if [ -n "$HOST_IPV6_ADDRESS" ]; then
+          ip route add $HOST_IPV6_ADDRESS dev eth0
+          ip route add default via $HOST_IPV6_ADDRESS
+        fi
+        if [ -n "$LOCAL_IPV6_ADDRESS" ]; then
+          ip addr add $LOCAL_IPV6_ADDRESS dev eth0
+        fi
       fi
 
       # Start the regular stage 1 script, passing the bind-mounted
@@ -119,6 +126,25 @@ in
               '';
             };
 
+            hostIPv6Address = mkOption {
+              type = types.nullOr types.string;
+              default = null;
+              example = "fc00::1";
+              description = ''
+                The IPv6 address assigned to the host interface.
+              '';
+            };
+
+            localIPv6Address = mkOption {
+              type = types.nullOr types.string;
+              default = null;
+              example = "fc00::2";
+              description = ''
+                The IPv6 address assigned to <literal>eth0</literal>
+                in the container.
+              '';
+            };
+
             autoStart = mkOption {
               type = types.bool;
               default = false;
@@ -244,6 +270,8 @@ in
               --setenv PRIVATE_NETWORK="$PRIVATE_NETWORK" \
               --setenv HOST_ADDRESS="$HOST_ADDRESS" \
               --setenv LOCAL_ADDRESS="$LOCAL_ADDRESS" \
+              --setenv HOST_IPV6_ADDRESS="$HOST_IPV6_ADDRESS" \
+              --setenv LOCAL_IPV6_ADDRESS="$LOCAL_IPV6_ADDRESS" \
               --setenv PATH="$PATH" \
               ${containerInit} "''${SYSTEM_PATH:-/nix/var/nix/profiles/system}/init"
           '';
@@ -259,6 +287,12 @@ in
               if [ -n "$LOCAL_ADDRESS" ]; then
                 ip route add $LOCAL_ADDRESS dev $ifaceHost
               fi
+              if [ -n "$HOST_IPV6_ADDRESS" ]; then
+                ip addr add $HOST_IPV6_ADDRESS dev $ifaceHost
+              fi
+              if [ -n "$LOCAL_IPV6_ADDRESS" ]; then
+                ip route add $LOCAL_IPV6_ADDRESS dev $ifaceHost
+              fi
             fi
           '';
 
@@ -319,6 +353,12 @@ in
               ${optionalString (cfg.localAddress != null) ''
                 LOCAL_ADDRESS=${cfg.localAddress}
               ''}
+              ${optionalString (cfg.hostIPv6Address != null) ''
+                HOST_IPV6_ADDRESS=${cfg.hostIPv6Address}
+              ''}
+              ${optionalString (cfg.localIPv6Address != null) ''
+                LOCAL_IPV6_ADDRESS=${cfg.localIPv6Address}
+              ''}
             ''}
            ${optionalString cfg.autoStart ''
              AUTO_START=1
