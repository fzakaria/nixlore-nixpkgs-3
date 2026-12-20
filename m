From: "lillecarl" <carl.andersson@dynamist.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] lib.modules.mkIf: document
Date: Sun, 20 Dec 2026 11:44:44 +0000
Message-ID: <605042.patch.d21a0252179a@nixpkgs.nixlore.dev>
In-Reply-To: <605042@nixpkgs.nixlore.dev>
References: <605042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605042/commits/d21a0252179a4208a9ddfdb3fb3bf2966acd6ecc
X-GitHub-Login: Lillecarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 44 ++++++++++++++++++++++++++++++++++++++++----
 1 file changed, 40 insertions(+), 4 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 75c878f7358c..ee921b62be02 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -1730,19 +1730,55 @@ let
     ) defsByAttr;
 
   /**
-    Properties.
+    Make a definition that applies only when `condition` is `true`.
+
+    The module system reads `condition` only after it collects all definitions.
+    Thus `condition` can use `config`, and a plain `if` cannot.
+    Refer to [Delaying Conditionals](https://nixos.org/manual/nixos/unstable/#sec-option-definitions-delaying-conditionals).
+
+    Use `mkIf` as `config`, on one attribute, or as the value of one option.
+    You can also use it as an item in `imports`.
+    If `condition` is `false`, the module system removes the definition and does not evaluate `content`.
+    The option keeps its other definitions, or its default.
+
+    `mkIf` has no `else`.
+    Use two `mkIf` items in [`mkMerge`](#function-library-lib.modules.mkMerge):
+
+    ```nix
+    mkMerge [ (mkIf cond a) (mkIf (!cond) b) ]
+    ```
+
+    Put `mkOverride` and `mkOrder` in `mkIf`, not around it: `mkIf cond (mkForce x)`.
 
     # Inputs
 
     `condition`
 
-    : 1\. Function argument
+    : A Boolean. Any other value causes an error.
 
     `content`
 
-    : 2\. Function argument
-  */
+    : The definition that applies when `condition` is `true`.
 
+    # Type
+
+    ```
+    mkIf :: Bool -> a -> AttrSet
+    ```
+
+    # Examples
+    :::{.example}
+    ## `lib.modules.mkIf` usage example
+
+    ```nix
+    { config, lib, ... }:
+    {
+      networking.firewall.allowedTCPPorts = lib.mkIf config.services.nginx.enable [ 80 443 ];
+    }
+    ```
+
+    :::
+  */
   mkIf = condition: content: {
     _type = "if";
     inherit condition content;
