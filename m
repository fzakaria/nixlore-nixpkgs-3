From: "Cathal Mullan" <contact@cathal.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/24] nixos/systemd: add systemd-vmspawn system unit
Date: Wed, 09 Dec 2026 10:45:47 +0000
Message-ID: <599780.patch.f8cf8f92c20e@nixpkgs.nixlore.dev>
In-Reply-To: <599780@nixpkgs.nixlore.dev>
References: <599780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599780/commits/f8cf8f92c20ee8094b3d1daf5739d8ca76c37e52
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
