From: "Benjamin Staffin" <benley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] synergy: Run as user, add crypto support
Date: Sun, 10 Sep 2017 20:56:06 +0000
Message-ID: <29220.patch.1d9788c70d6e@nixpkgs.nixlore.dev>
In-Reply-To: <29220@nixpkgs.nixlore.dev>
References: <29220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29220/commits/1d9788c70d6efc0a2ab273e0e5d721fa8aebd9ba
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 - Run synergy client and server as user services instead of root
 - Add optional crypto support
---
 nixos/modules/services/misc/synergy.nix | 38 ++++++++++++++++++++++---
 1 file changed, 34 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/misc/synergy.nix b/nixos/modules/services/misc/synergy.nix
index 7e8eadbe5f37..ae2b4fe0fe62 100644
--- a/nixos/modules/services/misc/synergy.nix
+++ b/nixos/modules/services/misc/synergy.nix
@@ -44,6 +44,15 @@ in
           type = types.bool;
           description = "Whether the Synergy client should be started automatically.";
         };
+        enableCrypto = mkOption {
+          default = false;
+          type = types.bool;
+          description = ''
+            Whether to enable SSL encryption of the Synergy connection. You
+            will need to install the server certificate fingerprint(s) in
+            ~/.synergy/SSL/Fingerprints/TrustedServers.txt.  Please refer to
+            the synergy wiki for details.
+          '';
       };
 
       server = {
@@ -73,6 +82,17 @@ in
           type = types.bool;
           description = "Whether the Synergy server should be started automatically.";
         };
+        enableCrypto = mkOption {
+          default = false;
+          type = types.bool;
+          description = ''
+            Whether to enable SSL encryption of the Synergy connection. You
+            will need to prepare an x509 certificate pair, install it at
+            ~/.synergy/SSL/Synergy.pem, and store its fingerprint in
+            ~/.synergy/SSL/Fingerprints/Local.txt.  Please refer to the synergy
+            wiki for details.
+          '';
+        };
       };
     };
 
@@ -88,17 +108,27 @@ in
         description = "Synergy client";
         wantedBy = optional cfgC.autoStart "multi-user.target";
         path = [ pkgs.synergy ];
-        serviceConfig.ExecStart = ''${pkgs.synergy}/bin/synergyc -f ${optionalString (cfgC.screenName != "") "-n ${cfgC.screenName}"} ${cfgC.serverAddress}'';
+        serviceConfig.ExecStart =
+            ''${pkgs.synergy}/bin/synergyc''
+          + " --no-daemon "
+          + optionalString (cfgC.screenName != "") "-n ${cfgC.screenName} "
+          + optionalString (cfgC.enableCrypto)     "--enable-crypto"
+          + cfgC.serverAddress;
         serviceConfig.Restart = "on-failure";
       };
     })
     (mkIf cfgS.enable {
-      systemd.services."synergy-server" = {
+      systemd.user.services."synergy-server" = {
         after = [ "network.target" ];
         description = "Synergy server";
-        wantedBy = optional cfgS.autoStart "multi-user.target";
+        wantedBy = optional cfgS.autoStart "graphical-session.target";
+        partOf = optional cfgS.autoStart "graphical-session.target";
         path = [ pkgs.synergy ];
-        serviceConfig.ExecStart = ''${pkgs.synergy}/bin/synergys -c ${cfgS.configFile} -f ${optionalString (cfgS.address != "") "-a ${cfgS.address}"} ${optionalString (cfgS.screenName != "") "-n ${cfgS.screenName}" }'';
+        serviceConfig.ExecStart =
+          "${pkgs.synergy}/bin/synergys -c ${cfgS.configFile} --no-daemon"
+          + optionalString (cfgS.address != "")    " -a ${cfgS.address}"
+          + optionalString (cfgS.screenName != "") " -n ${cfgS.screenName}"
+          + optionalString (cfgS.enableCrypto)     " --enable-crypto";
         serviceConfig.Restart = "on-failure";
       };
     })
