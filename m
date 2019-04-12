From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/mptcp: multipath TCP module
Date: Fri, 12 Apr 2019 07:54:36 +0000
Message-ID: <59342.patch.6c1e6d4c300a@nixpkgs.nixlore.dev>
In-Reply-To: <59342@nixpkgs.nixlore.dev>
References: <59342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59342/commits/6c1e6d4c300a53514fb59e6865d24f2ef35064f3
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
index 15990177d741..b0845e913514 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -623,6 +623,7 @@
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
