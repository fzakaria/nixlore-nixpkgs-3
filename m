From: "Louis Bettens" <louis@bettens.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/activation: Add types to the options
Date: Mon, 06 Jan 2020 15:09:40 +0000
Message-ID: <77090.patch.ae3570e2ce2d@nixpkgs.nixlore.dev>
In-Reply-To: <77090@nixpkgs.nixlore.dev>
References: <77090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77090/commits/ae3570e2ce2dd7588718f8a3f5baa2c21939f780
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/activation/top-level.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
index f67d29005616..6463299b72a7 100644
--- a/nixos/modules/system/activation/top-level.nix
+++ b/nixos/modules/system/activation/top-level.nix
@@ -4,6 +4,11 @@ with lib;
 
 let
 
+  childConfigType = mkOptionType {
+    name = "NixOS config module";
+    # merging is not implemented because this type is only
+    # found inside lists.
+  };
 
   # This attribute is responsible for creating boot entries for
   # child configuration. They are only (directly) accessible
@@ -155,6 +160,7 @@ in
 
     nesting.children = mkOption {
       default = [];
+      type = types.listOf childConfigType;
       description = ''
         Additional configurations to build.
       '';
@@ -162,6 +168,7 @@ in
 
     nesting.clone = mkOption {
       default = [];
+      type = types.listOf childConfigType;
       description = ''
         Additional configurations to build based on the current
         configuration which then has a lower priority.
