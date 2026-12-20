From: "lillecarl" <carl.andersson@dynamist.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] lib.modules: document override and order properties
Date: Sun, 20 Dec 2026 11:44:45 +0000
Message-ID: <605042.patch.c227b4123369@nixpkgs.nixlore.dev>
In-Reply-To: <605042@nixpkgs.nixlore.dev>
References: <605042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605042/commits/c227b41233694d436b4c9be443ae65368b3a22ea
X-GitHub-Login: Lillecarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 58 +++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 58 insertions(+)

diff --git a/lib/modules.nix b/lib/modules.nix
index ee921b62be02..94296219967c 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -1961,6 +1961,9 @@ let
   */
   mkDefault = mkOverride 1000;
 
+  /**
+    The override priority of a definition without `mkOverride`: 100.
+  */
   defaultOverridePriority = 100;
 
   /**
@@ -1981,6 +1984,50 @@ let
 
   mkFixStrictness = warn "lib.mkFixStrictness has no effect and will be removed. It returns its argument unmodified, so you can just remove any calls." id;
 
+  /**
+    Give a definition an order priority.
+    The module system sorts the definitions of an option by this number, lowest first, before the option type merges them.
+    Definitions with the same number keep their order.
+    A definition without `mkOrder` has priority [`defaultOrderPriority`](#function-library-lib.modules.defaultOrderPriority) (1000).
+    Refer to [Ordering Definitions](https://nixos.org/manual/nixos/unstable/#sec-option-definitions-ordering).
+
+    `mkOrder` removes no definitions.
+    It changes the result only for a type that depends on order, such as `types.listOf` or `types.lines`.
+
+    Use `mkOrder` only on the value of one option.
+    The module system does not move it down from an attribute set: `config = mkAfter { ... }` fails.
+    Put `mkOrder` in `mkOverride`, `mkMerge` and `mkIf`: `mkIf cond (mkForce (mkBefore x))`.
+
+    # Inputs
+
+    `priority`
+
+    : An integer. Common values have their own functions: [`mkBefore`](#function-library-lib.modules.mkBefore) (500) and [`mkAfter`](#function-library-lib.modules.mkAfter) (1500).
+
+    `content`
+
+    : The definition.
+
+    # Type
+
+    ```
+    mkOrder :: Int -> a -> AttrSet
+    ```
+
+    # Examples
+    :::{.example}
+    ## `lib.modules.mkOrder` usage example
+
+    ```nix
+    { lib, pkgs, ... }:
+    {
+      # The module system puts this list before the definitions from other modules.
+      environment.systemPackages = lib.mkBefore [ pkgs.git ];
+    }
+    ```
+
+    :::
+  */
   mkOrder = priority: content: {
     _type = "order";
     inherit priority content;
@@ -2080,8 +2127,19 @@ let
       }
     ) opt.valueMeta.attrs;
 
+  /**
+    `mkOrder 500`. The definition comes before definitions without `mkOrder`.
+  */
   mkBefore = mkOrder 500;
+
+  /**
+    The order priority of a definition without `mkOrder`: 1000.
+  */
   defaultOrderPriority = 1000;
+
+  /**
+    `mkOrder 1500`. The definition comes after definitions without `mkOrder`.
+  */
   mkAfter = mkOrder 1500;
 
   # Convenient property used to transfer all definitions and their
