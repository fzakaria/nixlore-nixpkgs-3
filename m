From: "Rob Vermaas" <rob.vermaas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] Revert "mkOverridable: Use functors to allow overridable functions"
Date: Sat, 17 Jan 2015 11:01:29 +0000
Message-ID: <5812.patch.07e726c85c8f@nixpkgs.nixlore.dev>
In-Reply-To: <5812@nixpkgs.nixlore.dev>
References: <5812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5812/commits/07e726c85c8f36d3a27fb7254f09ac69c7b94c65
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 4ee556cfe9528a321f4a3746ca83f97feacf500e.
---
 default.nix           | 4 ++--
 lib/customisation.nix | 7 -------
 2 files changed, 2 insertions(+), 9 deletions(-)

diff --git a/default.nix b/default.nix
index 84bb1af84e97..e0df520721cf 100644
--- a/default.nix
+++ b/default.nix
@@ -1,6 +1,6 @@
-if ! builtins ? nixVersion || builtins.compareVersions "1.8" builtins.nixVersion == 1 then
+if ! builtins ? nixVersion || builtins.compareVersions "1.7" builtins.nixVersion == 1 then
 
-  abort "This version of Nixpkgs requires Nix >= 1.8, please upgrade!"
+  abort "This version of Nixpkgs requires Nix >= 1.7, please upgrade!"
 
 else
 
diff --git a/lib/customisation.nix b/lib/customisation.nix
index f16043cf9a3e..04a5cb420335 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -65,13 +65,6 @@ rec {
           overrideDerivation = fdrv:
             makeOverridable (args: overrideDerivation (f args) fdrv) origArgs;
         })
-      else if builtins.isFunction ff then
-        { override = newArgs:
-            makeOverridable f (origArgs // (if builtins.isFunction newArgs then newArgs origArgs else newArgs));
-          __functor = self: ff;
-          deepOverride = throw "deepOverride not yet supported for functors";
-          overrideDerivation = throw "overrideDerivation not yet supported for functors";
-        }
       else ff;
 
   deepOverrider = newArgs: name: x: if builtins.isAttrs x then (
