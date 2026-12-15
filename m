From: =?utf-8?q?Friedrich_Sch=C3=B6ller?= <friedrich.schoeller@spacelike.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] nixos/hans: sandbox the services
Date: Tue, 15 Dec 2026 18:48:29 +0000
Message-ID: <602901.patch.acd53cefe8c6@nixpkgs.nixlore.dev>
In-Reply-To: <602901@nixpkgs.nixlore.dev>
References: <602901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602901/commits/acd53cefe8c6f9da9bb372c961e278cf495723c0
X-GitHub-Login: friedrich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Run Hans as the dynamic user hans-service with only CAP_NET_RAW and
CAP_NET_ADMIN, and pass the passphrase file as a systemd credential.
This also fixes the module, broken since August 2021 because the hans
user had no group.

Assisted-by: pi 1.10.0 (claude-opus-5-5)
---
 .../manual/release-notes/rl-2705.section.md   |   3 +-
 nixos/modules/services/networking/hans.nix    | 127 +++++++++++-------
 nixos/tests/hans.nix                          |   7 +
 3 files changed, 89 insertions(+), 48 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index e0771a7332b0..bea73f780128 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -56,7 +56,8 @@
   now also set `settings.oidc.enable = true` to enable OIDC.
 
 - `hans` was updated to 2.0.0, a rewrite in Rust. The `services.hans` module changed with it:
-  - `passwordFile` is now required, since Hans 2.0.0 needs a passphrase.
+  - `passwordFile` is now required, since Hans 2.0.0 needs a passphrase. The file is passed to the service as a systemd credential, so it only needs to be readable by root.
+  - The services run as the dynamic user `hans-service` with only `CAP_NET_RAW` and `CAP_NET_ADMIN`, instead of starting as root and switching to the `hans` user.
   - `server.ip` is renamed to `server.network`, and `server.respondToSystemPings` to `server.respondToPings`. The old names still work, with a warning.
   - `extraArgs`, a list of command-line arguments, replaces the string `extraConfig`, which still works but is deprecated.
   - The module passes the passphrase with `--passphrase-file` instead of `-p`, so it no longer appears on the command line, and no longer passes `-f`.
diff --git a/nixos/modules/services/networking/hans.nix b/nixos/modules/services/networking/hans.nix
index 6de9b27534a6..6bbc38b72386 100644
--- a/nixos/modules/services/networking/hans.nix
+++ b/nixos/modules/services/networking/hans.nix
@@ -2,11 +2,11 @@
   config,
   lib,
   pkgs,
+  utils,
   ...
 }:
 let
   cfg = config.services.hans;
