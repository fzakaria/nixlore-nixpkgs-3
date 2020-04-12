From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/31] prepare neowrap for XDG_DATA_DIRS=$out/share
Date: Sun, 12 Apr 2020 20:51:02 +0000
Message-ID: <85103.patch.a18f52172369@nixpkgs.nixlore.dev>
In-Reply-To: <85103@nixpkgs.nixlore.dev>
References: <85103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85103/commits/a18f52172369a0f3ce2acec09040f1a6e0ea9b18
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/neowrap.nix | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/pkgs/build-support/neowrap.nix b/pkgs/build-support/neowrap.nix
index 6ef51a36190f..28006e296665 100644
--- a/pkgs/build-support/neowrap.nix
+++ b/pkgs/build-support/neowrap.nix
@@ -13,10 +13,18 @@ let
     extraMakeWrapperArgs ? ""
   }:
   let
-    # Where we keep information about every environmental variable and the
-    # separator between it's values, the default value used is `:`
-    encyclopedia_of_separators = {
-      # XDG_DATA_DIRS = ":";
+    # Where we keep general knowledge about known to be used environmental variables
+    encyclopedia = {
+      # Here we write the separator string between values of every env var, the
+      # default is ":"
+      separators = {
+        # XDG_DATA_DIRS = ":";
+      };
+      # If we want the wrapping to also include an environmental variable in
+      # out, we list here for every env var what path to add to the wrapper's args
+      wrapOut = {
+        XDG_DATA_DIRS = "$out/share";
+      };
     };
     # recursive function that goes deep through the dependency graph of a given
     # list of packages and creates a list of all buildInputs they all depend
@@ -89,8 +97,8 @@ let
       key:
       value:
       (let 
-        sep = encyclopedia_of_separators.${key} or ":";
-      in 
+        sep = encyclopedia.separators.${key} or ":"; # default separator used for most wrappings
+      in
         "--prefix ${key} ${sep} ${builtins.concatStringsSep sep value}"
       )
     ) envInfoFolded;
