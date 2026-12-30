From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/forgejo: migrate to systemd-nspawn
Date: Wed, 30 Dec 2026 13:00:01 +0000
Message-ID: <609217.c8221670437@nixpkgs.nixlore.dev>
In-Reply-To: <609217@nixpkgs.nixlore.dev>
References: <609217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609217#issuecomment-8221670437
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Full diff across all force-pushes since initial push:

```diff
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 7a49c26188bd..866a2104b0e6 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -717,10 +717,12 @@ in
   fontconfig-default-fonts = runTest ./fontconfig-default-fonts.nix;
   forgejo = import ./forgejo.nix {
     inherit runTest;
+    pkgs = pkgsLinux;
     forgejoPackage = pkgsLinux.forgejo;
   };
   forgejo-lts = import ./forgejo.nix {
     inherit runTest;
+    pkgs = pkgsLinux;
     forgejoPackage = pkgsLinux.forgejo-lts;
   };
   freescout = import ./freescout {
diff --git a/nixos/tests/forgejo.nix b/nixos/tests/forgejo.nix
index d0382c7022e8..0243c2d647ee 100644
--- a/nixos/tests/forgejo.nix
+++ b/nixos/tests/forgejo.nix
@@ -1,4 +1,5 @@
 {
+  pkgs,
   runTest,
   forgejoPackage,
 }:
@@ -21,6 +22,13 @@ let
 
   metricSecret = "fakesecret";
 
+  inherit (import ./ssh-keys.nix pkgs)
+    snakeOilEd25519PrivateKey
+    snakeOilEd25519PublicKey
+    snakeOilPrivateKey
+    snakeOilPublicKey
+    ;
+
   base =
     {
       lib,
@@ -59,7 +67,15 @@ let
               pkgs.file
             ];
 
-            services.openssh.enable = true;
+            services.openssh = {
+              enable = true;
+              hostKeys = [
+                {
+                  type = "ed25519";
+                  path = snakeOilEd25519PrivateKey;
+                }
+              ];
+            };
 
             # "sshd-session[555]: User forgejo not allowed because account is locked"
             # because NixOS container tests run with services.openssh.settings.UsePAM = false.
@@ -96,6 +112,7 @@ let
               };
             };
           };
+
         client =
           { ... }:
           {
@@ -108,20 +125,22 @@ let
               };
             };
 
-            programs.ssh.extraConfig = ''
-              Host *
-                StrictHostKeyChecking no
-                IdentityFile ~/.ssh/privk
-            '';
-
-            # Bad owner or permissions on /nix/store/[...]-systemd-262.2/lib/systemd/ssh_config.d/20-systemd-ssh-proxy.conf
-            programs.ssh.systemd-ssh-proxy.enable = false;
+            programs.ssh = {
+              hosts.server = {
+                order = 100;
+                IdentityFile = toString snakeOilPrivateKey;
+              };
+              knownHosts.server = {
+                publicKey = snakeOilEd25519PublicKey;
+              };
+              # Bad owner or permissions on /nix/store/[...]-systemd-262.2/lib/systemd/ssh_config.d/20-systemd-ssh-proxy.conf
+              systemd-ssh-proxy.enable = false;
+            };
           };
       };
 
       testScript =
         let
-          inherit (import ./ssh-keys.nix pkgs) snakeOilPrivateKey snakeOilPublicKey;
           remoteUri = "forgejo@server:test/repo";
           remoteUriCheckoutAction = "forgejo@server:test/checkout";
 
@@ -146,12 +165,10 @@ let
         in
         ''
           import json
+          from datetime import timedelta
 
           start_all()
 
-          client.succeed("mkdir -p ~/.ssh")
-          client.succeed("(umask 0077; cat ${snakeOilPrivateKey} > ~/.ssh/privk)")
-
           client.succeed("mkdir /tmp/repo")
           client.succeed("git -C /tmp/repo init")
           client.succeed("echo 'hello world' > /tmp/repo/testfile")
@@ -219,7 +236,7 @@ let
           server.wait_until_succeeds(
               'test "$(curl http://localhost:3000/api/v1/repos/test/repo/commits '
               + '-H "Accept: application/json" | jq length)" = "1"',
-              timeout=10
+              timeout=timedelta(seconds=10),
           )
 
           with subtest("Testing /metrics endpoint with token from cfg.secrets"):
@@ -267,12 +284,16 @@ let
               server.succeed(f"echo {runner_registration.get("token")} > /forgejo-runner_token")
               server.succeed(f"echo {runner_registration.get("uuid")} > /forgejo-runner_uuid")
 
-              server.systemctl("systemctl reset-failed forgejo-runner-test.service")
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
```
