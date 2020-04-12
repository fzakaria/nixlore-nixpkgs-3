From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/31] Improve comments for debug statements / variables
Date: Sun, 12 Apr 2020 20:51:23 +0000
Message-ID: <85103.patch.3a8e032374cb@nixpkgs.nixlore.dev>
In-Reply-To: <85103@nixpkgs.nixlore.dev>
References: <85103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85103/commits/3a8e032374cb6d7f49ed32d95dc14a92b5cc479e
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/neowrap.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/neowrap.nix b/pkgs/build-support/neowrap.nix
index 9bcbb011d6a5..8f297c30b000 100644
--- a/pkgs/build-support/neowrap.nix
+++ b/pkgs/build-support/neowrap.nix
@@ -130,8 +130,10 @@ let
       ) pkgs
     ;
     allPkgs = (lib.lists.flatten pkgList) ++ extraPkgsByOverride ++ extraPkgs;
+    # Useful for debugging, not evaluated if not used.
     allPkgs_ = builtins.trace "allPkgs is: ${builtins.toJSON allPkgs}" allPkgs;
     allInputs = lib.lists.unique (lib.lists.flatten (getAllInputs allPkgs []));
+    # Useful for debugging, not evaluated if not used.
     allInputs_ = builtins.trace "allInputs is: ${builtins.toJSON allInputs}" allInputs;
     # filter out of all the inputs the packages with the propagateEnv attribute
     envPkgs = builtins.filter (
@@ -141,6 +143,7 @@ let
       else
         false
     ) allInputs;
+    # Useful for debugging, not evaluated if not used.
     envPkgs_ = builtins.trace "envPkgs is: ${builtins.toJSON envPkgs}" envPkgs;
     # Given a package, it's outputs and an envStr such as found in the values
     # of passthru's `propagateEnv`, it replaces all occurences of %<outname>%
@@ -170,7 +173,6 @@ let
     # argument's value - if it was requested to `link` directories of certain
     # env vars or paths, that's taken care of later, at `linkInfo`. The
     # encyclopedia's `linkPaths` set is used if needed.
-    # envInfo = map (
     envInfo = lib.attrsets.foldAttrs (n: a: lib.lists.unique ([n] ++ a)) [] (map (
       pkg:
       # for every package in envPkgs, do the following for every env key and value
@@ -207,7 +209,7 @@ let
             real_value
       ) pkg.propagateEnv)
     ) envPkgs);
-    # ) envPkgs;
+    # Useful for debugging, not evaluated if not used.
     envInfo_ = builtins.trace "envInfo is ${(builtins.toJSON envInfo)}" envInfo;
     makeWrapperArgs = lib.lists.flatten (lib.attrsets.mapAttrsToList (
       key:
@@ -266,6 +268,7 @@ let
     )
       envInfo
     );
+    # Useful for debugging, not evaluated if not used.
     linkCmds_ = builtins.trace "linkCmds is ${builtins.toJSON linkCmds}" linkCmds;
   in
   symlinkJoin {
