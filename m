From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_splice.nix:_don=E2=80=99t_mash_all_package_sets?=
Date: Sat, 19 Oct 2019 18:21:58 +0000
Message-ID: <71399.patch.5366b6ae8164@nixpkgs.nixlore.dev>
In-Reply-To: <71399@nixpkgs.nixlore.dev>
References: <71399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71399/commits/5366b6ae81644dee13fedda8dbaf80bb208a6227
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mostly trying this to see if it improves performance / memory usage.
---
 pkgs/top-level/splice.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/top-level/splice.nix b/pkgs/top-level/splice.nix
index a093442d3698..cdc8cd90daa3 100644
--- a/pkgs/top-level/splice.nix
+++ b/pkgs/top-level/splice.nix
@@ -29,15 +29,10 @@ let
                , pkgsHostHost, pkgsHostTarget
                , pkgsTargetTarget
                }: let
-    mash =
-      # Other pkgs sets
-      pkgsBuildBuild // pkgsBuildTarget // pkgsHostHost // pkgsTargetTarget
-      # The same pkgs sets one probably intends
-      // pkgsBuildHost // pkgsHostTarget;
     merge = name: {
       inherit name;
       value = let
-        defaultValue = mash.${name};
+        defaultValue = pkgsHostTarget.${name};
         # `or {}` is for the non-derivation attsert splicing case, where `{}` is the identity.
         valueBuildBuild = pkgsBuildBuild.${name} or {};
         valueBuildHost = pkgsBuildHost.${name} or {};
@@ -88,7 +83,7 @@ let
         # `__functor__` for functions instead.
         } else defaultValue;
     };
-  in lib.listToAttrs (map merge (lib.attrNames mash));
+  in lib.listToAttrs (map merge (lib.attrNames pkgsHostTarget));
 
   splicePackages = { pkgsBuildBuild, pkgsBuildHost, pkgsBuildTarget
                    , pkgsHostHost, pkgsHostTarget
