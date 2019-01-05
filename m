From: "Sean Haugh" <sean@lfo.team>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/types: make _module.args a types.args
Date: Sat, 05 Jan 2019 12:18:15 +0000
Message-ID: <53443.patch.2c3796f070b7@nixpkgs.nixlore.dev>
In-Reply-To: <53443@nixpkgs.nixlore.dev>
References: <53443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53443/commits/2c3796f070b796b791ce85c0dc85352260dc1790
X-GitHub-Login: sphaugh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, `_module.args` is merged according to the default rules,
which produces interesting results if we try to assign an attrset with
`_module.args.name` to an option with type `attrsOf (submodule foo)`
(i.e., one that already has `name` defined).

This adds a new type `args` that will just merge the topmost definition.
---
 lib/modules.nix | 2 +-
 lib/types.nix   | 5 +++++
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 5fb83a4a538c..08ab471bdeac 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -41,7 +41,7 @@ rec {
 
         options = {
           _module.args = mkOption {
-            type = types.attrsOf types.unspecified;
+            type = types.attrsOf types.args;
             internal = true;
             description = "Arguments passed to each module.";
           };
diff --git a/lib/types.nix b/lib/types.nix
index d1ece2402ad7..44cc74721fa1 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -100,6 +100,11 @@ rec {
       name = "unspecified";
     };
 
+    args = mkOptionType {
+      name = "module arguments";
+      merge = loc: defs: last defs;
+    };
+
     bool = mkOptionType {
       name = "bool";
       description = "boolean";
