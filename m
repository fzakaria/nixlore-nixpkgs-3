From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] buildFHSChrootEnv: link gsettings-schemas to FHS location
Date: Sun, 29 Mar 2020 18:34:53 +0000
Message-ID: <83705.patch.3b08e5d3011c@nixpkgs.nixlore.dev>
In-Reply-To: <83705@nixpkgs.nixlore.dev>
References: <83705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83705/commits/3b08e5d3011c644fd362ab03e6892236452008e0
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We shouldn't need to use wrapGAppsHook in expressions
that use this builder. The code to do this is from https://github.com/NixOS/nixpkgs/pull/54083.
---
 pkgs/build-support/build-fhs-userenv/env.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/build-support/build-fhs-userenv/env.nix b/pkgs/build-support/build-fhs-userenv/env.nix
index 8de43d5a9195..48d76571449e 100644
--- a/pkgs/build-support/build-fhs-userenv/env.nix
+++ b/pkgs/build-support/build-fhs-userenv/env.nix
@@ -124,6 +124,24 @@ let
     paths = [ etcPkg ] ++ basePkgs ++ targetPaths;
     extraOutputsToInstall = [ "out" "lib" "bin" ] ++ extraOutputsToInstall;
     ignoreCollisions = true;
+    postBuild = ''
+      if [ -d  $out/share/gsettings-schemas/ ]; then
+          # Create the standard schemas directory
+          rm -rf $out/share/glib-2.0
+          mkdir -p $out/share/glib-2.0/schemas
+
+          # symlink any schema files to the standard schema directory
+          for d in $out/share/gsettings-schemas/*; do
+              # Force symlink, in case there are duplicates
+              ln -fs $d/glib-2.0/schemas/*.xml $out/share/glib-2.0/schemas
+          done
+
+          # and compile them
+          if [ -w $out/share/glib-2.0/schemas ]; then
+              ${pkgs.glib.dev}/bin/glib-compile-schemas $out/share/glib-2.0/schemas
+          fi
+      fi
+    '';
   };
 
   staticUsrProfileMulti = buildEnv {
