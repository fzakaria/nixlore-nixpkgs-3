From: "Harish Rajagopal" <harish.rajagopals@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/crowdsec: quote client credentials path in crowdsec-setup
Date: Fri, 01 Jan 2027 00:39:15 +0000
Message-ID: <610000.patch.9a377a7b35e4@nixpkgs.nixlore.dev>
In-Reply-To: <610000@nixpkgs.nixlore.dev>
References: <610000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610000/commits/9a377a7b35e433885aec8881f20e9873a3afb081
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 99dbcc0cbd6ce6d321a37ee281646b0fc900e125)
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
 
