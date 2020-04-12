From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/31] Improve logic of linkPkg and encyclopedia vs wrapOut
Date: Sun, 12 Apr 2020 20:51:25 +0000
Message-ID: <85103.patch.2aacb90748d2@nixpkgs.nixlore.dev>
In-Reply-To: <85103@nixpkgs.nixlore.dev>
References: <85103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85103/commits/2aacb90748d2cfa1d64a8faf492d0ae4fc889394
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/neowrap.nix  | 18 ++++++++++++------
 pkgs/top-level/all-packages.nix |  5 ++++-
 2 files changed, 16 insertions(+), 7 deletions(-)

diff --git a/pkgs/build-support/neowrap.nix b/pkgs/build-support/neowrap.nix
index 8f297c30b000..88b954779bba 100644
--- a/pkgs/build-support/neowrap.nix
+++ b/pkgs/build-support/neowrap.nix
@@ -189,22 +189,25 @@ let
           };
         in
           if builtins.hasAttr name linkByEnv then
-            if builtins.hasAttr name encyclopedia.linkPaths then
-              if linkByEnv.${name} == "link" then
+            if linkByEnv.${name} == "link" then
+              if builtins.hasAttr name encyclopedia.linkPaths then
                 {
                   linkType = "normal";
                   linkTo = encyclopedia.linkPaths.${name};
                   linkFrom = real_value;
                 }
-              else # linkByEnv.${name} == "linkPkg"
+              else 
+                abort "neowrap.nix: I was requested to symlink paths of propagated environment for env var `${name}` but I don't know where to put these files as they are not in my encyclopedia"
+            else
+              if linkByEnv.${name} != "linkPkg" then
+                abort "neowrap.nix: got an unknown value for a linkByenv env key: ${name}"
+              else
                 {
                   linkType = "pkg";
                   linkTo = "$out";
                   # Should this be `pkg.dev` or simply `pkg` ?
                   linkFrom = pkg.out;
                 }
-            else
-              abort "neowrap.nix: I was requested to symlink paths of propagated environment for env var `${name}` but I don't know where to put these files as they are not in my encyclopedia"
           else
             real_value
       ) pkg.propagateEnv)
@@ -232,7 +235,10 @@ let
           if (builtins.elemAt value 0).linkType == "normal" then
             "--prefix ${key} ${sep} ${(builtins.elemAt value 0).linkTo}"
           else # (builtins.elemAt value 0).linkType == "pkg" then
-            "--prefix ${key} ${sep} ${encyclopedia.linkPaths.${key}}"
+            if builtins.hasAttr key wrapOut || builtins.hasAttr key encyclopedia.linkPaths then
+              "--prefix ${key} ${sep} ${wrapOut.${key} or encyclopedia.linkPaths.${key}}"
+            else
+              abort "neowrap.nix: When requested to link packages of env var ${key}, I couldn't decide where to link them _to_, either set wrapOut.${key} to e.g $out/${key}, and that directory will be added to the values of ${key}, or add an entry to the encyclopedia.linkPaths attribute set"
       )
     )
       # Before calculating makeWrapperArgs, we need to add values to env vars
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 87371b395f13..c2d31cc6e340 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21207,7 +21207,7 @@ in
       PYTHONPATH = "linkPkg";
     };
     extraPkgs = with python3.pkgs; [
-      # Not how when you use matplot with and without qt, the environment
+      # Note how when you use matplot with and without qt, the environment
       # calculated in `result/bin/python` has QT_PLUGIN_PATH and other env
       # vars.
 
@@ -21235,6 +21235,9 @@ in
         XDG_DATA_DIRS = "$out/share";
         NIX_PYTHONPATH = "$out/${python3.sitePackages}";
       };
+      linkByEnv = {
+        NIX_PYTHONPATH = "linkPkg";
+      };
     }
   ;
 
