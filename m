From: "kleinbem" <martin.kleinberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/buzz-relay: init module
Date: Fri, 16 Oct 2026 15:28:36 +0000
Message-ID: <574877.patch.aedf86dfd8fc@nixpkgs.nixlore.dev>
In-Reply-To: <574877@nixpkgs.nixlore.dev>
References: <574877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574877/commits/aedf86dfd8fc2c01921b7cf99b89757b42755860
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
Assisted-by: Claude Code (claude-fable-5-1)
---
 nixos/doc/manual/redirects.json               |  15 +
 .../manual/release-notes/rl-2705.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 .../modules/services/networking/buzz-relay.md |  77 +++
 .../services/networking/buzz-relay.nix        | 453 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/buzz-relay.nix                    | 148 ++++++
 7 files changed, 697 insertions(+)
 create mode 100644 nixos/modules/services/networking/buzz-relay.md
 create mode 100644 nixos/modules/services/networking/buzz-relay.nix
 create mode 100644 nixos/tests/buzz-relay.nix

diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index 573983b3ab30..5adfd4f6007f 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -20,6 +20,21 @@
   "module-edgepad": [
     "index.html#module-edgepad"
   ],
+  "module-services-buzz-relay": [
+    "index.html#module-services-buzz-relay"
+  ],
+  "module-services-buzz-relay-admin": [
+    "index.html#module-services-buzz-relay-admin"
+  ],
+  "module-services-buzz-relay-basic-usage": [
+    "index.html#module-services-buzz-relay-basic-usage"
+  ],
+  "module-services-buzz-relay-pairing": [
+    "index.html#module-services-buzz-relay-pairing"
+  ],
+  "module-services-buzz-relay-updates": [
+    "index.html#module-services-buzz-relay-updates"
+  ],
   "module-services-jellystat": [
     "index.html#module-services-jellystat"
   ],
diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 14bb6a22e7be..d163b4d12c7b 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -20,6 +20,8 @@
 
 - [Cleanuparr](https://github.com/Cleanuparr/Cleanuparr), a download queue cleaner for the *arr ecosystem. Available as [services.cleanuparr](#opt-services.cleanuparr.enable).
 
+- [Buzz Relay](https://github.com/block/buzz), the Nostr relay and server for Buzz, a team chat, git and AI-agent workspace. Available as [services.buzz-relay](#opt-services.buzz-relay.enable).
+
 - [LiberaForms](https://liberaforms.org), a libre software tool for creating online forms. Available as [services.liberaforms](#opt-services.liberaforms.enable).
 
 - [Musivault](https://github.com/Jeanball/Musivault), a web application to catalog and explore your vinyl and CD collection. Available as [services.musivault](#opt-services.musivault.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 984b82b90359..047a104feb23 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1218,6 +1218,7 @@
   ./services/networking/bitlbee.nix
   ./services/networking/blockbook-frontend.nix
   ./services/networking/blocky.nix
+  ./services/networking/buzz-relay.nix
   ./services/networking/byedpi.nix
   ./services/networking/cato-client.nix
   ./services/networking/centrifugo.nix
diff --git a/nixos/modules/services/networking/buzz-relay.md b/nixos/modules/services/networking/buzz-relay.md
new file mode 100644
index 000000000000..48a1461923ab
--- /dev/null
+++ b/nixos/modules/services/networking/buzz-relay.md
@@ -0,0 +1,77 @@
+# Buzz {#module-services-buzz-relay}
+
+[Buzz](https://github.com/block/buzz) is a workspace for team chat, git hosting and AI agents, built on Nostr.
+A community runs on one relay; people join with the Buzz app (`buzz-desktop`, or the mobile app).
+
+## Basic usage {#module-services-buzz-relay-basic-usage}
+
+```nix
+{
+  services.buzz-relay = {
+    enable = true;
+    relayUrl = "wss://buzz.example.com";
+    settings.RELAY_OWNER_PUBKEY = "<64 hex characters>";
+    environmentFiles = [ "/run/secrets/buzz-relay.env" ];
+    members = {
+      "npub1…" = "admin";
+    };
+  };
+}
+```
+
+`RELAY_OWNER_PUBKEY` is your public key, as hex (`nak decode npub1…`).
+The environment file holds `BUZZ_RELAY_PRIVATE_KEY` and `BUZZ_GIT_HOOK_HMAC_SECRET`; create the key with `buzz-admin generate-key`.
+
+This creates a local PostgreSQL database and a Redis instance.
+Like upstream's production setup, the relay is closed: only the owner and members can use it, and its REST API requires tokens.
+The relay listens on `127.0.0.1:3000`.
+Put a reverse proxy with TLS in front of it for `relayUrl`, which also serves media under `/media`.
+The relay serves the invite page (`/invite/<code>`) that invite links open.
+
+The relay also listens on ports 8080 (health) and 9102 (metrics), on the same address.
+If they are taken, change them with `BUZZ_HEALTH_PORT` and `BUZZ_METRICS_PORT` in [](#opt-services.buzz-relay.settings).
+Other settings, such as S3 storage (`BUZZ_S3_ENDPOINT`) or search (`TYPESENSE_URL`), go there too.
+
+Members are added after every start.
+`buzz-relay-admin` runs the relay's `buzz-admin` with the relay's user and environment, for example `buzz-relay-admin list-members` or `buzz-relay-admin remove-member --pubkey …`.
+
+## Pair the mobile app {#module-services-buzz-relay-pairing}
+
+The mobile app pairs with a desktop through a separate pairing relay, which the relay advertises to clients:
+
+```nix
+{
+  services.buzz-relay = {
+    pairRelay.enable = true;
+    settings.BUZZ_PAIRING_RELAY_URL = "wss://pair.buzz.example.com";
+  };
+}
+```
+
+Route that URL through the reverse proxy to [](#opt-services.buzz-relay.pairRelay.port).
+
+## Enable the moderation dashboard {#module-services-buzz-relay-admin}
+
+Set `BUZZ_ADMIN_HOST` in [](#opt-services.buzz-relay.settings) to a host name that reaches the relay, for example `admin.buzz.example.com`.
+Requests for that host get the dashboard; admins sign in with their Nostr key.
+
+## Update the relay {#module-services-buzz-relay-updates}
+
+Update the relay before the apps that use it.
+New Buzz apps can rely on relay changes; an older relay can, for example, reject large uploads from them.
+
+The relay migrates its database when it starts.
+After an update that changed the schema, rolling NixOS back stops the relay: the older version refuses the newer schema, which keeps the data intact.
+It runs again after rolling forward, or after restoring a backup taken before the update.
+Back up the database regularly, for example:
+
+```nix
+{
+  services.postgresqlBackup = {
+    enable = true;
+    databases = [ "buzz-relay" ];
+  };
+}
+```
+
+To migrate at a time of your choice instead, set `BUZZ_AUTO_MIGRATE` to `false` in [](#opt-services.buzz-relay.settings) and run `buzz-relay-admin migrate` after a backup.
diff --git a/nixos/modules/services/networking/buzz-relay.nix b/nixos/modules/services/networking/buzz-relay.nix
new file mode 100644
index 000000000000..5db30ef0f7dc
--- /dev/null
+++ b/nixos/modules/services/networking/buzz-relay.nix
@@ -0,0 +1,453 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.buzz-relay;
+  redisServer = config.services.redis.servers.buzz-relay;
+  user = "buzz-relay";
+
+  settingsType = lib.types.attrsOf (
+    lib.types.nullOr (
+      lib.types.oneOf [
+        lib.types.bool
+        lib.types.int
+        lib.types.str
+      ]
+    )
+  );
+
+  toEnvValue = value: if lib.isBool value then lib.boolToString value else toString value;
+
+  # `addr:port` as Rust's SocketAddr parser reads it: IPv6 addresses in brackets.
+  socketAddr = addr: port: "${if lib.hasInfix ":" addr then "[${addr}]" else addr}:${toString port}";
+
+  # The public HTTP(S) origin of relayUrl, for media links and CORS.
+  publicOrigin = lib.removeSuffix "/" (
+    lib.replaceStrings [ "wss://" "ws://" ] [ "https://" "http://" ] cfg.relayUrl
+  );
+
+  # The relay and `buzz-admin` read the same environment; null unsets a variable.
+  environment = lib.mapAttrs (_: toEnvValue) (
+    lib.filterAttrs (_: v: v != null) (
+      {
+        # The probe needs an S3 backend and fails startup without one.
+        BUZZ_GIT_CONFORMANCE_PROBE = cfg.settings.BUZZ_S3_ENDPOINT != null;
+      }
+      // cfg.settings
+    )
+  );
+
+  hardening = {
+    CapabilityBoundingSet = "";
+    LockPersonality = true;
+    MemoryDenyWriteExecute = true;
+    NoNewPrivileges = true;
+    PrivateDevices = true;
+    PrivateTmp = true;
+    PrivateUsers = true;
+    ProcSubset = "pid";
+    ProtectClock = true;
+    ProtectControlGroups = true;
+    ProtectHome = true;
+    ProtectHostname = true;
+    ProtectKernelLogs = true;
+    ProtectKernelModules = true;
+    ProtectKernelTunables = true;
+    ProtectProc = "invisible";
+    ProtectSystem = "strict";
+    RemoveIPC = true;
+    RestrictAddressFamilies = [
+      "AF_INET"
+      "AF_INET6"
+      "AF_UNIX"
+    ];
+    RestrictNamespaces = true;
+    RestrictRealtime = true;
+    RestrictSUIDSGID = true;
+    SystemCallArchitectures = "native";
+    SystemCallFilter = [
+      "@system-service"
+      "~@privileged"
+      "~@resources"
+    ];
+    UMask = "0077";
+  };
+
+  # The relay's readiness endpoint, reached on loopback when it listens on all
+  # interfaces.
+  readinessUrl =
+    let
+      host =
+        {
+          "0.0.0.0" = "127.0.0.1";
+          "::" = "::1";
+        }
+        .${cfg.listenAddress} or cfg.listenAddress;
+    in
+    "http://${socketAddr host cfg.port}/_readiness";
+
+  # Runs buzz-admin as the relay's user, with its environment and secrets.
+  adminWrapper = pkgs.writeShellScriptBin "buzz-relay-admin" ''
+    if [ -t 0 ]; then io=--pty; else io=--pipe; fi
+    exec ${lib.getExe' config.systemd.package "systemd-run"} "$io" ${
+      lib.escapeShellArgs (
+        [
+          "--unit=buzz-relay-admin"
+          "--quiet"
+          "--wait"
+          "--collect"
+          "--service-type=exec"
+          "--property=User=${user}"
+          "--property=Group=${user}"
+        ]
+        ++ map (file: "--property=EnvironmentFile=${file}") cfg.environmentFiles
+        ++ lib.mapAttrsToList (name: value: "--setenv=${name}=${value}") environment
+        ++ [ (lib.getExe' cfg.package "buzz-admin") ]
+      )
+    } "$@"
+  '';
+in
+{
+  options.services.buzz-relay = {
+    enable = lib.mkEnableOption "Buzz Nostr relay and workspace server daemon";
+
+    package = lib.mkPackageOption pkgs "buzz-relay" { };
+
+    listenAddress = lib.mkOption {
+      type = lib.types.str;
+      default = "127.0.0.1";
+      example = "0.0.0.0";
+      description = ''
+        IP address the relay, its health and metrics listeners and the pairing
+        relay listen on. The default suits a reverse proxy on the same machine
+        that terminates TLS for [](#opt-services.buzz-relay.relayUrl).
+      '';
+    };
+
+    port = lib.mkOption {
+      type = lib.types.port;
+      default = 3000;
+      description = "Port to listen on for WebSocket and HTTP API connections.";
+    };
+
+    relayUrl = lib.mkOption {
+      type = lib.types.str;
+      example = "wss://buzz.example.com";
+      description = ''
+        Public WebSocket URL of the relay. The module derives the media links
+        (`https://buzz.example.com/media`) and the allowed CORS origin from it.
+      '';
+    };
+
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = ''
+        Whether to open the relay port (and the pairing relay's) in the
+        firewall. Only useful with a [](#opt-services.buzz-relay.listenAddress)
+        other than localhost.
+      '';
+    };
+
+    environmentFiles = lib.mkOption {
+      type = lib.types.listOf lib.types.externalPath;
+      default = [ ];
+      example = [ "/run/secrets/buzz.env" ];
+      description = ''
+        Environment files with secrets, for example `BUZZ_RELAY_PRIVATE_KEY`
+        (32-byte hex Nostr private key), `BUZZ_GIT_HOOK_HMAC_SECRET` (at least
+        32 characters; without it the relay generates a new one at every
+        start), `BUZZ_S3_ACCESS_KEY`, `BUZZ_S3_SECRET_KEY` and
+        `TYPESENSE_API_KEY`.
+      '';
+    };
+
+    database = {
+      createLocally = lib.mkOption {
+        type = lib.types.bool;
+        default = true;
+        description = "Whether to set up a local PostgreSQL database `buzz-relay`, reached over its Unix socket.";
+      };
+
+      url = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
+        default = null;
+        example = "postgresql://buzz:password@127.0.0.1:5432/buzz";
+        description = "PostgreSQL connection URL. Used only when `createLocally` is false.";
+      };
+    };
+
+    redis = {
+      createLocally = lib.mkOption {
+        type = lib.types.bool;
+        default = true;
+        description = "Whether to set up a local Redis instance, reached over its Unix socket.";
+      };
+
+      url = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
+        default = null;
+        example = "redis://127.0.0.1:6379";
+        description = "Redis connection URL. Used only when `createLocally` is false.";
+      };
+    };
+
+    pairRelay = {
+      enable = lib.mkEnableOption "the pairing relay, which the mobile app uses to pair with a desktop (its public URL goes in `settings.BUZZ_PAIRING_RELAY_URL`)";
+
+      port = lib.mkOption {
+        type = lib.types.port;
+        default = 3001;
+        description = "Port the pairing relay listens on.";
+      };
+    };
+
+    members = lib.mkOption {
+      type = lib.types.attrsOf (
+        lib.types.enum [
+          "member"
+          "admin"
+        ]
+      );
+      default = { };
+      example = {
+        "npub1examplexxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx" = "admin";
+      };
+      description = ''
+        Relay members, as public keys (hex or npub) mapped to their role. They
+        are added with `buzz-admin add-member` after every start. Removing a key
+        here does not remove the member, and an existing member keeps its role;
+        use `buzz-relay-admin remove-member` for both.
+      '';
+    };
+
+    settings = lib.mkOption {
+      type = lib.types.submodule {
+        freeformType = settingsType;
+        options = {
+          RELAY_OWNER_PUBKEY = lib.mkOption {
+            type = lib.types.nullOr (lib.types.strMatching "[0-9a-f]{64}");
+            default = null;
+            example = "79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f81798";
+            description = ''
+              Public key of the community's owner, as 64 lowercase hex
+              characters (an `npub` can be converted with `nak decode`).
+              Required while `BUZZ_REQUIRE_RELAY_MEMBERSHIP` is enabled.
+            '';
+          };
+
+          BUZZ_REQUIRE_RELAY_MEMBERSHIP = lib.mkOption {
+            type = lib.types.bool;
+            default = true;
+            description = ''
+              Whether only members can use the relay, as in upstream's
+              production setup. The owner is always a member; add others with
+              [](#opt-services.buzz-relay.members).
+            '';
+          };
+
+          BUZZ_PAIRING_RELAY_URL = lib.mkOption {
+            type = lib.types.nullOr lib.types.str;
+            default = null;
+            example = "wss://pair.buzz.example.com";
+            description = ''
+              Public URL of the pairing relay, which the relay advertises to
+              clients. Required by [](#opt-services.buzz-relay.pairRelay.enable).
+            '';
+          };
+
+          BUZZ_S3_ENDPOINT = lib.mkOption {
+            type = lib.types.nullOr lib.types.str;
+            default = null;
+            example = "http://127.0.0.1:3900";
+            description = ''
+              S3 endpoint for media and git storage. The module enables
+              `BUZZ_GIT_CONFORMANCE_PROBE` only when this is set, since the probe
+              fails startup without an S3 backend.
+            '';
+          };
+        };
+      };
+      default = { };
+      example = {
+        BUZZ_ADMIN_HOST = "admin.buzz.example.com";
+        BUZZ_S3_ENDPOINT = "http://127.0.0.1:3900";
+        TYPESENSE_URL = "http://127.0.0.1:8108";
+      };
+      description = ''
+        Environment variables that configure buzz-relay; see
+        <https://github.com/block/buzz/blob/main/crates/buzz-relay/src/config.rs>.
+        The module sets the listen address, URLs, database, Redis and upstream's
+        production defaults (`BUZZ_REQUIRE_AUTH_TOKEN`, `BUZZ_ALLOW_NIP_OA_AUTH`);
+        override any of them here, or set one to `null` to unset it. Put secrets
+        in [](#opt-services.buzz-relay.environmentFiles) instead.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion =
+          cfg.settings.BUZZ_REQUIRE_RELAY_MEMBERSHIP
+          -> cfg.settings.RELAY_OWNER_PUBKEY != null && cfg.environmentFiles != [ ];
+        message = "services.buzz-relay: BUZZ_REQUIRE_RELAY_MEMBERSHIP needs settings.RELAY_OWNER_PUBKEY and a stable BUZZ_RELAY_PRIVATE_KEY in environmentFiles.";
+      }
+      {
+        assertion = cfg.database.createLocally || cfg.database.url != null;
+        message = "services.buzz-relay.database.url must be set when services.buzz-relay.database.createLocally is disabled.";
+      }
+      {
+        assertion = cfg.redis.createLocally || cfg.redis.url != null;
+        message = "services.buzz-relay.redis.url must be set when services.buzz-relay.redis.createLocally is disabled.";
+      }
+      {
+        assertion = cfg.pairRelay.enable -> cfg.settings.BUZZ_PAIRING_RELAY_URL != null;
+        message = "services.buzz-relay.pairRelay needs the pairing relay's public URL in services.buzz-relay.settings.BUZZ_PAIRING_RELAY_URL.";
+      }
+    ];
+
+    services.buzz-relay.settings = lib.mapAttrs (_: lib.mkDefault) {
+      BUZZ_BIND_ADDR = socketAddr cfg.listenAddress cfg.port;
+      # Upstream binds these to 0.0.0.0 unless set (the package carries
+      # https://github.com/block/buzz/pull/8004 until it is released).
+      BUZZ_HEALTH_BIND_ADDR = cfg.listenAddress;
+      BUZZ_METRICS_BIND_ADDR = cfg.listenAddress;
+      RELAY_URL = cfg.relayUrl;
+      BUZZ_MEDIA_BASE_URL = "${publicOrigin}/media";
+      BUZZ_CORS_ORIGINS = publicOrigin;
+      # Upstream's production defaults (deploy/compose/.env.example).
+      BUZZ_REQUIRE_AUTH_TOKEN = true;
+      BUZZ_ALLOW_NIP_OA_AUTH = true;
+      BUZZ_GIT_REPO_PATH = "/var/lib/buzz-relay/repos";
+      # Upstream leaves migrations off; the relay can't start on an empty database.
+      BUZZ_AUTO_MIGRATE = true;
+      REDIS_URL =
+        if cfg.redis.createLocally then "redis+unix://${redisServer.unixSocket}" else cfg.redis.url;
+      DATABASE_URL =
+        if cfg.database.createLocally then
+          "postgresql://${user}@localhost/${user}?host=/run/postgresql"
+        else
+          cfg.database.url;
+      # Read once https://github.com/block/buzz/pull/8071 is released; until then
+      # the package patches the hook's interpreter instead.
+      BUZZ_BASH_PATH = lib.getExe pkgs.bashNonInteractive;
+    };
+
+    environment.systemPackages = [ adminWrapper ];
+
+    networking.firewall.allowedTCPPorts = lib.optionals cfg.openFirewall (
+      [ cfg.port ] ++ lib.optional cfg.pairRelay.enable cfg.pairRelay.port
+    );
+
+    users.users.${user} = {
+      isSystemUser = true;
+      group = user;
+      description = "Buzz Relay service user";
+      home = "/var/lib/buzz-relay";
+      extraGroups = lib.optional cfg.redis.createLocally redisServer.group;
+    };
+
+    users.groups.${user} = { };
+
+    services.postgresql = lib.mkIf cfg.database.createLocally {
+      enable = true;
+      ensureDatabases = [ user ];
+      ensureUsers = [
+        {
+          name = user;
+          ensureDBOwnership = true;
+        }
+      ];
+    };
+
+    services.redis.servers = lib.mkIf cfg.redis.createLocally {
+      "buzz-relay" = {
+        enable = true;
+        # Unix socket only; avoids clashing with other Redis instances on TCP 6379.
+        port = 0;
+      };
+    };
+
+    systemd.services.buzz-relay = {
+      description = "Buzz Nostr relay server";
+      wantedBy = [ "multi-user.target" ];
+      wants = [ "network-online.target" ];
+      requires =
+        lib.optional cfg.database.createLocally "postgresql.target"
+        ++ lib.optional cfg.redis.createLocally "redis-buzz-relay.service";
+      after = [
+        "network-online.target"
+      ]
+      ++ lib.optional cfg.database.createLocally "postgresql.target"
+      ++ lib.optional cfg.redis.createLocally "redis-buzz-relay.service";
+
+      inherit environment;
+
+      serviceConfig = {
+        ExecStart = lib.getExe' cfg.package "buzz-relay";
+        User = user;
+        Group = user;
+        StateDirectory = "buzz-relay";
+        StateDirectoryMode = "0750";
+        Restart = "always";
+        RestartSec = 5;
+        EnvironmentFile = cfg.environmentFiles;
+      }
+      // hardening;
+    };
+
+    systemd.services.buzz-pair-relay = lib.mkIf cfg.pairRelay.enable {
+      description = "Buzz pairing relay";
+      wantedBy = [ "multi-user.target" ];
+      wants = [ "network-online.target" ];
+      after = [ "network-online.target" ];
+      environment.BUZZ_PAIR_RELAY_BIND_ADDR = socketAddr cfg.listenAddress cfg.pairRelay.port;
+      serviceConfig = {
+        ExecStart = lib.getExe' cfg.package "buzz-pair-relay";
+        DynamicUser = true;
+        Restart = "always";
+        RestartSec = 5;
+      }
+      // hardening;
+    };
+
+    systemd.services.buzz-relay-members = lib.mkIf (cfg.members != { }) {
+      description = "Add the configured Buzz relay members";
+      wantedBy = [ "multi-user.target" ];
+      requires = [ "buzz-relay.service" ];
+      after = [ "buzz-relay.service" ];
+      inherit environment;
+      # The relay migrates the database before it opens its port, and doesn't
+      # tell systemd when it is ready: wait until it answers.
+      preStart = ''
+        until ${lib.getExe pkgs.curl} --fail --silent --max-time 2 --output /dev/null ${lib.escapeShellArg readinessUrl}; do
+          sleep 1
+        done
+      '';
+      script = lib.concatStrings (
+        lib.mapAttrsToList (pubkey: role: ''
+          ${lib.getExe' cfg.package "buzz-admin"} add-member --pubkey ${lib.escapeShellArg pubkey} --role ${role}
+        '') cfg.members
+      );
+      serviceConfig = {
+        Type = "oneshot";
+        RemainAfterExit = true;
+        TimeoutStartSec = "5min";
+        User = user;
+        Group = user;
+        EnvironmentFile = cfg.environmentFiles;
+      }
+      // hardening;
+    };
+  };
+
+  meta = {
+    doc = ./buzz-relay.md;
+    maintainers = with lib.maintainers; [ kleinbem ];
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index b884ac60b3b6..98af2c405be5 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -392,6 +392,7 @@ in
   buildstream = runTest ./buildstream.nix;
   buildstream-plugins-community = runTest ./buildstream-plugins-community.nix;
   bulwark = runTest ./bulwark.nix;
+  buzz-relay = runTest ./buzz-relay.nix;
   c2fmzq = runTest ./c2fmzq.nix;
   caddy = runTest ./caddy.nix;
   cadvisor = runTestOn [ "x86_64-linux" ] ./cadvisor.nix;
diff --git a/nixos/tests/buzz-relay.nix b/nixos/tests/buzz-relay.nix
new file mode 100644
index 000000000000..aa7904748bf8
--- /dev/null
+++ b/nixos/tests/buzz-relay.nix
@@ -0,0 +1,148 @@
+{ pkgs, ... }:
+
+let
+  # Test-only keys: secret key 1 for the relay, 2 for a member, 3 for the
+  # owner.
+  memberPubkey = "c6047f9441ed7d6d3045406e95c07cd85c778e4b8cef3ca7abac09b95c709ee5";
+  ownerPubkey = "f9308a019258c31049344f85f89d5229b531c845836f99b08601f113bce036f9";
+
+  # A test-only key; `environment.etc` puts it in the store, which is fine here.
+  relayEnv.environment.etc."buzz-relay.env".text = ''
+    BUZZ_RELAY_PRIVATE_KEY=0000000000000000000000000000000000000000000000000000000000000001
+  '';
+in
+{
+  name = "buzz-relay";
+  meta.maintainers = with pkgs.lib.maintainers; [ kleinbem ];
+
+  nodes.machine = {
+    imports = [ relayEnv ];
+
+    services.buzz-relay = {
+      enable = true;
+      relayUrl = "ws://127.0.0.1:3000";
+      environmentFiles = [ "/etc/buzz-relay.env" ];
+      pairRelay.enable = true;
+      members.${memberPubkey} = "member";
+      settings = {
+        RELAY_OWNER_PUBKEY = ownerPubkey;
+        # Serves the admin dashboard to requests for this host.
+        BUZZ_ADMIN_HOST = "admin.test";
+        BUZZ_PAIRING_RELAY_URL = "ws://127.0.0.1:3001";
+      };
+    };
+    environment.systemPackages = [
+      pkgs.buzz-cli
+      pkgs.buzz-relay
+      pkgs.curl
+      pkgs.jq
+      pkgs.redis
+    ];
+  };
+
+  # The same relay on an IPv6 wildcard address: the module brackets it for
+  # the relay and the pairing relay (Rust's SocketAddr parser requires that).
+  nodes.ipv6 = {
+    imports = [ relayEnv ];
+    services.buzz-relay = {
+      enable = true;
+      listenAddress = "::";
+      relayUrl = "ws://[::1]:3000";
+      environmentFiles = [ "/etc/buzz-relay.env" ];
+      pairRelay.enable = true;
+      settings = {
+        RELAY_OWNER_PUBKEY = ownerPubkey;
+        BUZZ_PAIRING_RELAY_URL = "ws://[::1]:3001";
+      };
+    };
+    environment.systemPackages = [ pkgs.curl ];
+  };
+
+  testScript = ''
+    import json
+
+    machine.wait_for_unit("postgresql.service")
+    machine.wait_for_unit("redis-buzz-relay.service")
+    machine.wait_for_unit("buzz-relay.service")
+    machine.wait_for_open_port(3000)
+
+    # 1. Verify NIP-11 information document
+    res = machine.succeed("curl -fsS -H 'Accept: application/nostr+json' http://127.0.0.1:3000/")
+    data = json.loads(res)
+    assert "supported_nips" in data, "NIP-11 document must contain supported_nips"
+
+    # 2. Verify the relay is connected to the local Redis over its Unix socket
+    machine.wait_until_succeeds(
+      "redis-cli -s /run/redis-buzz-relay/redis.sock CLIENT LIST | grep -v 'cmd=client|list' | grep -q 'addr=/run/redis-buzz-relay/redis.sock'"
+    )
+
+    # 3. Verify the bundled web UI: the invite landing page, and the admin
+    #    dashboard on the admin host only
+    page = machine.succeed("curl -fsS http://127.0.0.1:3000/invite/test")
+    assert "<title>Buzz</title>" in page, "the invite page must come from the web bundle"
+    # `/` answers browsers (Accept: text/html) with the dashboard.
+    page = machine.succeed("curl -fsS -H 'Host: admin.test' -H 'Accept: text/html' http://127.0.0.1:3000/")
+    assert "<title>Buzz admin</title>" in page, "the admin host must serve the admin dashboard"
+    machine.fail("curl -fsS http://127.0.0.1:3000/reports")
+
+    # 4. Verify admin key generation CLI
+    out = machine.succeed("buzz-admin generate-key")
+    assert "Public key:" in out and "Secret key:" in out, "buzz-admin generate-key must output a keypair"
+
+    # 5. Verify the pairing relay runs and the relay advertises it
+    machine.wait_for_unit("buzz-pair-relay.service")
+    machine.wait_for_open_port(3001)
+    assert data["pairing_relay_url"] == "ws://127.0.0.1:3001", "NIP-11 must advertise the pairing relay"
+
+    # 6. Verify the closed-relay settings and the media URL derived from relayUrl
+    env = machine.succeed("systemctl show buzz-relay -p Environment")
+    for expected in [
+      "BUZZ_REQUIRE_RELAY_MEMBERSHIP=true",
+      "RELAY_OWNER_PUBKEY=${ownerPubkey}",
+      "BUZZ_MEDIA_BASE_URL=http://127.0.0.1:3000/media",
+    ]:
+      assert expected in env, f"{expected} missing from the relay's environment"
+
+    # 7. No listener of the relay or the pairing relay is on a wildcard address
+    machine.wait_for_open_port(8080)
+    # Local addresses only (the fourth column).
+    listeners = machine.succeed("ss -Hltnp | grep buzz | awk '{print $4}'").split()
+    assert "127.0.0.1:8080" in listeners, f"the health listener must be up: {listeners}"
+    assert "127.0.0.1:9102" in listeners, f"the metrics listener must be up: {listeners}"
+    wildcards = [l for l in listeners if not l.startswith("127.0.0.1:")]
+    assert not wildcards, f"relay listeners not on 127.0.0.1: {wildcards}"
+
+    # 8. Verify the configured member was added
+    machine.wait_for_unit("buzz-relay-members.service")
+    # It waited for the relay instead of failing on a database without tables.
+    machine.succeed("systemctl show buzz-relay-members -p NRestarts | grep -qx NRestarts=0")
+    machine.fail("journalctl -u buzz-relay-members | grep -q 'does not exist'")
+    machine.succeed("journalctl -u buzz-relay-members | grep -E '(added|already a member:) ${memberPubkey}'")
+    # buzz-relay-admin runs buzz-admin with the relay's user and environment.
+    machine.succeed("buzz-relay-admin list-members | grep ${memberPubkey}")
+
+    # 9. buzz-cli against the relay: the member creates a channel, posts and
+    #     reads the message back; a key that isn't a member is refused
+    member = "BUZZ_RELAY_URL=http://127.0.0.1:3000 BUZZ_PRIVATE_KEY=0000000000000000000000000000000000000000000000000000000000000002"
+    stranger = "BUZZ_RELAY_URL=http://127.0.0.1:3000 BUZZ_PRIVATE_KEY=0000000000000000000000000000000000000000000000000000000000000004"
+    channel = json.loads(machine.succeed(
+      f"{member} buzz channels create --name e2e --type stream --visibility open"
+    ))["channel_id"]
+    machine.succeed(f"{member} buzz messages send --channel {channel} --content 'hello from buzz-cli'")
+    messages = machine.succeed(f"{member} buzz messages get --channel {channel}")
+    assert "hello from buzz-cli" in messages, f"the message must come back: {messages}"
+    refused = machine.fail(f"{stranger} buzz messages get --channel {channel} 2>&1")
+    assert "relay_membership_required" in refused, f"a non-member must be refused for membership: {refused}"
+
+    # 10. IPv6: every listener is on the IPv6 wildcard (`*` in ss), and the
+    #    relay answers on ::1
+    ipv6.wait_for_unit("buzz-relay.service")
+    ipv6.wait_for_unit("buzz-pair-relay.service")
+    for port in [3000, 3001, 8080, 9102]:
+      ipv6.wait_for_open_port(port, addr="::1")
+    res = ipv6.succeed("curl -fsS -H 'Accept: application/nostr+json' 'http://[::1]:3000/'")
+    assert json.loads(res)["pairing_relay_url"] == "ws://[::1]:3001", "NIP-11 must advertise the IPv6 pairing relay"
+    listeners = ipv6.succeed("ss -Hltnp | grep buzz | awk '{print $4}'").split()
+    assert sorted(listeners) == ["*:3000", "*:3001", "*:8080", "*:9102"], f"unexpected listeners: {listeners}"
+  '';
+}
