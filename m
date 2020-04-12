From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/31] Use envInfo as was once envInfoFolded - for readability
Date: Sun, 12 Apr 2020 20:51:14 +0000
Message-ID: <85103.patch.32dd55378aca@nixpkgs.nixlore.dev>
In-Reply-To: <85103@nixpkgs.nixlore.dev>
References: <85103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85103/commits/32dd55378acafd6695f327bcb976bee70444079f
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/neowrap.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/build-support/neowrap.nix b/pkgs/build-support/neowrap.nix
index 429f1d3179c5..ab2cb5d2a542 100644
--- a/pkgs/build-support/neowrap.nix
+++ b/pkgs/build-support/neowrap.nix
@@ -36,7 +36,7 @@ let
     # list of packages and creates a list of all buildInputs they all depend
     # on. The 2nd argument pkgsFound is used internally and it's expected to be
     # [] at the first call.
-    getAllInputs = 
+    getAllInputs =
       pkgs:
       pkgsFound:
       map (
@@ -83,7 +83,7 @@ let
           envStr;
         }
     ;
-    envInfo = map (
+    envInfo = lib.attrsets.foldAttrs (n: a: [n] ++ a) [] (map (
       pkg:
       # for every package in envPkgs, do the following for every env key and value
       (lib.attrsets.mapAttrs (
@@ -97,10 +97,8 @@ let
           envStr = value;
         }
       ) pkg.propagateEnv)
-    ) envPkgs;
+    ) envPkgs);
     # envInfo_ = builtins.trace "envInfo is ${(builtins.toJSON envInfo)}" envInfo;
-    envInfoFolded = lib.attrsets.foldAttrs (n: a: [n] ++ a) [] envInfo;
-    # envInfoFolded_ = builtins.trace "envInfoFolded is ${(builtins.toJSON envInfoFolded)}" envInfoFolded;
     # Where we add stuff according to encyclopedia.wrapOut
     envInfoWithLocal = lib.attrsets.mapAttrs (
       name:
@@ -109,7 +107,7 @@ let
         values ++ (lib.lists.flatten encyclopedia.wrapOut.${name})
       else
         values
-    ) envInfoFolded;
+    ) envInfo;
     # envInfoWithLocal_ = builtins.trace "envInfoWithLocal is ${(builtins.toJSON envInfoWithLocal)}" envInfoWithLocal;
     makeWrapperArgs = lib.attrsets.mapAttrsToList (
       key:
