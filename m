From: "Gregor Kleen" <pngwjpgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] Infinoted service: revert to using preStart for readability
Date: Thu, 24 Nov 2016 15:17:06 +0000
Message-ID: <20690.patch.819edefc7fe3@nixpkgs.nixlore.dev>
In-Reply-To: <20690@nixpkgs.nixlore.dev>
References: <20690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20690/commits/819edefc7fe3d6854ab10d178c756b4c61be2725
X-GitHub-Login: gkleen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/editors/infinoted.nix | 41 ++++++++++----------
 1 file changed, 21 insertions(+), 20 deletions(-)

diff --git a/nixos/modules/services/editors/infinoted.nix b/nixos/modules/services/editors/infinoted.nix
index f43f7ddb136c..b55859dfaa04 100644
--- a/nixos/modules/services/editors/infinoted.nix
+++ b/nixos/modules/services/editors/infinoted.nix
@@ -132,27 +132,28 @@ in {
           ExecStart = "${cfg.package}/bin/infinoted-0.6 --config-file=/var/lib/infinoted/infinoted.conf";
           User = cfg.user;
           Group = cfg.group;
-          ExecStartPre = "+" + pkgs.writeScript "infinoted-setup" ''
-            #!${pkgs.stdenv.shell}
-            mkdir -p /var/lib/infinoted
-            install -o ${cfg.user} -g ${cfg.group} -m 0600 /dev/null /var/lib/infinoted/infinoted.conf
-            cat >>/var/lib/infinoted/infinoted.conf <<EOF
-            [infinoted]
-            ${optionalString (cfg.keyFile != null) ''key-file=${cfg.keyFile}''}
-            ${optionalString (cfg.certificateFile != null) ''certificate-file=${cfg.certificateFile}''}
-            ${optionalString (cfg.certificateChain != null) ''certificate-chain=${cfg.certificateChain}''}
-            port=${toString cfg.port}
-            security-policy=${cfg.securityPolicy}
-            root-directory=${cfg.rootDirectory}
-            plugins=${concatStringsSep ";" cfg.plugins}
-            ${optionalString (cfg.passwordFile != null) ''password=$(head -n 1 ${cfg.passwordFile})''}
-
-            ${cfg.extraConfig}
-            EOF
-
-            install -o ${cfg.user} -g ${cfg.group} -m 0750 -d ${cfg.rootDirectory}
-          '';
+          PermissionsStartOnly = true;
         };
+        preStart = ''
+          #!${pkgs.stdenv.shell}
+          mkdir -p /var/lib/infinoted
+          install -o ${cfg.user} -g ${cfg.group} -m 0600 /dev/null /var/lib/infinoted/infinoted.conf
+          cat >>/var/lib/infinoted/infinoted.conf <<EOF
+          [infinoted]
+          ${optionalString (cfg.keyFile != null) ''key-file=${cfg.keyFile}''}
+          ${optionalString (cfg.certificateFile != null) ''certificate-file=${cfg.certificateFile}''}
+          ${optionalString (cfg.certificateChain != null) ''certificate-chain=${cfg.certificateChain}''}
+          port=${toString cfg.port}
+          security-policy=${cfg.securityPolicy}
+          root-directory=${cfg.rootDirectory}
+          plugins=${concatStringsSep ";" cfg.plugins}
+          ${optionalString (cfg.passwordFile != null) ''password=$(head -n 1 ${cfg.passwordFile})''}
+
+          ${cfg.extraConfig}
+          EOF
+
+          install -o ${cfg.user} -g ${cfg.group} -m 0750 -d ${cfg.rootDirectory}
+        '';
       };
   };
 }
