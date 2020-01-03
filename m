From: "timor" <timor.dd@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/opensnitch: init
Date: Fri, 03 Jan 2020 19:47:08 +0000
Message-ID: <76897.patch.57f19aa7cb7f@nixpkgs.nixlore.dev>
In-Reply-To: <76897@nixpkgs.nixlore.dev>
References: <76897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76897/commits/57f19aa7cb7fb634615df1d20471c6da8032715c
X-GitHub-Login: timor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   1 +
 .../modules/services/security/opensnitch.nix  | 176 ++++++++++++++++++
 2 files changed, 177 insertions(+)
 create mode 100644 nixos/modules/services/security/opensnitch.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 1abf87dfcc63..baf31ada00a2 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -769,6 +769,7 @@
   ./services/security/nginx-sso.nix
   ./services/security/oauth2_proxy.nix
   ./services/security/oauth2_proxy_nginx.nix
+  ./services/security/opensnitch.nix
   ./services/security/physlock.nix
   ./services/security/shibboleth-sp.nix
   ./services/security/sks.nix
diff --git a/nixos/modules/services/security/opensnitch.nix b/nixos/modules/services/security/opensnitch.nix
new file mode 100644
index 000000000000..6670a5da3e6e
--- /dev/null
+++ b/nixos/modules/services/security/opensnitch.nix
@@ -0,0 +1,176 @@
+{ config, lib, pkgs, ... }:
+
+
+let
+  cfg = config.services.opensnitch;
+  inherit (pkgs) opensnitchd opensnitch-ui writeText iptables;
+  inherit (lib) nameValuePair mapAttrsToList;
+  inherit (builtins) listToAttrs replaceStrings concatMap;
+  escapeRuleName = name:
+    replaceStrings [ "*" "." "/" ] [ "all" "-" "-" ] name;
+
+  makeAlwaysRuleFile =  rulePath: name': rule: let name = escapeRuleName name'; in
+    nameValuePair (rulePath + "/${name}.json") {
+      source = writeText name (builtins.toJSON ({
+        inherit name;
+        enabled = true;
+        duration = "always";
+      } // rule));
+    };
+
+  makeAlwaysOperatorFile = rulePath: name: operator:
+    makeAlwaysRuleFile rulePath name {action = "allow"; inherit operator; };
+
+  makePackageRuleFile = rulePath: pkg: let
+    name = "nixos-allow-pkg-${lib.strings.getName pkg}";
+    in makeAlwaysOperatorFile rulePath name {
+          type = "regexp";
+          operand = "process.path";
+          data = "${pkg}/.*";
+    };
+
+  makeHostRuleFile = rulePath: type: value: let
+    name = "nixos-allow-${type}-${value}";
+    in makeAlwaysOperatorFile rulePath name {
+      type = "regexp";
+      operand = "dest.${type}";
+      data = replaceStrings [ "." "*" ] [ "\\." ".*" ] value;
+    };
+
+in
+
+{
+
+  options = {
+    services.opensnitch = with lib; {
+      enable = mkEnableOption "opensnitch";
+
+      uiConfig = mkOption {
+        type = types.attrs;
+        description = "JSON attribute set for opensnitch-ui config file.";
+        default = {
+          default_timeout = 60;
+          default_action = "deny";
+          default_duration = "once";
+        };
+        example = ''
+          {
+            default_timeout = 15;
+            default_action = "allow";
+            default_duration = "until restart";
+          }
+        '';
+      };
+
+      startUserService = mkOption {
+        type = types.bool;
+        description = ''
+          If enabled, run the opensnitch-ui process as a user
+          service in the graphical session.  All users' UI processes
+          share the config specified in uiConfig.  If this is disabled,
+          opensnitch-ui must be run by some other means.
+        '';
+        default = true;
+      };
+
+      whitelistPackages = mkOption {
+        type = types.listOf types.package;
+        description = ''
+          List of packages for which to generate rules to allow connections
+          from all processes that are located below
+          a package's store path.  Intended for process rules
+          which should survive NixOS updates.
+        '';
+        default = with pkgs; [ nix ];
+      };
+
+      whitelistHosts = mkOption {
+        type = types.listOf types.attrs;
+        description = ''
+          List of destination hosts for which to create default (regexp) allow rules,
+          regardless of other connection properties.
+        '';
+        default = [];
+        example = ''[ { host = "*.nixos.org" } { ip = "127.0.0.1" } ]'';
+      };
+
+      extraRules = mkOption {
+        type = types.attrsOf types.attrs;
+        description = ''
+          Set of JSON attribute sets describing default opensnitch rules that are written to
+          /etc/opensnitch/rules.
+        '';
+        default = [];
+        example = ''
+          {
+            kerberos_rule = {
+              action = "allow";
+              operator = {
+                type = "list";
+                list = [
+                  {
+                    type = "simple";
+                    operand = "dest.host";
+                    data = "kerberos.example.domain";
+                  }
+                  {
+                    type = "simple";
+                    operand = "dest.port";
+                    data = "88";
+                  }
+                ];
+              };
+            };
+          }
+        '';
+      };
+    };
+  };
+
+  config =
+    let
+      uiConfig = writeText "ui-config.json" (builtins.toJSON cfg.uiConfig);
+    in
+    lib.mkIf cfg.enable {
+
+      environment.etc = listToAttrs (
+        (map (makePackageRuleFile "opensnitchd/rules") cfg.whitelistPackages)
+        ++ concatMap (x: mapAttrsToList (n: v: makeHostRuleFile "opensnitchd/rules" n v) x) cfg.whitelistHosts
+        ++ mapAttrsToList (makeAlwaysRuleFile "opensnitchd/rules") cfg.extraRules
+      );
+
+      environment.systemPackages = if cfg.startUserService then [] else [ opensnitch-ui ];
+
+      systemd.services.opensnitchd = {
+        description = "opensnitch firewall daemon";
+        after = [ "network.target" ];
+        wants = [ "network.target" ];
+        wantedBy = [ "multi-user.target" ];
+        preStart = ''
+          mkdir -p /etc/opensnitchd/rules
+          chown root:root /etc/opensnitchd
+          chmod 700 /etc/opensnitchd
+          # mkdir -p /run/opensnitch
+        '';
+        path = [ iptables ];
+        # For some reason there is a problem with specifying /run for the socket file...
+        # script = "${lib.getBin opensnitch.daemon}/bin/opensnitchd -log-file /var/log/opensnitchd.log -rules-path /etc/opensnitchd/rules -ui-socket unix:///run/opensnitch/osui.sock -debug";
+        script = "${lib.getBin opensnitchd}/bin/opensnitchd -log-file /var/log/opensnitchd.log -rules-path /etc/opensnitchd/rules -ui-socket unix:///tmp/osui.sock";
+        serviceConfig = {
+          Type = "simple";
+          Restart = "always";
+          RestartSec = "30";
+        };
+      };
+
+
+      systemd.user.services.opensnitch-ui = {
+        description = "opensnitch firewall UI process";
+        wantedBy = [ "graphical-session.target" ];
+        partOf = [ "graphical-session.target" ];
+        script = "${lib.getBin opensnitch-ui}/bin/opensnitch-ui --config ${uiConfig} --socket unix:///tmp/osui.sock";
+        unitConfig.ConditionUser = "!@system";
+        enable = cfg.startUserService;
+      };
+    };
+}
