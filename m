From: "lillecarl" <carl.andersson@dynamist.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] lib.modules: fix evalModules and fixMergeModules doc comments
Date: Sun, 20 Dec 2026 11:44:46 +0000
Message-ID: <605042.patch.6c3b4eb055ba@nixpkgs.nixlore.dev>
In-Reply-To: <605042@nixpkgs.nixlore.dev>
References: <605042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605042/commits/6c3b4eb055bacebe37aca8876a6e4739a2a32a0c
X-GitHub-Login: Lillecarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 26 +++++++++++++++-----------
 1 file changed, 15 insertions(+), 11 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 94296219967c..9800fb1489d4 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -83,16 +83,16 @@ let
     );
 
   /**
-    See https://nixos.org/manual/nixpkgs/unstable/#module-system-lib-evalModules
-    or file://./../doc/module-system/module-system.chapter.md
-
-    !!! Please think twice before adding to this argument list! The more
-    that is specified here instead of in the modules themselves the harder
-    it is to transparently move a set of modules to be a submodule of another
-    config (as the proper arguments need to be replicated at each call to
-    evalModules) and the less declarative the module set is.
+    Evaluate a list of modules, and return their `options` and `config`.
+    Refer to [`lib.evalModules`](#module-system-lib-evalModules) in the Module System chapter.
   */
   evalModules =
+    # Please think twice before adding to this argument list! The more
+    # that is specified here instead of in the modules themselves the harder
+    # it is to transparently move a set of modules to be a submodule of another
+    # config (as the proper arguments need to be replicated at each call to
+    # evalModules) and the less declarative the module set is.
+    # Source for the documentation: doc/module-system/module-system.chapter.md
     evalModulesArgs@{
       modules,
       prefix ? [ ],
@@ -2181,17 +2181,21 @@ let
       (option: mkIf option.isDefined);
 
   /**
-    Compatibility.
+    Evaluate `modules` with [`evalModules`](#module-system-lib-evalModules), with `args` as module arguments and `check = false`.
+
+    Do not use it in new code.
+    It passes the `args` and `check` arguments of `evalModules`, and both cause a deprecation warning.
+    Use `evalModules`, and set `_module.args` and `_module.check` in a module instead.
 
     # Inputs
 
     `modules`
 
-    : 1\. Function argument
+    : A list of modules.
 
     `args`
 
-    : 2\. Function argument
+    : An attribute set of module arguments.
   */
   fixMergeModules =
     modules: args:
