From: "Shea Levy" <shea@shealevy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] D'oh
Date: Sat, 17 Jan 2015 11:00:59 +0000
Message-ID: <5812.patch.d30e9082bb7a@nixpkgs.nixlore.dev>
In-Reply-To: <5812@nixpkgs.nixlore.dev>
References: <5812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5812/commits/d30e9082bb7a57baefa7f8f192b7b50f67e5066f
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/lib.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/lib.nix b/pkgs/development/haskell-modules/lib.nix
index 99ae61ee975d..68750fbb135a 100644
--- a/pkgs/development/haskell-modules/lib.nix
+++ b/pkgs/development/haskell-modules/lib.nix
@@ -2,10 +2,11 @@
 
 rec {
 
-  overrideCabal = drv: f: drv.override (args: args // {
+  overrideCabal = drv: f: (drv.override (args: args // {
     mkDerivation = drv: args.mkDerivation (drv // f drv);
+  })) // {
     overrideScope = scope: overrideCabal (drv.overrideScope scope) f;
-  });
+  };
 
   doHaddock = drv: overrideCabal drv (drv: { noHaddock = false; });
   dontHaddock = drv: overrideCabal drv (drv: { noHaddock = true; });
