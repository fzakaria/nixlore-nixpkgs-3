From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] make-desktopitem: inherit lib functions into global scope
Date: Mon, 11 May 2026 20:14:56 +0000
Message-ID: <519141.patch.5d3dda23759a@nixpkgs.nixlore.dev>
In-Reply-To: <519141@nixpkgs.nixlore.dev>
References: <519141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519141/commits/5d3dda23759a6c3e7ef51443f55111bfec2b2b32
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../make-desktopitem/default.nix              | 41 +++++++++++++------
 1 file changed, 28 insertions(+), 13 deletions(-)

diff --git a/pkgs/build-support/make-desktopitem/default.nix b/pkgs/build-support/make-desktopitem/default.nix
index 2d301e4e1a5c..812c2714107d 100644
--- a/pkgs/build-support/make-desktopitem/default.nix
+++ b/pkgs/build-support/make-desktopitem/default.nix
@@ -72,7 +72,22 @@
   When adding a new value, don't forget to update the Version field below!
   See https://specifications.freedesktop.org/desktop-entry-spec/latest
 */
-lib.makeOverridable (
+let
+  inherit (lib)
+    any
+    attrNames
+    boolToString
+    concatStringsSep
+    filter
+    hasInfix
+    isBool
+    isList
+    makeOverridable
+    mapAttrsToList
+    pipe
+    ;
+in
+makeOverridable (
   {
     name, # The name of the desktop file
     destination ? "/share/applications",
@@ -111,8 +126,8 @@ lib.makeOverridable (
       value:
       if value == null then
         null
-      else if builtins.isBool value then
-        lib.boolToString value
+      else if isBool value then
+        boolToString value
       else
         throw "makeDesktopItem: value must be a boolean or null!";
 
@@ -120,14 +135,14 @@ lib.makeOverridable (
     # Technically, it's possible to escape semicolons in values with \;, but this is currently not implemented.
     renderList =
       key: value:
-      if !builtins.isList value then
+      if !isList value then
         throw "makeDesktopItem: value for ${key} must be a list!"
-      else if builtins.any (item: lib.hasInfix ";" item) value then
+      else if any (item: hasInfix ";" item) value then
         throw "makeDesktopItem: values in ${key} list must not contain semicolons!"
       else if value == [ ] then
         null
       else
-        builtins.concatStringsSep ";" value;
+        concatStringsSep ";" value;
 
     # The [Desktop Entry] section of the desktop file, as an attribute set.
     # Please keep in spec order.
@@ -146,7 +161,7 @@ lib.makeOverridable (
       "Exec" = exec;
       "Path" = path;
       "Terminal" = boolOrNullToString terminal;
-      "Actions" = renderList "actions" (builtins.attrNames actions);
+      "Actions" = renderList "actions" (attrNames actions);
       "MimeType" = renderList "mimeTypes" mimeTypes;
       "Categories" = renderList "categories" categories;
       "Implements" = renderList "implements" implements;
@@ -168,10 +183,10 @@ lib.makeOverridable (
     # Null values are intentionally left out.
     renderSection =
       sectionName: attrs:
-      lib.pipe attrs [
-        (lib.mapAttrsToList renderLine)
-        (builtins.filter (v: v != null))
-        (builtins.concatStringsSep "\n")
+      pipe attrs [
+        (mapAttrsToList renderLine)
+        (filter (v: v != null))
+        (concatStringsSep "\n")
         (section: ''
           [${sectionName}]
           ${section}
@@ -193,7 +208,7 @@ lib.makeOverridable (
         "Exec" = exec;
       };
     renderAction = name: attrs: renderSection "Desktop Action ${name}" (preprocessAction attrs);
-    actionsRendered = lib.mapAttrsToList renderAction actions;
+    actionsRendered = mapAttrsToList renderAction actions;
 
     extension = if type == "Directory" then "directory" else "desktop";
     content = [ mainSectionRendered ] ++ actionsRendered;
@@ -201,7 +216,7 @@ lib.makeOverridable (
   writeTextFile {
     name = "${name}.${extension}";
     destination = "${destination}/${name}.${extension}";
-    text = builtins.concatStringsSep "\n" content;
+    text = concatStringsSep "\n" content;
     checkPhase = ''${buildPackages.desktop-file-utils}/bin/desktop-file-validate "$target"'';
   }
 )
