From: "Harish Rajagopal" <harish.rajagopals@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/crowdsec: quote client credentials path in crowdsec-setup
Date: Tue, 15 Dec 2026 19:20:59 +0000
Message-ID: <602914.patch.99dbcc0cbd6c@nixpkgs.nixlore.dev>
In-Reply-To: <602914@nixpkgs.nixlore.dev>
References: <602914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602914/commits/99dbcc0cbd6ce6d321a37ee281646b0fc900e125
X-GitHub-Login: rharish101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/crowdsec/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/security/crowdsec/default.nix b/nixos/modules/services/security/crowdsec/default.nix
index 7e531940ef2f..65f15159b904 100644
--- a/nixos/modules/services/security/crowdsec/default.nix
+++ b/nixos/modules/services/security/crowdsec/default.nix
@@ -742,9 +742,9 @@ in
             ''}
 
             ${lib.optionalString cfg.settings.config.api.server.enable ''
-              if [ ! -s ${cfg.settings.config.api.client.credentials_path} ]; then
+              if [ ! -s "${cfg.settings.config.api.client.credentials_path}" ]; then
                 echo "No local API credentials currently created. Generating local API credentials..."
-                cscli machines add "${cfg.name}" --auto --file ${cfg.settings.config.api.client.credentials_path}
+                cscli machines add "${cfg.name}" --auto --file "${cfg.settings.config.api.client.credentials_path}"
               fi
             ''}
 
