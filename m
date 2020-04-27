From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/15] configuration-common.nix: cosmetic
Date: Mon, 27 Apr 2020 09:47:50 +0000
Message-ID: <86116.patch.0c6e37e57cad@nixpkgs.nixlore.dev>
In-Reply-To: <86116@nixpkgs.nixlore.dev>
References: <86116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86116/commits/0c6e37e57cadd483595b558d2a56315b3dfe0495
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 4f2e5c2327ea..2898cb0ce4dc 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1511,7 +1511,8 @@ self: super: {
   });
 
   # Depends on selective >= 0.4, but the default of selective is 0.3
-   headed-megaparsec = super.headed-megaparsec.override {
+  headed-megaparsec = super.headed-megaparsec.override {
     selective = self.selective_0_4_1;
   };
+
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
