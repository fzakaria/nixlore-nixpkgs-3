From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/ddns-go: init
Date: Mon, 21 Apr 2025 17:24:23 +0000
Message-ID: <400571.patch.ee993135a902@nixpkgs.nixlore.dev>
In-Reply-To: <400571@nixpkgs.nixlore.dev>
References: <400571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400571/commits/ee993135a90214ef13fd7e7a48ad28b220ab72ce
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/networking/ddns-go.nix | 185 ++++++++++++++++++
 2 files changed, 186 insertions(+)
 create mode 100644 nixos/modules/services/networking/ddns-go.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 984b82b90359..5b38790cdb84 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1241,6 +1241,7 @@
   ./services/networking/dae.nix
   ./services/networking/dante.nix
   ./services/networking/ddclient.nix
+  ./services/networking/ddns-go.nix
   ./services/networking/ddns-updater.nix
   ./services/networking/deconz.nix
   ./services/networking/dhcpcd.nix
diff --git a/nixos/modules/services/networking/ddns-go.nix b/nixos/modules/services/networking/ddns-go.nix
new file mode 100644
index 000000000000..2e1b2fe53fc1
--- /dev/null
+++ b/nixos/modules/services/networking/ddns-go.nix
@@ -0,0 +1,185 @@
+{
+  config,
+  lib,
+  pkgs,
+  utils,
+  ...
+}:
+let
+  cfg = config.services.ddns-go;
+  settingsFormat = pkgs.formats.yaml { };
+
+  noConfigFile = cfg.configFile == null;
+  bindPrivileged = cfg.port < 1024;
+
+  # Generate merged ddns-go config with secrets.
+  gen-ddns-go-config = pkgs.writeShellApplication {
+    name = "gen-ddns-go-config";
+    runtimeInputs = with pkgs; [ yq-go ];
+    text =
+      utils.genJqSecretsReplacementSnippet cfg.settings "/run/ddns-go/new"
+      # Merge existing config with new settings, overriding existing values with new ones
+      + lib.optionalString cfg.mutableConfig ''
+        if [ -f /etc/ddns-go/config.yaml ]; then
+
+        yq eval-all 'select(fileIndex == 0) * select(fileIndex == 1)' \
+        /etc/ddns-go/config.yaml /run/ddns-go/new > /run/ddns-go/tmp
+
+        [ -f /run/ddns-go/tmp ] && mv /run/ddns-go/tmp /run/ddns-go/new
+
+        fi
+      ''
+      # Finalize the configuration update by replacing the existing config file.
+      + ''
+        mv /run/ddns-go/new /etc/ddns-go/config.yaml
+        chown --reference=/etc/ddns-go /etc/ddns-go/config.yaml
+      '';
+  };
+in
+{
+  meta.maintainers = with lib.maintainers; [ moraxyc ];
+
+  options = {
+    services.ddns-go = {
+      enable = lib.mkEnableOption "Simple and easy to use DDNS";
+
+      package = lib.mkPackageOption pkgs "ddns-go" { };
+
+      mutableConfig = lib.mkOption {
+        type = lib.types.bool;
+        # The web interface is the primary configuration method recommended by the upstream.
+        default = true;
+        description = "Allow ddns-go to persist settings in the config file.";
+      };
+
+      configFile = lib.mkOption {
+        type = lib.types.nullOr lib.types.path;
+        default = null;
+        description = ''
+          Path to ddns-go config file.
+          Setting this option will override any configuration applied by the settings option.
+        '';
+      };
+
+      extraFlags = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
+        default = [ ];
+        example = [ "-noweb" ];
+        description = ''
+          Extra flags passed to the ddns-go command.
+        '';
+      };
+
+      host = lib.mkOption {
+        type = lib.types.str;
+        default = "localhost";
+        description = ''
+          Address for the web server to listen on.
+        '';
+      };
+
+      port = lib.mkOption {
+        type = lib.types.port;
+        default = 9876;
+        description = ''
+          Port for the web server to listen on.
+        '';
+      };
+
+      settings = lib.mkOption {
+        type = lib.types.submodule {
+          freeformType = settingsFormat.type;
+        };
+        default = { };
+        description = ''
+          The ddns-go configuration, see <https://github.com/jeessy2/ddns-go#readme>
+          for possible options.
+
+          Options containing secret data should be set as an attribute set
+          with the `_secret` attribute. This should be a string or a structured
+          JSON with `quote = false;`, pointing to a file that contains the value.
+
+          Note: This option is ignored if `configFile` is set.
+        '';
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+
+    assertions = [
+      {
+        assertion = cfg.configFile != null -> cfg.settings == { };
+        message = "When services.ddns-go.configFile is set, settings must be empty.";
+      }
+    ];
+
+    systemd.services.ddns-go = {
+      description = "ddns-go dynamic DNS service";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+      serviceConfig = {
+        # Pre-start hook to generate the config file if configFile is not set.
+        # genJqSecretsReplacementSnippet may need to access files outside ReadWritePaths.
+        ExecStartPre = lib.optional noConfigFile "+${lib.getExe gen-ddns-go-config}";
+        ExecStart =
+          "${lib.getExe cfg.package} "
+          + lib.escapeShellArgs (
+            [
+              "-c"
+              (if noConfigFile then "/etc/ddns-go/config.yaml" else cfg.configFile)
+              "-l"
+              "${cfg.host}:${toString cfg.port}"
+            ]
+            ++ cfg.extraFlags
+          );
+        Type = "simple";
+        Restart = "on-failure";
+        RuntimeDirectory = "ddns-go";
+        RuntimeDirectoryMode = "0700";
+        ConfigurationDirectory = "ddns-go";
+        ConfigurationDirectoryMode = "0700";
+
+        # Hardening
+        ReadWritePaths = [ "/etc/ddns-go" ] ++ lib.optional (!noConfigFile) cfg.configFile;
+        # Since configFile permissions cannot be adjusted automatically.
+        DynamicUser = noConfigFile;
+        DeviceAllow = "";
+        LockPersonality = true;
+        MemoryDenyWriteExecute = true;
+        NoNewPrivileges = true;
+        PrivateDevices = true;
+        PrivateTmp = true;
+        ProcSubset = "pid";
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectProc = "invisible";
+        ProtectSystem = "strict";
+        RemoveIPC = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        UMask = "0077";
+        RestrictNamespaces = true;
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+          "AF_NETLINK"
+        ];
+        # Must disable PrivateUsers when binding to privileged ports (<1024)
+        PrivateUsers = !bindPrivileged;
+        AmbientCapabilities = lib.optional bindPrivileged "CAP_NET_BIND_SERVICE";
+        CapabilityBoundingSet = lib.optional bindPrivileged "CAP_NET_BIND_SERVICE";
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [
+          "@system-service"
+          "~@privileged @resources"
+        ];
+      };
+    };
+  };
+}
