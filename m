From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd: enable storage units when available
Date: Sat, 26 Dec 2026 17:04:07 +0000
Message-ID: <607700.patch.19dd360696ce@nixpkgs.nixlore.dev>
In-Reply-To: <607700@nixpkgs.nixlore.dev>
References: <607700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607700/commits/19dd360696ce2c92eb9ee5858b294fcdf3fce41c
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd-storage-fs and systemd-storage-block implement the
io.systemd.StorageProvider interface, which is used by storagectl,
systemd-nspawn, and systemd-vmspawn.
---
 nixos/modules/system/boot/systemd.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 621f1377f7af..57ad986a55ea 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -193,6 +193,12 @@ let
   ++ optionals cfg.package.withNspawn [
     "systemd-nspawn@.service"
   ]
+  ++ optionals cfg.package.withStorage [
+    "systemd-storage-block@.service"
+    "systemd-storage-block.socket"
+    "systemd-storage-fs@.service"
+    "systemd-storage-fs.socket"
+  ]
   ++ optionals cfg.package.withVmspawn [
     "systemd-vmspawn@.service"
   ]
