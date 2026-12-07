From: "Cathal Mullan" <contact@cathal.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 70/77] nixos/systemd: add systemd-vmspawn system unit
Date: Mon, 07 Dec 2026 12:52:12 +0000
Message-ID: <598753.patch.ffb313a58335@nixpkgs.nixlore.dev>
In-Reply-To: <598753@nixpkgs.nixlore.dev>
References: <598753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598753/commits/ffb313a583353a91e8f493dc4491a39a56a42179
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
