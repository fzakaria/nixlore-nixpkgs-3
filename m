From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/31] Now %out% is string replaced
Date: Sun, 12 Apr 2020 20:50:56 +0000
Message-ID: <85103.patch.30f26fe01f16@nixpkgs.nixlore.dev>
In-Reply-To: <85103@nixpkgs.nixlore.dev>
References: <85103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85103/commits/30f26fe01f168afe96d3d756dd5bd38beb98e0ee
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/neowrap.nix | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/neowrap.nix b/pkgs/build-support/neowrap.nix
index a6e0e02ce122..808345f510b1 100644
--- a/pkgs/build-support/neowrap.nix
+++ b/pkgs/build-support/neowrap.nix
@@ -36,6 +36,20 @@ let
       pkg:
       (builtins.hasAttr "propagateEnv" pkg)
     ) allInputs;
+    envInfo = map (
+      pkg:
+      (lib.attrsets.mapAttrs (
+        name:
+        value:
+        # TODO: make this work with other outputs as well
+        builtins.replaceStrings
+        [ "%out%" ]
+        [ "${pkg.out}" ]
+        value
+      ) pkg.propagateEnv)
+    ) envPkgs;
+    envInfo_ = builtins.trace "envInfo is ${(builtins.toJSON envInfo)}" envInfo;
+    # envInfoFolded = lib.attrsets.foldAttrs (n: a: [n] ++ a) [] envInfo;
   in
   buildEnv {
     name = "runtime-env";
@@ -43,7 +57,7 @@ let
 
     buildInputs = [ jq ];
     postBuild = ''
-      printf '%s\n' ${builtins.concatStringsSep " " envPkgs}
+      printf '%s\n' ${builtins.concatStringsSep " " envInfo_}
       exit 1
     '';
   };
