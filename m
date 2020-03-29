From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fixup! buildFHSChrootEnv: link gsettings-schemas to FHS location
Date: Sun, 29 Mar 2020 18:34:54 +0000
Message-ID: <83705.patch.f5ff64c2e0f4@nixpkgs.nixlore.dev>
In-Reply-To: <83705@nixpkgs.nixlore.dev>
References: <83705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83705/commits/f5ff64c2e0f4568f4e3982f0ddcd2bc93d509ed4
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/build-fhs-userenv/env.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/build-support/build-fhs-userenv/env.nix b/pkgs/build-support/build-fhs-userenv/env.nix
index 48d76571449e..ace4193971bc 100644
--- a/pkgs/build-support/build-fhs-userenv/env.nix
+++ b/pkgs/build-support/build-fhs-userenv/env.nix
@@ -125,21 +125,22 @@ let
     extraOutputsToInstall = [ "out" "lib" "bin" ] ++ extraOutputsToInstall;
     ignoreCollisions = true;
     postBuild = ''
-      if [ -d  $out/share/gsettings-schemas/ ]; then
-          # Create the standard schemas directory
-          rm -rf $out/share/glib-2.0
-          mkdir -p $out/share/glib-2.0/schemas
+      if [[ -d  $out/share/gsettings-schemas/ ]]; then
+          # Create the standard schemas directory if needed
+          if [[ -L $out/share/glib-2.0 ]]; then
+              rm -rf $out/share/glib-2.0
+              mkdir -p $out/share/glib-2.0/schemas
+          fi
 
-          # symlink any schema files to the standard schema directory
+          # symlink any schema files or overrides to the standard schema directory
           for d in $out/share/gsettings-schemas/*; do
               # Force symlink, in case there are duplicates
               ln -fs $d/glib-2.0/schemas/*.xml $out/share/glib-2.0/schemas
+              ln -fs $d/glib-2.0/schemas/*.gschema.override $out/share/glib-2.0/schemas
           done
 
           # and compile them
-          if [ -w $out/share/glib-2.0/schemas ]; then
-              ${pkgs.glib.dev}/bin/glib-compile-schemas $out/share/glib-2.0/schemas
-          fi
+          ${pkgs.glib.dev}/bin/glib-compile-schemas $out/share/glib-2.0/schemas
       fi
     '';
   };
