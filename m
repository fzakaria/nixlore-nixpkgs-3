From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] litellm: move the command line options to a generic module
Date: Wed, 04 Nov 2026 22:11:00 +0000
Message-ID: <583340.patch.1bc32879b20a@nixpkgs.nixlore.dev>
In-Reply-To: <583340@nixpkgs.nixlore.dev>
References: <583340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583340/commits/1bc32879b20a0d771844da09276607e0ee98968d
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`modules/generic/pkgs/by-name/li/litellm/commands/litellm.nix` has the
`host` and `port` options, and `pkgs.litellm.commandModules.litellm`
exposes it. `services.litellm` of NixOS is now a submodule that imports
it, and sets `portable.flags.config` to the file from `settings`. The
option paths and the option documentation do not change. In `ExecStart`,
`--config` now comes first.

Assisted-by: Claude:claude-opus-5-5
---
 .../by-name/li/litellm/commands/litellm.nix   |  68 ++++
 nixos/modules/services/misc/litellm.nix       | 322 +++++++++---------
 pkgs/by-name/li/litellm/package.nix           |  23 +-
 3 files changed, 249 insertions(+), 164 deletions(-)
 create mode 100644 modules/generic/pkgs/by-name/li/litellm/commands/litellm.nix

diff --git a/modules/generic/pkgs/by-name/li/litellm/commands/litellm.nix b/modules/generic/pkgs/by-name/li/litellm/commands/litellm.nix
new file mode 100644
index 000000000000..5ce0a0446ea3
--- /dev/null
+++ b/modules/generic/pkgs/by-name/li/litellm/commands/litellm.nix
@@ -0,0 +1,68 @@
+# Command line of `litellm`, in a module that is not specific to a module class.
+# `nixos/modules/services/misc/litellm.nix` uses it, and
+# `passthru.commandModules.litellm` of `pkgs.litellm` exposes it. See "Modules
+# of a package" in the Nixpkgs manual for why it is in this directory.
+#
+# This module does not set `--config`. The consumer sets
+# `portable.flags.config` to the configuration file.
+
+{
+  lib,
+  config,
+  ...
+}:
+let
+  inherit (lib)
+    getExe
+    mkOption
+    types
+    ;
+in
+{
+  imports = [
+    # Not `lib.genericModules`: the `lib` module argument may come from a
+    # different Nixpkgs version than this file.
+    (lib.modules.importApply ../../../../../../../lib/modules/generic/command-line.nix {
+      prefix = [ "portable" ];
+    })
+  ];
+
+  options = {
+    package = mkOption {
+      description = "The litellm package to use.";
+      type = types.package;
+    };
+
+    host = mkOption {
+      type = types.str;
+      default = "127.0.0.1";
+      example = "0.0.0.0";
+      description = ''
+        The host address which the LiteLLM server HTTP interface listens to.
+      '';
+    };
+
+    port = mkOption {
+      type = types.port;
+      default = 8080;
+      example = 11111;
+      description = ''
+        Which port the LiteLLM server listens to.
+      '';
+    };
+  };
+
+  config = {
+    portable.executable = getExe config.package;
+
+    portable.flagFormat = flag: {
+      option = "--${flag}";
+      explicitBool = false;
+      sep = null;
+    };
+
+    portable.flags = {
+      inherit (config) host port;
+    };
+  };
+}
diff --git a/nixos/modules/services/misc/litellm.nix b/nixos/modules/services/misc/litellm.nix
index c23b99e5ef71..e7d84e61583a 100644
--- a/nixos/modules/services/misc/litellm.nix
+++ b/nixos/modules/services/misc/litellm.nix
@@ -41,123 +41,127 @@ let
   '';
 in
 {
-  options = {
-    services.litellm = {
-      enable = lib.mkEnableOption "LiteLLM server";
-      package = lib.mkPackageOption pkgs "litellm" { };
-
-      stateDir = lib.mkOption {
-        type = types.path;
-        default = "/var/lib/litellm";
-        example = "/home/foo";
-        description = "State directory of LiteLLM.";
-      };
-
-      host = lib.mkOption {
-        type = types.str;
-        default = "127.0.0.1";
-        example = "0.0.0.0";
-        description = ''
-          The host address which the LiteLLM server HTTP interface listens to.
-        '';
-      };
-
-      port = lib.mkOption {
-        type = types.port;
-        default = 8080;
-        example = 11111;
-        description = ''
-          Which port the LiteLLM server listens to.
-        '';
-      };
-
-      settings = lib.mkOption {
-        type = types.submodule {
-          freeformType = settingsFormat.type;
-          options = {
-            model_list = lib.mkOption {
-              type = settingsFormat.type;
-              description = ''
-                List of supported models on the server, with model-specific configs.
-              '';
-              default = [ ];
-            };
-            router_settings = lib.mkOption {
-              type = settingsFormat.type;
-              description = ''
-                LiteLLM Router settings
-              '';
-              default = { };
-            };
-
-            litellm_settings = lib.mkOption {
-              type = settingsFormat.type;
-              description = ''
-                LiteLLM Module settings
-              '';
-              default = { };
-            };
-
-            general_settings = lib.mkOption {
-              type = settingsFormat.type;
-              description = ''
-                LiteLLM Server settings
-              '';
-              default = { };
-            };
-
-            environment_variables = lib.mkOption {
-              type = settingsFormat.type;
-              description = ''
-                Environment variables to pass to the Lite
-              '';
-              default = { };
+  options.services.litellm = lib.mkOption {
+    default = { };
+    description = ''
+      LiteLLM, an LLM gateway.
+    '';
+
+    # The options of the command line are next to the package, so that a
+    # system that does not use NixOS can use them too.
+    type = types.submoduleWith {
+      modules = [
+        ../../../../modules/generic/pkgs/by-name/li/litellm/commands/litellm.nix
+        (
+          { config, ... }:
+          {
+            options = {
+              enable = lib.mkEnableOption "LiteLLM server";
+              package = lib.mkOption {
+                default = pkgs.litellm;
+                defaultText = lib.literalExpression "pkgs.litellm";
+              };
+
+              stateDir = lib.mkOption {
+                type = types.path;
+                default = "/var/lib/litellm";
+                example = "/home/foo";
+                description = "State directory of LiteLLM.";
+              };
+
+              settings = lib.mkOption {
+                type = types.submodule {
+                  freeformType = settingsFormat.type;
+                  options = {
+                    model_list = lib.mkOption {
+                      type = settingsFormat.type;
+                      description = ''
+                        List of supported models on the server, with model-specific configs.
+                      '';
+                      default = [ ];
+                    };
+                    router_settings = lib.mkOption {
+                      type = settingsFormat.type;
+                      description = ''
+                        LiteLLM Router settings
+                      '';
+                      default = { };
+                    };
+
+                    litellm_settings = lib.mkOption {
+                      type = settingsFormat.type;
+                      description = ''
+                        LiteLLM Module settings
+                      '';
+                      default = { };
+                    };
+
+                    general_settings = lib.mkOption {
+                      type = settingsFormat.type;
+                      description = ''
+                        LiteLLM Server settings
+                      '';
+                      default = { };
+                    };
+
+                    environment_variables = lib.mkOption {
+                      type = settingsFormat.type;
+                      description = ''
+                        Environment variables to pass to the Lite
+                      '';
+                      default = { };
+                    };
+                  };
+                };
+                default = { };
+                description = ''
+                  Configuration for LiteLLM.
+                  See <https://docs.litellm.ai/docs/proxy/configs> for more.
+                '';
+              };
+
+              environment = lib.mkOption {
+                type = types.attrsOf types.str;
+                default = {
+                  SCARF_NO_ANALYTICS = "True";
+                  DO_NOT_TRACK = "True";
+                  ANONYMIZED_TELEMETRY = "False";
+                };
+                example = ''
+                  {
+                    NO_DOCS="True";
+                  }
+                '';
+                description = ''
+                  Extra environment variables for LiteLLM.
+                '';
+              };
+
+              environmentFile = lib.mkOption {
+                description = ''
+                  Environment file to be passed to the systemd service.
+                  Useful for passing secrets to the service to prevent them from being
+                  world-readable in the Nix store.
+                '';
+                type = lib.types.nullOr lib.types.path;
+                default = null;
+                example = "/var/lib/secrets/liteLLMSecrets";
+              };
+
+              openFirewall = lib.mkOption {
+                type = types.bool;
+                default = false;
+                description = ''
+                  Whether to open the firewall for LiteLLM.
+                  This adds `services.litellm.port` to `networking.firewall.allowedTCPPorts`.
+                '';
+              };
             };
-          };
-        };
-        default = { };
-        description = ''
-          Configuration for LiteLLM.
-          See <https://docs.litellm.ai/docs/proxy/configs> for more.
-        '';
-      };
 
-      environment = lib.mkOption {
-        type = types.attrsOf types.str;
-        default = {
-          SCARF_NO_ANALYTICS = "True";
-          DO_NOT_TRACK = "True";
-          ANONYMIZED_TELEMETRY = "False";
-        };
-        example = ''
-          {
-            NO_DOCS="True";
+            config.portable.flags.config = settingsFormat.generate "config.yaml" config.settings;
           }
-        '';
-        description = ''
-          Extra environment variables for LiteLLM.
-        '';
-      };
-
-      environmentFile = lib.mkOption {
-        description = ''
-          Environment file to be passed to the systemd service.
-          Useful for passing secrets to the service to prevent them from being
-          world-readable in the Nix store.
-        '';
-        type = lib.types.nullOr lib.types.path;
-        default = null;
-        example = "/var/lib/secrets/liteLLMSecrets";
-      };
-
-      openFirewall = lib.mkOption {
-        type = types.bool;
-        default = false;
-        description = ''
-          Whether to open the firewall for LiteLLM.
-          This adds `services.litellm.port` to `networking.firewall.allowedTCPPorts`.
-        '';
-      };
+        )
+      ];
     };
   };
 
@@ -184,53 +188,49 @@ in
       }
       // cfg.environment;
 
-      serviceConfig =
-        let
-          configFile = settingsFormat.generate "config.yaml" cfg.settings;
-        in
-        {
-          ExecStartPre = [
-            # Seed tokenizer cache with fixed-output files so startup does not
-            # depend on outbound network access.
-            seedTiktokenCacheScript
-
-            # LiteLLM may rewrite/copy UI assets with read-only permissions
-            # during previous runs; normalize writability on each start.
-            "${pkgs.runtimeShell} -euc 'chmod -R u+rwX ${cfg.stateDir}/ui'"
-          ];
-          ExecStart = "${lib.getExe cfg.package} --host \"${cfg.host}\" --port ${toString cfg.port} --config ${configFile}";
-          EnvironmentFile = lib.optional (cfg.environmentFile != null) cfg.environmentFile;
-          WorkingDirectory = cfg.stateDir;
-          StateDirectory = [
-            "litellm"
-            "litellm/ui"
-            "litellm/tiktoken-cache"
-          ];
-          RuntimeDirectory = "litellm";
-          RuntimeDirectoryMode = "0755";
-          PrivateTmp = true;
-          DynamicUser = true;
-          DevicePolicy = "closed";
-          LockPersonality = true;
-          PrivateUsers = true;
-          ProtectHome = true;
-          ProtectHostname = true;
-          ProtectKernelLogs = true;
-          ProtectKernelModules = true;
-          ProtectKernelTunables = true;
-          ProtectControlGroups = true;
-          RestrictNamespaces = true;
-          RestrictRealtime = true;
-          SystemCallArchitectures = "native";
-          UMask = "0077";
-          RestrictAddressFamilies = [
-            "AF_INET"
-            "AF_INET6"
-            "AF_UNIX"
-          ];
-          ProtectClock = true;
-          ProtectProc = "invisible";
-        };
+      serviceConfig = {
+        ExecStartPre = [
+          # Seed tokenizer cache with fixed-output files so startup does not
+          # depend on outbound network access.
+          seedTiktokenCacheScript
+
+          # LiteLLM may rewrite/copy UI assets with read-only permissions
+          # during previous runs; normalize writability on each start.
+          "${pkgs.runtimeShell} -euc 'chmod -R u+rwX ${cfg.stateDir}/ui'"
+        ];
+        ExecStart = lib.escapeShellArgs cfg.portable.argv;
+        EnvironmentFile = lib.optional (cfg.environmentFile != null) cfg.environmentFile;
+        WorkingDirectory = cfg.stateDir;
+        StateDirectory = [
+          "litellm"
+          "litellm/ui"
+          "litellm/tiktoken-cache"
+        ];
+        RuntimeDirectory = "litellm";
+        RuntimeDirectoryMode = "0755";
+        PrivateTmp = true;
+        DynamicUser = true;
+        DevicePolicy = "closed";
+        LockPersonality = true;
+        PrivateUsers = true;
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectControlGroups = true;
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        SystemCallArchitectures = "native";
+        UMask = "0077";
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+          "AF_UNIX"
+        ];
+        ProtectClock = true;
+        ProtectProc = "invisible";
+      };
     };
 
     networking.firewall = lib.mkIf cfg.openFirewall { allowedTCPPorts = [ cfg.port ]; };
diff --git a/pkgs/by-name/li/litellm/package.nix b/pkgs/by-name/li/litellm/package.nix
index 7610a0c3398e..3c6f62e24a8a 100644
--- a/pkgs/by-name/li/litellm/package.nix
+++ b/pkgs/by-name/li/litellm/package.nix
@@ -1,6 +1,10 @@
-{ lib, python3Packages }:
+{
+  lib,
+  path,
+  python3Packages,
+}:
 
-python3Packages.toPythonApplication (
+(python3Packages.toPythonApplication (
   python3Packages.litellm.overridePythonAttrs (oldAttrs: {
     dependencies =
       (oldAttrs.dependencies or [ ])
@@ -13,4 +17,17 @@ python3Packages.toPythonApplication (
         ] oldAttrs.optional-dependencies
       );
   })
-)
+)).overrideAttrs
+  (
+    finalAttrs: prevAttrs: {
+      passthru = prevAttrs.passthru // {
+        commandModules = lib.modules.commandTree {
+          # In `modules`, not in this directory, so that the sandbox that builds
+          # the option documentation contains it. See "Modules of a package" in
+          # the Nixpkgs manual.
+          directory = path + "/modules/generic/pkgs/by-name/li/litellm/commands";
+          package = finalAttrs.finalPackage;
+        };
+      };
+    }
+  )
