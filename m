From: "Levizor" <levizor@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/52] nixos/earlyoom: avoid setting systembus-notify.enable to false
Date: Sun, 04 Oct 2026 18:44:09 +0000
Message-ID: <570239.patch.628c1d4e599a@nixpkgs.nixlore.dev>
In-Reply-To: <570239@nixpkgs.nixlore.dev>
References: <570239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570239/commits/628c1d4e599a2c0cb0650f208c312df8d6ac2824
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting `services.systembus-notify.enable` with
`mkDefault cfg.enableNotifications` emitted `mkDefault false` when
notifications were disabled, conflicting with other modules that enable
it with `mkDefault true` (such as `smartd`). Use `mkIf` so the option
falls back to its default (`false`) when notifications are disabled.
---
 nixos/modules/services/system/earlyoom.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/system/earlyoom.nix b/nixos/modules/services/system/earlyoom.nix
index f52c4b4fb4e2..c29f96d5cf0c 100644
--- a/nixos/modules/services/system/earlyoom.nix
+++ b/nixos/modules/services/system/earlyoom.nix
@@ -164,7 +164,7 @@ in
   ];
 
   config = mkIf cfg.enable {
-    services.systembus-notify.enable = mkDefault cfg.enableNotifications;
+    services.systembus-notify.enable = mkIf cfg.enableNotifications (mkDefault true);
 
     systemd.packages = [ cfg.package ];
 
