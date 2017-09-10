From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] synergy: correct service syntax
Date: Sun, 10 Sep 2017 20:56:09 +0000
Message-ID: <29220.patch.2d37991a3ea9@nixpkgs.nixlore.dev>
In-Reply-To: <29220@nixpkgs.nixlore.dev>
References: <29220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29220/commits/2d37991a3ea9604ad5ce59fe170e11a0a1eb0ade
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ExecStart is not executed by a shell, hence && cannot be used
---
 nixos/modules/services/misc/synergy.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/misc/synergy.nix b/nixos/modules/services/misc/synergy.nix
index 93cac122efbd..978be63eddca 100644
--- a/nixos/modules/services/misc/synergy.nix
+++ b/nixos/modules/services/misc/synergy.nix
@@ -123,13 +123,13 @@ in
         wantedBy = optional cfgS.autoStart "graphical-session.target";
         partOf = optional cfgS.autoStart "graphical-session.target";
         path = [ pkgs.synergy ];
-        serviceConfig.ExecStart =
-            optionalString (cfgS.enableCrypto)
-                           "${pkgs.synergy}/bin/synergy-generate-certs && "
-          + "${pkgs.synergy}/bin/synergys -c ${cfgS.configFile} --no-daemon"
-          + optionalString (cfgS.address != "")    " -a ${cfgS.address}"
-          + optionalString (cfgS.screenName != "") " -n ${cfgS.screenName}"
-          + optionalString (cfgS.enableCrypto)     " --enable-crypto";
+        serviceConfig = {
+          ExecStartPre = optionalString (cfgS.enableCrypto) "${pkgs.synergy}/bin/synergy-generate-certs";
+          ExecStart = "${pkgs.synergy}/bin/synergys -c ${cfgS.configFile} --no-daemon"
+            + optionalString (cfgS.address != "")    " -a ${cfgS.address}"
+            + optionalString (cfgS.screenName != "") " -n ${cfgS.screenName}"
+            + optionalString (cfgS.enableCrypto)     " --enable-crypto";
+        };
         serviceConfig.Restart = "on-failure";
       };
     })
