From: "Levizor" <levizor@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/88] nixos/smartd: avoid setting systembus-notify.enable to false
Date: Sun, 04 Oct 2026 18:44:04 +0000
Message-ID: <570239.patch.a94498688105@nixpkgs.nixlore.dev>
In-Reply-To: <570239@nixpkgs.nixlore.dev>
References: <570239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570239/commits/a944986881052506ca535945cc9adf1453388e27
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting `services.systembus-notify.enable` with `lib.mkDefault ns.enable`
emitted `mkDefault false` when notifications were disabled, conflicting
with other modules that enable it with `mkDefault true` (such as
`earlyoom`). Use `lib.mkIf` so the option falls back to its default
(`false`) when notifications are disabled.
---
 nixos/modules/services/monitoring/smartd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/smartd.nix b/nixos/modules/services/monitoring/smartd.nix
index 4eaf17be76d1..0ca86a8272f9 100644
--- a/nixos/modules/services/monitoring/smartd.nix
+++ b/nixos/modules/services/monitoring/smartd.nix
@@ -290,7 +290,7 @@ in
       };
     };
 
-    services.systembus-notify.enable = lib.mkDefault ns.enable;
+    services.systembus-notify.enable = lib.mkIf ns.enable (lib.mkDefault true);
 
   };
 
