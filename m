From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/31] teach it to deal with encyclopedia.wrapOut
Date: Sun, 12 Apr 2020 20:51:03 +0000
Message-ID: <85103.patch.72d647897a57@nixpkgs.nixlore.dev>
In-Reply-To: <85103@nixpkgs.nixlore.dev>
References: <85103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85103/commits/72d647897a5721b4b80c236744c2326b094174fa
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/neowrap.nix | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/neowrap.nix b/pkgs/build-support/neowrap.nix
index 28006e296665..835f436c725a 100644
--- a/pkgs/build-support/neowrap.nix
+++ b/pkgs/build-support/neowrap.nix
@@ -21,7 +21,8 @@ let
         # XDG_DATA_DIRS = ":";
       };
       # If we want the wrapping to also include an environmental variable in
-      # out, we list here for every env var what path to add to the wrapper's args
+      # out, we list here for every env var what path to add to the wrapper's
+      # args.  You can put a list as a value as well.
       wrapOut = {
         XDG_DATA_DIRS = "$out/share";
       };
@@ -92,16 +93,26 @@ let
     # envInfo_ = builtins.trace "envInfo is ${(builtins.toJSON envInfo)}" envInfo;
     envInfoFolded = lib.attrsets.foldAttrs (n: a: [n] ++ a) [] envInfo;
     # envInfoFolded_ = builtins.trace "envInfoFolded is ${(builtins.toJSON envInfoFolded)}" envInfoFolded;
-    # TODO: add here also this build's $out /share (e.g) to $out
+    # Where we add stuff according to encyclopedia.wrapOut
+    envInfoWithLocal = lib.attrsets.mapAttrs (
+      name:
+      values:
+      if builtins.hasAttr name encyclopedia.wrapOut then
+        values ++ (lib.lists.flatten encyclopedia.wrapOut.${name})
+      else
+        values
+    ) envInfoFolded;
+    # envInfoWithLocal_ = builtins.trace "envInfoWithLocal is ${(builtins.toJSON envInfoWithLocal)}" envInfoWithLocal;
     makeWrapperArgs = lib.attrsets.mapAttrsToList (
       key:
       value:
-      (let 
+      (let
+        # TODO: make sure this works with any separator according to encyclopedia.separators
         sep = encyclopedia.separators.${key} or ":"; # default separator used for most wrappings
       in
         "--prefix ${key} ${sep} ${builtins.concatStringsSep sep value}"
       )
-    ) envInfoFolded;
+    ) envInfoWithLocal;
     makeWrapperArgs_ = builtins.trace "makeWrapperArgs is ${(builtins.toJSON makeWrapperArgs)}" makeWrapperArgs;
   in
   symlinkJoin {
