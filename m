From: =?utf-8?q?Janne_He=C3=9F?= <jannehess@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/dnsdist: init
Date: Mon, 30 Apr 2018 22:51:50 +0000
Message-ID: <39767.patch.8be2f9542f02@nixpkgs.nixlore.dev>
In-Reply-To: <39767@nixpkgs.nixlore.dev>
References: <39767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39767/commits/8be2f9542f024c387f17a8764271f411916ad255
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/services/networking/dnsdist.nix | 62 +++++++++++++++++++
 2 files changed, 63 insertions(+)
 create mode 100644 nixos/modules/services/networking/dnsdist.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index b0889e62f7c5..4dba8397a6c2 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -466,6 +466,7 @@
   ./services/networking/dnschain.nix
   ./services/networking/dnscrypt-proxy.nix
   ./services/networking/dnscrypt-wrapper.nix
+  ./services/networking/dnsdist.nix
   ./services/networking/dnsmasq.nix
   ./services/networking/ejabberd.nix
   ./services/networking/fakeroute.nix
diff --git a/nixos/modules/services/networking/dnsdist.nix b/nixos/modules/services/networking/dnsdist.nix
new file mode 100644
index 000000000000..f4292f0262ac
--- /dev/null
+++ b/nixos/modules/services/networking/dnsdist.nix
@@ -0,0 +1,62 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.dnsdist;
+  configFile = pkgs.writeText "dnsdist.conf" "${cfg.config}";
+in {
+  options = {
+    services.dnsdist = {
+      enable = mkEnableOption "dnsdist DNS loadbalancer";
+
+      config = mkOption {
+        default = "";
+        example = ''
+          newServer({address="2001:4860:4860::8888", qps=1})
+          newServer({address="2001:4860:4860::8844", qps=1})
+          newServer({address="2620:0:ccc::2", qps=10})
+          newServer({address="2620:0:ccd::2", name="dns1", qps=10})
+          newServer("192.168.1.2")
+          setServerPolicy(firstAvailable) -- first server within its QPS limit
+        '';
+        type = types.lines;
+        description = "Verbatim dnsdist configuration to use";
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    assertions = [{
+      assertion = cfg.config != "";
+      message = "You must provide services.dnsdist.config.";
+    }];
+
+    systemd.services.dnsdist = {
+      description = "DNS Loadbalancer";
+      unitConfig.Documentation = "man:dnsdist(1) http://dnsdist.org";
+      wantedBy = [ "multi-user.target" ];
+      after = ["network.target" ];
+
+      serviceConfig = {
+        Type = "notify";
+        Restart = "on-failure";
+        RestartSec = 2;
+        TimeoutStopSec = 5;
+        StartLimitInterval = 0;
+        PrivateTmp = true;
+        PrivateDevices = true;
+        CapabilityBoundingSet = "CAP_NET_BIND_SERVICE CAP_SETGID CAP_SETUID";
+        NoNewPrivileges = true;
+        ExecStartPre = "${pkgs.dnsdist}/bin/dnsdist --uid=${toString config.ids.uids.nobody} --gid=${toString config.ids.gids.nogroup} --config=${configFile} --check-config";
+        # Note: when editing the ExecStart command, keep --supervised and --disable-syslog
+        ExecStart = "${pkgs.dnsdist}/bin/dnsdist --supervised --disable-syslog --uid=${toString config.ids.uids.nobody} --gid=${toString config.ids.gids.nogroup} --config=${configFile}";
+        ProtectSystem = "full";
+        ProtectHome = true;
+        RestrictAddressFamilies = "AF_UNIX AF_INET AF_INET6";
+        LimitNOFILE = 16384;
+        TasksMax = 8192;
+      };
+    };
+  };
+}
