From: "nyanloutre" <paul@nyanlout.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] nixos/matrix-synapse: reload service with SIGHUP
Date: Wed, 06 Feb 2019 09:47:47 +0000
Message-ID: <55320.patch.524e26c69a21@nixpkgs.nixlore.dev>
In-Reply-To: <55320@nixpkgs.nixlore.dev>
References: <55320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55320/commits/524e26c69a21459aefb17b395f22d6fca6ef2cb1
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is used to load new certificates without restarting the service
---
 nixos/modules/services/misc/matrix-synapse.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/misc/matrix-synapse.nix b/nixos/modules/services/misc/matrix-synapse.nix
index 216898d50886..a01e34d73629 100644
--- a/nixos/modules/services/misc/matrix-synapse.nix
+++ b/nixos/modules/services/misc/matrix-synapse.nix
@@ -695,6 +695,7 @@ in {
             ${ concatMapStringsSep "\n  " (x: "--config-path ${x} \\") ([ configFile ] ++ cfg.extraConfigFiles) }
             --keys-directory ${cfg.dataDir}
         '';
+        ExecReload = "${pkgs.utillinux}/bin/kill -HUP $MAINPID";
         Restart = "on-failure";
       };
     };
