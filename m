From: "Mats Rauhala" <mats.rauhala@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] networking.services: Add vpnc module
Date: Fri, 17 Jan 2020 09:13:30 +0000
Message-ID: <77892.patch.428dcc80a61a@nixpkgs.nixlore.dev>
In-Reply-To: <77892@nixpkgs.nixlore.dev>
References: <77892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77892/commits/428dcc80a61adcae101cc901340479caad05c210
X-GitHub-Login: MasseR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix              |  1 +
 nixos/modules/services/networking/vpnc.nix | 97 ++++++++++++++++++++++
 2 files changed, 98 insertions(+)
 create mode 100644 nixos/modules/services/networking/vpnc.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index b6d6f1993922..8d0cf5a9c382 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -746,6 +746,7 @@
   ./services/networking/zeronet.nix
   ./services/networking/zerotierone.nix
   ./services/networking/znc/default.nix
+  ./services/networking/vpnc.nix
   ./services/printing/cupsd.nix
   ./services/scheduling/atd.nix
   ./services/scheduling/chronos.nix
diff --git a/nixos/modules/services/networking/vpnc.nix b/nixos/modules/services/networking/vpnc.nix
new file mode 100644
index 000000000000..0f0c07cee088
--- /dev/null
+++ b/nixos/modules/services/networking/vpnc.nix
@@ -0,0 +1,97 @@
+{ lib, pkgs, config, ... }:
+
+with lib;
+
+let
+
+  buildVpnc = key: value: {
+    name = "vpnc/${key}.conf";
+    value = {
+      text = ''
+        IPSec gateway ${value.gateway}
+        IPSec ID ${value.id}
+        IPSec secret ${value.secret}
+        Xauth username ${value.username}
+        Password helper ${pkgs.systemd}/bin/systemd-ask-password
+        Script ${pkgs.vpnc}/etc/vpnc/vpnc-script
+        '';
+    };
+  };
+  up = pkgs.writeScript "up" ''
+    #!${pkgs.bash}/bin/bash
+    PATH=${makeBinPath [pkgs.nettools pkgs.iproute]}:$PATH
+
+    LOCAL_GATEWAY=$(ip r | grep "default via" | grep -oE "([0-9]+\.[0-9]+\.[0-9]+\.[0-9]+)" | head -n1)
+    ip route del default via $LOCAL_GATEWAY
+    ip route add default dev tun0 proto static scope link metric 50
+    if [ ! -d /var/run/vpnc ]; then
+      mkdir -p /var/run/vpnc
+    fi
+    echo -ne $LOCAL_GATEWAY > /var/run/vpnc/LOCAL_GATEWAY
+  '';
+  down = pkgs.writeScript "down" ''
+    #!${pkgs.bash}/bin/bash
+    PATH=${makeBinPath [pkgs.nettools pkgs.iproute]}:$PATH
+
+    LOCAL_GATEWAY=$(cat /var/run/vpnc/LOCAL_GATEWAY)
+    ip route add default via $LOCAL_GATEWAY
+    ip route del default dev tun0
+  '';
+  buildService = key: value: nameValuePair "vpnc-${key}" {
+    description = "VPNC for ${key}";
+    # No automatic startup, password
+
+    path = [ pkgs.iptables pkgs.nettools pkgs.iproute ];
+    serviceConfig = {
+      ExecStart = "${pkgs.vpnc}/bin/vpnc /etc/vpnc/${key}.conf";
+      ExecStartPost = "${up}";
+      ExecStopPost = "${down}";
+      Type = "forking";
+    };
+  };
+
+  cfg = config.services.networking.vpnc;
+  vpnModule = types.submodule {
+    options = {
+      gateway = mkOption {
+        default = "";
+        type = types.separatedString "";
+        description = "Gateway address";
+      };
+      id = mkOption {
+        default = "linux";
+        type = types.separatedString "";
+        description = "Your group name";
+      };
+      secret = mkOption {
+        default = "";
+        type = types.separatedString "";
+        description = "Your shared secret";
+      };
+      username = mkOption {
+        default = "";
+        type = types.separatedString "";
+        description = "Your username";
+        example = "john.doe@example.com";
+      };
+    };
+  };
+
+in
+
+{
+  options.services.networking.vpnc.servers = mkOption {
+    default = {};
+
+    description = "Each attribute defines a vpn client";
+
+    type = types.attrsOf vpnModule;
+  };
+
+  config = mkIf (cfg.servers != {}) {
+    environment.systemPackages = [ pkgs.vpnc ];
+    boot.kernelModules = [ "tun" ];
+    environment.etc = attrsets.mapAttrs' buildVpnc cfg.servers;
+    systemd.services = listToAttrs (mapAttrsFlatten buildService cfg.servers);
+  };
+}
