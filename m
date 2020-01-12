From: "Silvan Mosberger" <contact@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/usbmuxd: Fix users.groups assignment
Date: Sun, 12 Jan 2020 15:55:15 +0000
Message-ID: <77566.patch.d6ad9ce105f4@nixpkgs.nixlore.dev>
In-Reply-To: <77566@nixpkgs.nixlore.dev>
References: <77566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77566/commits/d6ad9ce105f453ead89d65370a1bb4a3ff3180dd
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A mistake was introduced in https://github.com/NixOS/nixpkgs/pull/63103
---
 nixos/modules/services/hardware/usbmuxd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/hardware/usbmuxd.nix b/nixos/modules/services/hardware/usbmuxd.nix
index 50b931dcb487..11a4b0a858f9 100644
--- a/nixos/modules/services/hardware/usbmuxd.nix
+++ b/nixos/modules/services/hardware/usbmuxd.nix
@@ -51,7 +51,7 @@ in
       };
     };
 
-    users.groups = optional (cfg.group == defaultUserGroup) {
+    users.groups = optionalAttrs (cfg.group == defaultUserGroup) {
       ${cfg.group} = { };
     };
 
