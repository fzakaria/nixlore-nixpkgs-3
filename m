From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/mptcp: multipath TCP module
Date: Wed, 04 Sep 2019 08:18:49 +0000
Message-ID: <68092.patch.385fe6c6a7a8@nixpkgs.nixlore.dev>
In-Reply-To: <68092@nixpkgs.nixlore.dev>
References: <68092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68092/commits/385fe6c6a7a8a91603ffed3dca0c610a9ac47986
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sane defaults for configuration of MPTCP kernel.
---
 nixos/modules/module-list.nix                 |  1 +
 .../services/networking/mptcp/default.nix     | 69 +++++++++++++++++++
 .../services/networking/mptcp/mptcp_up_raw    | 50 ++++++++++++++
 3 files changed, 120 insertions(+)
 create mode 100644 nixos/modules/services/networking/mptcp/default.nix
 create mode 100755 nixos/modules/services/networking/mptcp/mptcp_up_raw

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 6b578cd5619f..0936ec498d6c 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -638,6 +638,7 @@
   ./services/networking/monero.nix
   ./services/networking/morty.nix
   ./services/networking/miredo.nix
+  ./services/networking/mptcp/default.nix
   ./services/networking/mstpd.nix
   ./services/networking/mtprotoproxy.nix
   ./services/networking/murmur.nix
diff --git a/nixos/modules/services/networking/mptcp/default.nix b/nixos/modules/services/networking/mptcp/default.nix
new file mode 100644
index 000000000000..7613b820786d
--- /dev/null
+++ b/nixos/modules/services/networking/mptcp/default.nix
@@ -0,0 +1,69 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.networking.mptcp;
+
+  mptcpUp = ./mptcp_up_raw;
+in
+{
+  options.networking.mptcp = {
+
+    enable = mkEnableOption "Multipath TCP (MPTCP)";
+
+    debug = mkEnableOption "Debug support";
+
+    package = mkOption {
+      type = types.package;
+      default = pkgs.linux_mptcp;
+      description = ''
+        Default mptcp kernel to use.
+      '';
+    };
+
+    scheduler = mkOption {
+      type = types.enum [ "redundant" "lowrtt" "roundrobin" "default" ];
+      default = "lowrtt";
+      description = ''
+        How to schedule packets on the different subflows.
+      '';
+    };
+
+    pathManager = mkOption {
+      type = types.enum [ "fullmesh" "ndiffports" "netlink" ];
+      default = "fullmesh";
+      description = ''
+        Subflow creation strategy.
+        Netlink is only available in the development version of mptcp.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable (mkMerge [
+    {
+      # to name routing tables
+      networking.iproute2.enable = true;
+
+      boot.kernelPackages = pkgs.linuxPackagesFor cfg.package;
+
+      boot.kernel.sysctl = {
+        "net.mptcp.mptcp_scheduler" = cfg.scheduler;
+        "net.mptcp.mptcp_path_manager" = cfg.pathManager;
+        "net.ipv4.tcp_congestion_control" = "olia";
+      };
+    }
+
+    (mkIf (!config.networking.networkmanager.enable) {
+      warnings = [ "You have `networkmanager` disabled. Expect things to break." ];
+    })
+
+    # if networkmanager is enabled, handle routing tables
+    (mkIf config.networking.networkmanager.enable {
+      networking.networkmanager.dispatcherScripts = [
+          { source = mptcpUp; type = "basic"; }
+        ];
+     })
+
+   ]);
+}
diff --git a/nixos/modules/services/networking/mptcp/mptcp_up_raw b/nixos/modules/services/networking/mptcp/mptcp_up_raw
new file mode 100755
index 000000000000..0e6cd1e12e9b
--- /dev/null
+++ b/nixos/modules/services/networking/mptcp/mptcp_up_raw
@@ -0,0 +1,50 @@
+#!/bin/sh
+# A script for setting up routing tables for MPTCP
+
+# see http://multipath-tcp.org/pmwiki.php/Users/ConfigureRouting
+# can check with (ins)[root@client:~]# journalctl -b -u NetworkManager-dispatcher.service
+# Copy this script into /etc/network/if-up.d/
+
+set -ex
+STATUS=$2
+
+RT_TABLE=/etc/iproute2/rt_tables
+
+if [ "$DEVICE_IFACE" = "lo" ]; then
+
+	logger -p user.debug -t mptcp "if localhost or $MODE then abort "
+	exit 0
+elif [ -z "$DEVICE_IFACE" ]; then
+	logger -p user.info -t mptcp "Ignoring empty interface"
+	exit 0
+fi
+
+
+if [ $(grep -c "$DEVICE_IFACE" "$RT_TABLE") -eq 0 ]; then
+	echo "Adding new routing table $DEVICE_IFACE"
+
+	logger -p user.info -t mptcp "Adding new routing table $DEVICE_IFACE"
+	NUM=$(wc -l < "$RT_TABLE")
+	# RT_TABLE doesn't contain a newline
+	echo -e "\n$NUM  $DEVICE_IFACE" >> "$RT_TABLE"
+fi
+
+if [ -n "$DHCP4_IP_ADDRESS" ]; then
+	SUBNET=`echo $IP4_ADDRESS_0 | cut -d \   -f 1 | cut -d / -f 2`
+	ip route add to "$DHCP4_NETWORK_NUMBER/$SUBNET" dev "$DEVICE_IFACE" scope link table "$DEVICE_IFACE"
+	ip route add default via $DHCP4_ROUTERS dev "$DEVICE_IFACE" table "$DEVICE_IFACE"
+	ip rule add from "$DHCP4_IP_ADDRESS" table "$DEVICE_IFACE"
+else
+	# PPP-interface
+	IPADDR=`echo $IP4_ADDRESS_0 | cut -d \   -f 1 | cut -d / -f 1`
+
+	# if gateway is set (manual configuration)
+	if [ ! -z "$IP4_GATEWAY" ]; then
+		ip route add default via "$IP4_GATEWAY" dev "$DEVICE_IFACE" table "$DEVICE_IFACE"
+	else
+		ip route add default dev "$DEVICE_IP_IFACE" scope link table "$DEVICE_IFACE"
+	fi
+
+	ip rule add from "$IPADDR" table "$DEVICE_IFACE"
+fi
+