-  hansUser = "hans";
 
   extraArgsOption = lib.mkOption {
     type = lib.types.listOf lib.types.str;
@@ -31,7 +31,69 @@ let
   passwordFileOption = lib.mkOption {
     type = lib.types.str;
     example = "/run/secrets/hans";
-    description = "File that contains the passphrase shared by client and server";
+    description = ''
+      File that contains the passphrase shared by client and server. It is
+      passed to the service as a systemd credential, so it only needs to be
+      readable by root.
+    '';
+  };
+
+  # Hans runs as a dynamic user with only the two capabilities it needs: the
+  # raw ICMP socket, and creating and configuring the TUN device.
+  serviceConfig = passwordFile: args: extraArgs: extraConfig: {
+    ExecStart = lib.concatStringsSep " " [
+      (utils.escapeSystemdExecArg (lib.getExe cfg.package))
+      "--passphrase-file %d/passphrase"
+      (utils.escapeSystemdExecArgs (args ++ extraArgs))
+      extraConfig
+    ];
+    LoadCredential = "passphrase:${passwordFile}";
+    Restart = "always";
+    RestartSec = "30s";
+
+    DynamicUser = true;
+    User = "hans-service";
+    AmbientCapabilities = [
+      "CAP_NET_RAW"
+      "CAP_NET_ADMIN"
+    ];
+    CapabilityBoundingSet = [
+      "CAP_NET_RAW"
+      "CAP_NET_ADMIN"
+    ];
+
+    DeviceAllow = "/dev/net/tun rw";
+    DevicePolicy = "closed";
+    LockPersonality = true;
+    MemoryDenyWriteExecute = true;
+    PrivateTmp = true;
+    ProcSubset = "pid";
+    ProtectClock = true;
+    ProtectControlGroups = true;
+    ProtectHome = true;
+    ProtectHostname = true;
+    ProtectKernelLogs = true;
+    ProtectKernelModules = true;
+    ProtectKernelTunables = true;
+    ProtectProc = "invisible";
+    # AF_INET6, AF_NETLINK and AF_UNIX for name resolution: IPv6 name
+    # servers, glibc's address checks, and nscd or systemd-resolved.
+    RestrictAddressFamilies = [
+      "AF_INET"
+      "AF_INET6"
+      "AF_NETLINK"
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
   };
 
   deprecatedExtraConfig = path: "${path}.extraConfig is deprecated, use ${path}.extraArgs instead.";
@@ -133,61 +195,32 @@ in
     boot.kernelModules = [ "tun" ];
 
     systemd.services =
-      let
-        createHansClientService = name: cfg: {
+      lib.mapAttrs' (
+        name: client:
+        lib.nameValuePair "hans-${name}" {
           description = "Hans client - ${name}";
           after = [ "network.target" ];
           wantedBy = [ "multi-user.target" ];
-          script = toString [
-            "${lib.getExe config.services.hans.package}"
-            "-u"
-            hansUser
-            cfg.extraConfig
+          serviceConfig = serviceConfig client.passwordFile [
             "-c"
-            cfg.server
-            "--passphrase-file"
-            (lib.escapeShellArg cfg.passwordFile)
-            (lib.escapeShellArgs cfg.extraArgs)
-          ];
-          serviceConfig = {
-            RestartSec = "30s";
-            Restart = "always";
-          };
-        };
-      in
-      lib.listToAttrs (
-        lib.mapAttrsToList (
-          name: value: lib.nameValuePair "hans-${name}" (createHansClientService name value)
-        ) cfg.clients
-      )
+            client.server
+          ] client.extraArgs client.extraConfig;
+        }
+      ) cfg.clients
       // {
-        hans = lib.mkIf (cfg.server.enable) {
+        hans = lib.mkIf cfg.server.enable {
           description = "Hans server";
           after = [ "network.target" ];
           wantedBy = [ "multi-user.target" ];
-          script = toString [
-            "${lib.getExe cfg.package}"
-            "-u"
-            hansUser
-            cfg.server.extraConfig
-            "-s"
-            cfg.server.network
-            (lib.optionalString cfg.server.respondToPings "-r")
-            "--passphrase-file"
-            (lib.escapeShellArg cfg.server.passwordFile)
-            (lib.escapeShellArgs cfg.server.extraArgs)
-          ];
-          serviceConfig = {
-            RestartSec = "30s";
-            Restart = "always";
-          };
+          serviceConfig = serviceConfig cfg.server.passwordFile (
+            [
+              "-s"
+              cfg.server.network
+            ]
+            ++ lib.optional cfg.server.respondToPings "-r"
+          ) cfg.server.extraArgs cfg.server.extraConfig;
         };
       };
-
-    users.users.${hansUser} = {
-      description = "Hans daemon user";
-      isSystemUser = true;
-    };
   };
 
   meta.maintainers = with lib.maintainers; [ friedrich ];
diff --git a/nixos/tests/hans.nix b/nixos/tests/hans.nix
index 1c7ba0946a35..d0e5945ee079 100644
--- a/nixos/tests/hans.nix
+++ b/nixos/tests/hans.nix
@@ -37,5 +37,12 @@ in
     with subtest("extraArgs reach the command line"):
         server.succeed("pgrep -a -x hans | grep -q -- ' -v'")
         client.succeed("pgrep -a -x hans | grep -q -- ' -v'")
+
+    with subtest("Hans runs as hans-service with only CAP_NET_RAW and CAP_NET_ADMIN"):
+        for machine, unit in ((server, "hans"), (client, "hans-test")):
+            pid = machine.succeed(f"systemctl show -p MainPID --value {unit}").strip()
+            machine.succeed(f"test $(stat -c %U /proc/{pid}) = hans-service")
+            # Effective capabilities: CAP_NET_ADMIN (bit 12) and CAP_NET_RAW (bit 13).
+            machine.succeed(f"grep -q '^CapEff:\\s*0000000000003000$' /proc/{pid}/status")
   '';
 }
