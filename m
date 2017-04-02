From: "koenigmaximilian" <github@koenigmaximilian.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] Update bitcoin-core-generic.nix
Date: Sun, 02 Apr 2017 21:23:18 +0000
Message-ID: <24576.patch.a6542ecf1e7b@nixpkgs.nixlore.dev>
In-Reply-To: <24576@nixpkgs.nixlore.dev>
References: <24576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24576/commits/a6542ecf1e7b6b6147859e9556adc37caeabfe26
X-GitHub-Login: MDeltaX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/blockchain/bitcoin-core-generic.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/blockchain/bitcoin-core-generic.nix b/nixos/modules/services/blockchain/bitcoin-core-generic.nix
index c237f4afb6fb..785d408e91dc 100644
--- a/nixos/modules/services/blockchain/bitcoin-core-generic.nix
+++ b/nixos/modules/services/blockchain/bitcoin-core-generic.nix
@@ -33,13 +33,14 @@ in
     services.${name} = {
 
       enable = mkOption {
-        type = types.bool;
         default = false;
         description = "Enable ${description}";
+        type = types.bool;
       };
 
       package = mkOption {
         default = defaultPackage;
+        description = "Package to use";
         type = types.package;
       };
 
