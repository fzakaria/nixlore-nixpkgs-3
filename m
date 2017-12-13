From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/20] elmPackages: properly override the whole dep tree
Date: Wed, 13 Dec 2017 10:19:52 +0000
Message-ID: <32629.patch.35c51fdba38f@nixpkgs.nixlore.dev>
In-Reply-To: <32629@nixpkgs.nixlore.dev>
References: <32629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32629/commits/35c51fdba38f55abf35a89387763ed8347d400a5
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/elm/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/elm/default.nix b/pkgs/development/compilers/elm/default.nix
index 450768c099ff..86357d57d1a5 100644
--- a/pkgs/development/compilers/elm/default.nix
+++ b/pkgs/development/compilers/elm/default.nix
@@ -45,7 +45,7 @@ let
       let hlib = haskell.lib;
           elmRelease = import ./packages/release.nix { inherit (self) callPackage; };
           elmPkgs' = elmRelease.packages;
-          elmPkgs = lib.mapAttrs (name: value: hlib.disableSharedExecutables value) (elmPkgs' // {
+          elmPkgs = elmPkgs' // {
 
             elm-reactor = hlib.overrideCabal elmPkgs'.elm-reactor (drv: {
               buildTools = drv.buildTools or [] ++ [ self.elm-make ];
@@ -85,7 +85,7 @@ let
                 ];
               });
             };
-          });
+          };
       in elmPkgs // {
         inherit elmPkgs;
         elmVersion = elmRelease.version;
@@ -97,6 +97,10 @@ let
           sha256 = "16lz21bp9j14xilnq8yym22p3saxvc9fsgfcf5awn2a6i6n527xn";
           libraryHaskellDepends = drv.libraryHaskellDepends ++ [super.concatenative];
         });
+        mkDerivation = args: super.mkDerivation (args // {
+          # reduce closure size for bin outputs
+          enableSharedExecutables = false;
+        });
       };
   };
 in hsPkgs.elmPkgs // {
