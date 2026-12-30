From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/tests/forgejo: migrate to systemd-nspawn
Date: Wed, 30 Dec 2026 00:39:12 +0000
Message-ID: <609217.patch.91cddaad4df1@nixpkgs.nixlore.dev>
In-Reply-To: <609217@nixpkgs.nixlore.dev>
References: <609217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609217/commits/91cddaad4df1304c069690c4dac30d1d6f622661
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/forgejo.nix | 92 +++++++++++++++++++++--------------------
 1 file changed, 48 insertions(+), 44 deletions(-)

diff --git a/nixos/tests/forgejo.nix b/nixos/tests/forgejo.nix
index f688e5c492f1..1b3cb4f1ec89 100644
--- a/nixos/tests/forgejo.nix
+++ b/nixos/tests/forgejo.nix
@@ -33,11 +33,10 @@ let
       name = "forgejo-${forgejoPackage.version}-${type}";
       meta.maintainers = lib.teams.forgejo.members;
 
-      nodes = {
+      containers = {
         server =
           { config, pkgs, ... }:
           {
-            virtualisation.memorySize = 2047;
             services.forgejo = {
               enable = true;
               package = forgejoPackage;
@@ -52,54 +51,52 @@ let
               settings.metrics.ENABLED = true;
               secrets.metrics.TOKEN = pkgs.writeText "metrics_secret" metricSecret;
             };
+
             environment.systemPackages = [
               config.services.forgejo.package
               pkgs.gnupg
               pkgs.jq
               pkgs.file
             ];
+
             services.openssh.enable = true;
 
-            specialisation.forgejo-runner = {
-              inheritParentConfig = true;
-              configuration = (
-                { config, ... }:
-
-                {
-                  services.forgejo-runner = {
-                    instances."test" = {
-                      enable = true;
-                      settings = {
-                        runner.labels = [
-                          # type ":host" does not depend on docker/podman/lxc
-                          "native:host"
-                        ];
-                        server.connections.default = {
-                          url = "http://localhost:3000";
-                          uuid = "@UUID@";
-                        };
-                      };
-                      secrets.server.connections.default.token_url = "/forgejo-runner_token";
-                    };
+            # "sshd-session[555]: User forgejo not allowed because account is locked"
+            # because NixOS container tests run with services.openssh.settings.UsePAM = false.
+            users.users.forgejo.hashedPassword = "*";
+
+            services.forgejo-runner = {
+              instances."test" = {
+                enable = true;
+                settings = {
+                  runner.labels = [
+                    # type ":host" does not depend on docker/podman/lxc
+                    "native:host"
+                  ];
+                  server.connections.default = {
+                    url = "http://localhost:3000";
+                    uuid = "@UUID@";
                   };
+                };
+                secrets.server.connections.default.token_url = "/forgejo-runner_token";
+              };
+            };
 
-                  # FIXME: Remove once upstream supports uuid_url just like token_url
-                  systemd.services.forgejo-runner-test = {
-                    preStart = ''
-                      cp -v ${config.services.forgejo-runner.instances."test".configFile} ./config.yaml
-                      chmod u+w ./config.yaml
-                      ${lib.getExe pkgs.replace-secret} "@UUID@" "$CREDENTIALS_DIRECTORY/UUID" ./config.yaml
-                      chmod u-w ./config.yaml
-                    '';
-                    serviceConfig = {
-                      ExecStart = lib.mkForce "${lib.getExe config.services.forgejo-runner.package} daemon --config ./config.yaml";
-                      LoadCredential = [ "UUID:/forgejo-runner_uuid" ];
-                    };
-                  };
-                }
-              );
+            # FIXME: Remove once upstream supports uuid_url just like token_url
+            systemd.services.forgejo-runner-test = {
+              preStart = ''
+                cp -v ${config.services.forgejo-runner.instances."test".configFile} ./config.yaml
+                chmod u+w ./config.yaml
+                ${lib.getExe pkgs.replace-secret} "@UUID@" "$CREDENTIALS_DIRECTORY/UUID" ./config.yaml
+                chmod u-w ./config.yaml
+              '';
+              serviceConfig = {
+                ExecStart = lib.mkForce "${lib.getExe config.services.forgejo-runner.package} daemon --config ./config.yaml";
+                LoadCredential = [ "UUID:/forgejo-runner_uuid" ];
+              };
             };
           };
+
         client =
           { ... }:
           {
@@ -111,19 +108,21 @@ let
                 init.defaultBranch = "main";
               };
             };
+
             programs.ssh.extraConfig = ''
               Host *
                 StrictHostKeyChecking no
                 IdentityFile ~/.ssh/privk
             '';
+
+            # Bad owner or permissions on /nix/store/[...]-systemd-262.2/lib/systemd/ssh_config.d/20-systemd-ssh-proxy.conf
+            programs.ssh.systemd-ssh-proxy.enable = false;
           };
       };
 
       testScript =
-        { nodes, ... }:
         let
           inherit (import ./ssh-keys.nix pkgs) snakeOilPrivateKey snakeOilPublicKey;
-          serverSystem = nodes.server.system.build.toplevel;
           remoteUri = "forgejo@server:test/repo";
           remoteUriCheckoutAction = "forgejo@server:test/checkout";
 
@@ -148,6 +147,7 @@ let
         in
         ''
           import json
+          from datetime import timedelta
 
           start_all()
 
@@ -221,7 +221,7 @@ let
           server.wait_until_succeeds(
               'test "$(curl http://localhost:3000/api/v1/repos/test/repo/commits '
               + '-H "Accept: application/json" | jq length)" = "1"',
-              timeout=10
+              timeout=timedelta(seconds=10),
           )
 
           with subtest("Testing /metrics endpoint with token from cfg.secrets"):
@@ -269,12 +269,16 @@ let
               server.succeed(f"echo {runner_registration.get("token")} > /forgejo-runner_token")
               server.succeed(f"echo {runner_registration.get("uuid")} > /forgejo-runner_uuid")
 
-              server.succeed("${serverSystem}/specialisation/forgejo-runner/bin/switch-to-configuration test")
+              server.systemctl("reset-failed forgejo-runner-test.service")
+              server.systemctl("start forgejo-runner-test.service")
               server.wait_for_unit("forgejo-runner-test.service")
-              server.succeed("journalctl -o cat -u forgejo-runner-test.service | grep -q 'declared successfully'")
+              server.wait_until_succeeds(
+                "journalctl -I -u forgejo-runner-test.service --grep 'declared successfully'",
+                timeout=timedelta(seconds=30),
+              )
 
               with server.nested("Waiting for the workflow run to be successful"):
-                  retry(poll_workflow_action_status, 180)
+                  retry(poll_workflow_action_status, timeout=timedelta(seconds=180))
         '';
     };
 in
