From: =?utf-8?q?Friedrich_Sch=C3=B6ller?= <friedrich.schoeller@spacelike.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] nixos/hans: sandbox the services
Date: Tue, 15 Dec 2026 18:48:29 +0000
Message-ID: <602901.patch.590fd68d9d22@nixpkgs.nixlore.dev>
In-Reply-To: <602901@nixpkgs.nixlore.dev>
References: <602901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602901/commits/590fd68d9d22b684ee58a3d074710ba16334b0f7
X-GitHub-Login: friedrich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi 1.10.0 (claude-opus-5-5)
---
 nixos/modules/services/networking/hans.nix | 127 +++++++++++++--------
 1 file changed, 80 insertions(+), 47 deletions(-)

diff --git a/nixos/modules/services/networking/hans.nix b/nixos/modules/services/networking/hans.nix
index 441b88d2552c..98dc32a386e3 100644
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
