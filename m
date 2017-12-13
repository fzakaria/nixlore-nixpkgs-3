From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/20] elmPackages: statically link haskell deps in executables
Date: Wed, 13 Dec 2017 10:19:51 +0000
Message-ID: <32629.patch.5d315895e677@nixpkgs.nixlore.dev>
In-Reply-To: <32629@nixpkgs.nixlore.dev>
References: <32629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32629/commits/5d315895e67724e43d2e9bd3dca50bd441a33d6c
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reduces closure size from 2.7GB to ~190MB (where most is python+nodejs)

This optimization is now possible since bin is a separate output
but we can build $lib so that other libraries can depend upon any
elm component.
---
 pkgs/development/compilers/elm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/elm/default.nix b/pkgs/development/compilers/elm/default.nix
index c7228740ab82..450768c099ff 100644
--- a/pkgs/development/compilers/elm/default.nix
+++ b/pkgs/development/compilers/elm/default.nix
@@ -45,7 +45,7 @@ let
       let hlib = haskell.lib;
           elmRelease = import ./packages/release.nix { inherit (self) callPackage; };
           elmPkgs' = elmRelease.packages;
-          elmPkgs = elmPkgs' // {
+          elmPkgs = lib.mapAttrs (name: value: hlib.disableSharedExecutables value) (elmPkgs' // {
 
             elm-reactor = hlib.overrideCabal elmPkgs'.elm-reactor (drv: {
               buildTools = drv.buildTools or [] ++ [ self.elm-make ];
@@ -85,7 +85,7 @@ let
                 ];
               });
             };
-          };
+          });
       in elmPkgs // {
         inherit elmPkgs;
         elmVersion = elmRelease.version;
