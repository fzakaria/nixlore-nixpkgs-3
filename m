From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/20] symlinkJoin: support multiple outputs
Date: Wed, 13 Dec 2017 10:19:44 +0000
Message-ID: <32629.patch.e3534e59ada6@nixpkgs.nixlore.dev>
In-Reply-To: <32629@nixpkgs.nixlore.dev>
References: <32629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32629/commits/e3534e59ada685c5cf0443bb128b13558427d44c
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Matches pkgs.buildEnv behaviour with multiple outputs
and fixes ghcWithPackages using lib as separate output.
---
 pkgs/build-support/trivial-builders.nix | 22 +++++++++++++++++++---
 1 file changed, 19 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
index f9816b2d0d7c..ec80c8373b60 100644
--- a/pkgs/build-support/trivial-builders.nix
+++ b/pkgs/build-support/trivial-builders.nix
@@ -97,15 +97,31 @@ rec {
          , preferLocalBuild ? true
          , allowSubstitutes ? false
          , postBuild ? ""
+         , extraOutputsToInstall ? []
          , ...
          }:
     let
-      args = removeAttrs args_ [ "name" "postBuild" ]
-        // { inherit preferLocalBuild allowSubstitutes; }; # pass the defaults
+      # Handle multiple outputs
+      dirs = (map (drv: 
+          # First add the usual output(s): respect if user has chosen explicitly,
+          # and otherwise use `meta.outputsToInstall`. The attribute is guaranteed
+          # to exist in mkDerivation-created cases. The other cases (e.g. runCommand)
+          # aren't expected to have multiple outputs.
+          (if drv.outputUnspecified or false
+              && drv.meta.outputsToInstall or null != null
+            then map (outName: drv.${outName}) drv.meta.outputsToInstall
+            else [ drv ])
+          # Add any extra outputs specified by the caller of `buildEnv`.
+          ++ lib.filter (p: p!=null)
+            (builtins.map (outName: drv.${outName} or null) extraOutputsToInstall)
+      ) paths);
+
+      args = removeAttrs args_ [ "name" "postBuild" "paths"]
+        // { inherit preferLocalBuild allowSubstitutes dirs; }; # pass the defaults
     in runCommand name args
       ''
         mkdir -p $out
-        for i in $paths; do
+        for i in $dirs; do
           ${lndir}/bin/lndir -silent $i $out
         done
         ${postBuild}
