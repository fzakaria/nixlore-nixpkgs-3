From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/automatic-timezoned: whitelist the geoclue demo agent
Date: Mon, 21 Dec 2026 11:43:23 +0000
Message-ID: <605464.patch.afee940adc7a@nixpkgs.nixlore.dev>
In-Reply-To: <605464@nixpkgs.nixlore.dev>
References: <605464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605464/commits/afee940adc7adf7b4efc0b5a0b68de2d2750f9b5
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 nixos/modules/services/system/automatic-timezoned.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/system/automatic-timezoned.nix b/nixos/modules/services/system/automatic-timezoned.nix
index c1156a269d39..d1bf393d43ba 100644
--- a/nixos/modules/services/system/automatic-timezoned.nix
+++ b/nixos/modules/services/system/automatic-timezoned.nix
@@ -72,6 +72,7 @@ in
 
     services.geoclue2 = {
       enable = true;
+      whitelistedAgents = lib.mkOptionDefault [ "geoclue-demo-agent" ];
       appConfig.automatic-timezoned = {
         isAllowed = true;
         isSystem = true;
