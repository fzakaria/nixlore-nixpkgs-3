From: "Gregor Kleen" <pngwjpgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] Infinoted service: incorporate review
Date: Thu, 24 Nov 2016 15:17:04 +0000
Message-ID: <20690.patch.6c964012444a@nixpkgs.nixlore.dev>
In-Reply-To: <20690@nixpkgs.nixlore.dev>
References: <20690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20690/commits/6c964012444a7c8d786a3d3b8c98bd771d90ca7c
X-GitHub-Login: gkleen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/ids.nix                   |  2 +
 nixos/modules/services/editors/infinoted.nix | 44 ++++++++++----------
 2 files changed, 25 insertions(+), 21 deletions(-)

diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index b61c1f4799ec..41ee63a96035 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -281,6 +281,7 @@
       ipfs  = 261;
       stanchion = 262;
       riak-cs = 263;
+      infinoted = 264;
 
       # When adding a uid, make sure it doesn't match an existing gid. And don't use uids above 399!
 
@@ -532,6 +533,7 @@
       ipfs = 261;
       stanchion = 262;
       riak-cs = 263;
+      infinoted = 264;
 
       # When adding a gid, make sure it doesn't match an existing
       # uid. Users and groups with the same name should have equal
diff --git a/nixos/modules/services/editors/infinoted.nix b/nixos/modules/services/editors/infinoted.nix
index d9fb4fe9a96e..b53830185bd1 100644
--- a/nixos/modules/services/editors/infinoted.nix
+++ b/nixos/modules/services/editors/infinoted.nix
@@ -11,6 +11,7 @@ in {
     package = mkOption {
       type = types.package;
       default = pkgs.libinfinity.override { daemon = true; };
+      defaultText = "pkgs.libinfinity.override { daemon = true; }";
       description = ''
         Package providing infinoted
       '';
@@ -124,33 +125,34 @@ in {
 
         wantedBy = [ "multi-user.target" ];
         after = [ "network.target" ];
-        path = [ cfg.package ];
 
         serviceConfig = {
           Type = "simple";
           Restart = "always";
           ExecStart = "${cfg.package}/bin/infinoted-0.6 --config-file=/var/lib/infinoted/infinoted.conf";
+          User = cfg.user;
+          Group = cfg.group;
+          ExecStartPre = "+" + pkgs.writeScript "infinoted-setup" ''
+            #!${pkgs.stdenv.shell}
+            mkdir -p /var/lib/infinoted
+            install -o ${cfg.user} -g ${cfg.group} -m 0600 /dev/null /var/lib/infinoted/infinoted.conf
+            cat >>/var/lib/infinoted/infinoted.conf <<EOF
+            [infinoted]
+            ${optionalString (cfg.keyFile != null) ''key-file=${cfg.keyFile}''}
+            ${optionalString (cfg.certificateFile != null) ''certificate-file=${cfg.certificateFile}''}
+            ${optionalString (cfg.certificateChain != null) ''certificate-chain=${cfg.certificateChain}''}
+            port=${toString cfg.port}
+            security-policy=${cfg.securityPolicy}
+            root-directory=${cfg.rootDirectory}
+            plugins=${concatStringsSep ";" cfg.plugins}
+            ${optionalString (cfg.passwordFile != null) ''password=$(head -n 1 ${cfg.passwordFile})''}
+
+            ${cfg.extraConfig}
+            EOF
+
+            install -o ${cfg.user} -g ${cfg.group} -m -0750 -d ${cfg.rootDirectory}
+          '';
         };
-
-        preStart = ''
-          mkdir -p /var/lib/infinoted
-          install -o ${cfg.user} -g ${cfg.group} -m 0600 /dev/null /var/lib/infinoted/infinoted.conf
-          cat >>/var/lib/infinoted/infinoted.conf <<EOF
-          [infinoted]
-          ${optionalString (cfg.keyFile != null) ''key-file=${cfg.keyFile}''}
-          ${optionalString (cfg.certificateFile != null) ''certificate-file=${cfg.certificateFile}''}
-          ${optionalString (cfg.certificateChain != null) ''certificate-chain=${cfg.certificateChain}''}
-          port=${toString cfg.port}
-          security-policy=${cfg.securityPolicy}
-          root-directory=${cfg.rootDirectory}
-          plugins=${concatStringsSep ";" cfg.plugins}
-          ${optionalString (cfg.passwordFile != null) ''password=$(head -n 1 ${cfg.passwordFile})''}
-
-          ${cfg.extraConfig}
-          EOF
-
-          install -o ${cfg.user} -g ${cfg.group} -m -0750 -d ${cfg.rootDirectory}
-        '';
       };
   };
 }
