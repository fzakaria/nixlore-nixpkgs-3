From: "Shea Levy" <shea@shealevy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] overrideCabal: Preserve overrideScope attr
Date: Sat, 17 Jan 2015 11:00:58 +0000
Message-ID: <5812.patch.3f714f32acf6@nixpkgs.nixlore.dev>
In-Reply-To: <5812@nixpkgs.nixlore.dev>
References: <5812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5812/commits/3f714f32acf6753a3c8c43c6b403945dc0f614b0
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/lib.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/lib.nix b/pkgs/development/haskell-modules/lib.nix
index 4f8edb25a006..99ae61ee975d 100644
--- a/pkgs/development/haskell-modules/lib.nix
+++ b/pkgs/development/haskell-modules/lib.nix
@@ -4,6 +4,7 @@ rec {
 
   overrideCabal = drv: f: drv.override (args: args // {
     mkDerivation = drv: args.mkDerivation (drv // f drv);
+    overrideScope = scope: overrideCabal (drv.overrideScope scope) f;
   });
 
   doHaddock = drv: overrideCabal drv (drv: { noHaddock = false; });
