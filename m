From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/sable: init
Date: Sat, 26 Dec 2026 17:56:58 +0000
Message-ID: <607711.patch.83cba2147a67@nixpkgs.nixlore.dev>
In-Reply-To: <607711@nixpkgs.nixlore.dev>
References: <607711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607711/commits/83cba2147a67579536f098091d23a612f6d9f811
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2705.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/web-apps/sable.nix     | 260 ++++++++++++++++++
 3 files changed, 263 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/sable.nix

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 42ffe6d026bf..96a431b2bf33 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -20,6 +20,8 @@
 
 - [LiberaForms](https://liberaforms.org), a libre software tool for creating online forms. Available as [services.liberaforms](#opt-services.liberaforms.enable).
 
+- [Sable](https://sable.moe/), a Matrix web client with a Rust core and a Svelte interface, with the client running server-side ("Server Mode"). Available as [services.sable](#opt-services.sable.enable).
+
 - [Musivault](https://github.com/Jeanball/Musivault), a web application to catalog and explore your vinyl and CD collection. Available as [services.musivault](#opt-services.musivault.enable).
 
 - [RPCS3](https://rpcs3.net), a PlayStation 3 emulator and debugger. Available as [programs.rpcs3](#opt-programs.rpcs3.enable). It also raises the hard `memlock` limit so RPCS3 can lock the 2 GiB it requests on startup.
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 54b7958a3f45..39da1f056d57 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1884,6 +1884,7 @@
   ./services/web-apps/rundeck.nix
   ./services/web-apps/rustical.nix
   ./services/web-apps/rutorrent.nix
+  ./services/web-apps/sable.nix
   ./services/web-apps/screego.nix
   ./services/web-apps/selfoss.nix
   ./services/web-apps/sftpgo.nix
diff --git a/nixos/modules/services/web-apps/sable.nix b/nixos/modules/services/web-apps/sable.nix
new file mode 100644
index 000000000000..e4c2b55e35f6
--- /dev/null
+++ b/nixos/modules/services/web-apps/sable.nix
@@ -0,0 +1,260 @@
+{
+  pkgs,
+  lib,
+  config,
+  ...
+}:
+
+let
+  inherit (lib)
+    # keep-sorted start
+    filterAttrs
+    getExe
+    literalExpression
+    mkDefault
+    mkEnableOption
+    mkIf
+    mkOption
+    mkPackageOption
+    optional
+    types
+    # keep-sorted end
+    ;
+
+  inherit (types)
+    # keep-sorted start
+    attrs
+    bool
+    ints
+    listOf
+    nullOr
+    path
+    str
+    submodule
+    # keep-sorted end
+    ;
+
+  cfg = config.services.sable;
+
+  configFormat = pkgs.formats.toml { };
+in
+{
+  options.services.sable = {
+    enable = mkEnableOption "Sable, an almost stable Matrix client";
+    package = mkPackageOption pkgs "sable-next-server" { };
+    frontendPackage = mkOption {
+      type = types.package;
+      example = literalExpression "pkgs.sable-next-unwrapped";
+      default = pkgs.sable-next.override (prev: {
+        cinny-unwrapped = prev.cinny-unwrapped.overrideAttrs (
+          final: old: {
+            env = old.env // {
+              VITE_SABLE_SERVER_URL = "/_sable/ws";
+              VITE_SABLE_SERVER_VERSION = final.version;
+            };
+          }
+        );
+      });
+      defaultText = "pkgs.sable-next-unwrapped with VITE_SABLE_SERVER_URL set";
+      description = ''
+        The package being used for serving the Sable frontend from the Sable server.
+      '';
+    };
+    configFile = mkOption {
+      description = "File that contains the server config, overrides services.sable.settings!";
+      type = path;
+      default = configFormat.generate "sable.toml" (filterAttrs (_: value: value != null) cfg.settings);
+      defaultText = "<<generated TOML from services.sable.settings>>";
+    };
+    enableWrapper = mkOption {
+      description = "Whether to add a wrapped sable-server to the path that refers to the server's config file";
+      type = bool;
+      default = true;
+      example = false;
+    };
+    environmentFile = mkOption {
+      description = ''
+        File that contains values for the Sable config. This file may be used for secrets.
+
+        ::: {.note}
+        See the [Sable documentation](https://docs.sable.moe/installation/server-mode/#configuration) on environment variables.
+        :::
+      '';
+      type = nullOr path;
+      default = null;
+      example = "/run/secrets/sable.env";
+    };
+    settings = mkOption {
+      description = "Sable server config";
+      type = submodule {
+        freeformType = attrs;
+        options = {
+          listen_addr = mkOption {
+            description = "Address and port to listen on";
+            type = str;
+            default = "127.0.0.1:18008";
+          };
+          public_url = mkOption {
+            description = "Origin the browser opens, without a path. HTTP is only allowed for loopback";
+            type = str;
+            default = "http://127.0.0.1:18008";
+            example = "https://sable.example.com";
+          };
+          client_ip_source = mkOption {
+            description = ''
+              Determines where rate limiting reads the client address from.
+
+              ::: {.note}
+              See the [axum-client-ip crate's documentation](https://docs.rs/axum-client-ip/latest/axum_client_ip/enum.ClientIpSource.html).
+              :::
+            '';
+            type = str;
+            default = "ConnectInfo";
+            example = "CfConnectingIp";
+          };
+          data_dir = mkOption {
+            description = ''
+              Where Sable stores persistent data
+
+              ::: {.warning}
+              When using anything other than the default, make sure to grant the service write access to this directory yourself.
+              :::
+            '';
+            type = path;
+            default = "/var/lib/sable/data";
+            example = "/path/to/sable/data";
+          };
+          allowed_private_cidrs = mkOption {
+            description = "Private addresses or ranges every user may reach";
+            type = listOf str;
+            default = [ ];
+            example = [ "example.com" ];
+          };
+          max_active_users = mkOption {
+            description = "Most users loaded at once, including the first account";
+            type = ints.positive;
+            default = 128;
+            example = 1;
+          };
+          username = mkOption {
+            description = "Username of the first account";
+            type = str;
+            default = "sable";
+            example = "johndoe";
+          };
+          password_hash = mkOption {
+            description = ''
+              Argon2id hash for the first account, generate using `sable-server hash-password`
+
+              ::: {.warning}
+              Consider putting this in {option}`services.sable.environmentFile` instead.
+              :::
+            '';
+            type = nullOr str;
+            default = null;
+          };
+          oidc_issuer = mkOption {
+            description = "OpenID Connect issuer URL";
+            type = nullOr str;
+            default = null;
+          };
+          oidc_client_id = mkOption {
+            description = "OpenID Connect client ID";
+            type = nullOr str;
+            default = null;
+          };
+          oidc_client_secret = mkOption {
+            description = ''
+              OpenID Connect client secret
+
+              ::: {.important}
+              You should never set this option in a production setup, as this copies the OIDC client secret into the world-readable Nix store.
+              Use an entry in {option}`services.sable.environmentFile` instead.
+              :::
+            '';
+            type = nullOr str;
+            default = null;
+          };
+          oidc_auto_provision = mkOption {
+            description = "Whether to create an account on a person's first OIDC login";
+            type = bool;
+            default = false;
+            example = true;
+          };
+          frontend_dir = mkOption {
+            description = "Path to the server-mode frontend dist. Overriding this means that {option}`services.sable.frontendPackage` has no effect.";
+            type = path;
+            example = "/srv/sable";
+          };
+        };
+      };
+      default = { };
+    };
+  };
+  config = mkIf cfg.enable {
+    warnings = optional (cfg.settings.oidc_client_secret != null) ''
+      services.sable.settings.oidc_client_secret is set.
+
+      This copies the OIDC client secret into the world-readable Nix store.
+      You should never do this in a production setup! It is recommended to use `services.sable.environmentFile` instead.
+    '';
+
+    services.sable.settings = {
+      frontend_dir = mkDefault cfg.frontendPackage;
+    };
+
+    systemd.services.sable = {
+      description = "Sable, an almost stable Matrix client";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+      preStart = ''
+        mkdir -p "$STATE_DIRECTORY/data"
+      '';
+      serviceConfig = {
+        Type = "simple";
+        ExecStart = ''
+          ${getExe cfg.package} --config ${cfg.configFile}
+        '';
+        DynamicUser = true;
+        EnvironmentFile = cfg.environmentFile;
+        StateDirectory = "sable";
+        WorkingDirectory = "%S/sable";
+        Restart = "on-failure";
+        AmbientCapabilities = "";
+        CapabilityBoundingSet = "";
+        LockPersonality = true;
+        MountAPIVFS = true;
+        NoNewPrivileges = true;
+        PrivateDevices = true;
+        PrivateMounts = true;
+        PrivateTmp = true;
+        ProtectClock = true;
+        ProtectControlGroups = "strict";
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectProc = "invisible";
+        ProtectSystem = "strict";
+        RemoveIPC = true;
+        RestrictAddressFamilies = "AF_INET AF_INET6 AF_UNIX";
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        SystemCallArchitectures = "native";
+        UMask = 27;
+      };
+    };
+
+    environment.systemPackages = mkIf cfg.enableWrapper [
+      (pkgs.writeShellApplication {
+        name = "sable";
+        runtimeInputs = [ cfg.package ];
+        text = ''
+          sable-server --config ${cfg.configFile} "$@"
+        '';
+      })
+    ];
+  };
+}
