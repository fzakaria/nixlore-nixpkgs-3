From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] nixos/steam: only enable 32-bit graphics on x86_64
Date: Sun, 11 Jan 2026 05:18:46 +0000
Message-ID: <478929.patch.6fbbd1cd1753@nixpkgs.nixlore.dev>
In-Reply-To: <478929@nixpkgs.nixlore.dev>
References: <478929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478929/commits/6fbbd1cd1753d5162bf54cf9c86476de36b14b30
X-GitHub-Login: DeimElias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/steam.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
index 7f03504f9ad3..f5872ffaee4a 100644
--- a/nixos/modules/programs/steam.nix
+++ b/nixos/modules/programs/steam.nix
@@ -206,7 +206,7 @@ in
     hardware.graphics = {
       # this fixes the "glXChooseVisual failed" bug, context: https://github.com/NixOS/nixpkgs/issues/47932
       enable = true;
-      enable32Bit = true;
+      enable32Bit = pkgs.stdenv.hostPlatform.isx86_64;
     };
 
     programs.steam.extraPackages = cfg.fontPackages;
