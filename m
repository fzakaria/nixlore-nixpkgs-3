From: "Cathal Mullan" <contact@cathal.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nixos/systemd: add systemd-vmspawn system unit
Date: Wed, 09 Dec 2026 10:45:47 +0000
Message-ID: <599780.patch.256aa964e188@nixpkgs.nixlore.dev>
In-Reply-To: <599780@nixpkgs.nixlore.dev>
References: <599780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599780/commits/256aa964e188c24ce9b4507da7d27a2fad3a3bc6
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209104547.oBjA71JHCOYjbhPiIDlaZh5iYWjiR4T1y36hWY8cvZ8@z>

---
 nixos/modules/system/boot/systemd.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 89b02241f4c5..8aa463fd50d0 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -193,6 +193,9 @@ let
   ++ optionals cfg.package.withNspawn [
     "systemd-nspawn@.service"
   ]
+  ++ optionals cfg.package.withVmspawn [
+    "systemd-vmspawn@.service"
+  ]
   ++ [
     # Misc.
     "systemd-sysctl.service"
