From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] lib: implement `mkWheneverTo*Option` and reimplement `mkEnableOption`
Date: Thu, 21 Apr 2016 00:10:22 +0000
Message-ID: <14860.patch.57fa03955a7c@nixpkgs.nixlore.dev>
In-Reply-To: <14860@nixpkgs.nixlore.dev>
References: <14860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14860/commits/57fa03955a7c8df9c31f1499c44e7cfcbcd815c7
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/options.nix | 53 ++++++++++++++++++++++++++++++++++++++++++++-----
 1 file changed, 48 insertions(+), 5 deletions(-)

diff --git a/lib/options.nix b/lib/options.nix
index a98cd66db65c..c32d298890c1 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -25,13 +25,56 @@ rec {
     } @ attrs:
     attrs // { _type = "option"; };
 
-  mkEnableOption = name: mkOption {
-    default = false;
-    example = true;
-    description = "Whether to enable ${name}.";
-    type = lib.types.bool;
+  # A boolean which determines whenever to do (or not to do) something.
+  mkWheneverToOption =
+    { default ? false
+    , what
+    , description ? null
+    , ...
+    } @ attrs:
+    mkOption ((removeAttrs attrs [ "what" ]) // {
+      inherit default;
+      example = !default;
+      type = lib.types.bool;
+      description = ''
+        Whether to ${what}.
+
+        ${optionalString (description != null) description}
+      '';
+    });
+
+  mkWheneverToPkgOption =
+    { description ? null
+    , broken ? false
+    , package ? null
+    , packages ? []
+    , ...
+    } @ attrs: let
+      pkgs = optional (package != null) package
+          ++ packages;
+    in
+    mkWheneverToOption (removeAttrs attrs [ "broken" "package" ] // {
+      description = ''
+        ${optionalString (description != null) description}
+
+        ${if broken then "THIS IS BROKEN."
+          else if (length pkgs > 1) then "Related packages:"
+          else if (length pkgs == 1) then "The package is:"
+          else ""}
+      '';
+      # Don't evaluate when marked as broken
+      packages = optional (!broken && package != null) package;
+    });
+
+  mkEnableOption = name: mkWheneverToPkgOption {
+    what = "enable ${name}";
   };
 
+  mkEnableOption' = { name ? null, ... } @ attrs:
+    mkWheneverToPkgOption (removeAttrs attrs [ "name" ] // {
+      what = "enable ${name}";
+    });
+
   # This option accept anything, but it does not produce any result.  This
   # is useful for sharing a module across different module sets without
   # having to implement similar features as long as the value of the options
