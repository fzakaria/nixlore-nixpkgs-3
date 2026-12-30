From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/forgejo: use snake oil ssh keys for server too
Date: Wed, 30 Dec 2026 00:39:13 +0000
Message-ID: <609217.patch.a2cded466a76@nixpkgs.nixlore.dev>
In-Reply-To: <609217@nixpkgs.nixlore.dev>
References: <609217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609217/commits/a2cded466a76b8090765c98c88ca2381be008644
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix |  2 ++
 nixos/tests/forgejo.nix   | 41 ++++++++++++++++++++++++++-------------
 2 files changed, 30 insertions(+), 13 deletions(-)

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
index 1b3cb4f1ec89..0243c2d647ee 100644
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
@@ -109,20 +125,22 @@ let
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
 
@@ -151,9 +169,6 @@ let
 
           start_all()
 
-          client.succeed("mkdir -p ~/.ssh")
-          client.succeed("(umask 0077; cat ${snakeOilPrivateKey} > ~/.ssh/privk)")
-
           client.succeed("mkdir /tmp/repo")
           client.succeed("git -C /tmp/repo init")
           client.succeed("echo 'hello world' > /tmp/repo/testfile")
