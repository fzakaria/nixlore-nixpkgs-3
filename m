From: "Yorick van Pelt" <yorick@yorickvanpelt.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/15] services/buildkite-agent: update service for buildkite 3
Date: Mon, 09 Sep 2019 20:31:22 +0000
Message-ID: <68378.patch.3d2253bdf270@nixpkgs.nixlore.dev>
In-Reply-To: <68378@nixpkgs.nixlore.dev>
References: <68378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68378/commits/3d2253bdf270708935494739fb921e94d02542e4
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../buildkite-agent.nix                       | 29 ++++++++++++++++++-
 1 file changed, 28 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/continuous-integration/buildkite-agent.nix b/nixos/modules/services/continuous-integration/buildkite-agent.nix
index 12cc3d2b1ccc..5b61f91520d5 100644
--- a/nixos/modules/services/continuous-integration/buildkite-agent.nix
+++ b/nixos/modules/services/continuous-integration/buildkite-agent.nix
@@ -93,6 +93,16 @@ in
         '';
       };
 
+      extraSetup = mkOption {
+        type = types.lines;
+        default = "";
+        example = "touch /var/lib/buildkite-agent/test";
+        description = ''
+          Extra commands to execute (as root) while setting up the buildkite dir and config.
+          The directory ownership will be fixed up afterwards.
+        '';
+      };
+
       openssh =
         { privateKeyPath = mkOption {
             type = types.path;
@@ -181,6 +191,14 @@ in
           instead.
         '';
       };
+
+      shell = mkOption {
+        type = types.string;
+        default = "${pkgs.bash}/bin/bash -e -c";
+        description = ''
+          Command that buildkite-agent 3 will execute when it spawns a shell.
+        '';
+      };
     };
   };
 
@@ -203,10 +221,12 @@ in
         environment = config.networking.proxy.envVars // {
           HOME = cfg.dataDir;
           NIX_REMOTE = "daemon";
+          BUILDKITE_SHELL = cfg.shell;
         };
 
         ## NB: maximum care is taken so that secrets (ssh keys and the CI token)
         ##     don't end up in the Nix store.
+        ## This preStart script runs as root
         preStart = let
           sshDir = "${cfg.dataDir}/.ssh";
         in
@@ -224,14 +244,21 @@ in
             hooks-path="${cfg.hooksPath}"
             ${cfg.extraConfig}
             EOF
+            ${cfg.extraSetup}
+            chown -R buildkite-agent ${cfg.dataDir}
           '';
 
         serviceConfig =
-          { ExecStart = "${pkgs.buildkite-agent}/bin/buildkite-agent start --config /var/lib/buildkite-agent/buildkite-agent.cfg";
+          { ExecStart = "${cfg.package}/bin/buildkite-agent start --config /var/lib/buildkite-agent/buildkite-agent.cfg";
             User = "buildkite-agent";
             RestartSec = 5;
             Restart = "on-failure";
             TimeoutSec = 10;
+            # set a long timeout to give buildkite-agent a chance to finish current builds
+            TimeoutStopSec = "2 min";
+            KillMode = "mixed";
+            # run the preStart script as root
+            PermissionsStartOnly = true;
           };
       };
 
