From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] pkgs/top-level/impure.nix: move defaults into the preceding `let` block
Date: Sat, 09 Mar 2019 14:42:08 +0000
Message-ID: <57123.patch.a1b8e9e570fc@nixpkgs.nixlore.dev>
In-Reply-To: <57123@nixpkgs.nixlore.dev>
References: <57123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57123/commits/a1b8e9e570fc804b4f9bc116511c1668280a8cf8
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/impure.nix | 92 ++++++++++++++++++++-------------------
 1 file changed, 48 insertions(+), 44 deletions(-)

diff --git a/pkgs/top-level/impure.nix b/pkgs/top-level/impure.nix
index b0532ceb5db4..adfb6269de21 100644
--- a/pkgs/top-level/impure.nix
+++ b/pkgs/top-level/impure.nix
@@ -5,18 +5,61 @@ with builtins;
 
 let
 
-  homeDir = builtins.getEnv "HOME";
+  homeDir = getEnv "HOME";
 
   # Return ‘x’ if it evaluates, or ‘def’ if it throws an exception.
   try = x: def: let res = tryEval x; in if res.success then res.value else def;
 
+  configFile = getEnv "NIXPKGS_CONFIG";
+  configFile2 = homeDir + "/.config/nixpkgs/config.nix";
+  configFile3 = homeDir + "/.nixpkgs/config.nix"; # obsolete
+
+  config_ =
+    if configFile != "" && pathExists configFile then import configFile
+    else if homeDir != "" && pathExists configFile2 then import configFile2
+    else if homeDir != "" && pathExists configFile3 then import configFile3
+    else {};
+
+  isDir = path: pathExists (path + "/.");
+  pathOverlays = try (toString <nixpkgs-overlays>) "";
+  homeOverlaysFile = homeDir + "/.config/nixpkgs/overlays.nix";
+  homeOverlaysDir = homeDir + "/.config/nixpkgs/overlays";
+  importOverlays = path:
+    # check if the path is a directory or a file
+    if isDir path then
+      # it's a directory, so the set of overlays from the directory, ordered lexicographically
+      let content = readDir path; in
+      map (n: import (path + ("/" + n)))
+        (filter (n: match ".*\\.nix" n != null || pathExists (path + ("/" + n + "/default.nix")))
+          (attrNames content))
+    else
+      # it's a file, so the result is the contents of the file itself
+      import path;
+
+  overlays_ =
+    if pathOverlays != "" && pathExists pathOverlays then importOverlays pathOverlays
+    else if pathExists homeOverlaysFile && pathExists homeOverlaysDir then
+      throw ''
+        Nixpkgs overlays can be specified with ${homeOverlaysFile} or ${homeOverlaysDir}, but not both.
+        Please remove one of them and try again.
+      ''
+    else if pathExists homeOverlaysFile then
+      if isDir homeOverlaysFile then
+        throw (homeOverlaysFile + " should be a file")
+      else importOverlays homeOverlaysFile
+    else if pathExists homeOverlaysDir then
+      if !(isDir homeOverlaysDir) then
+        throw (homeOverlaysDir + " should be a directory")
+      else importOverlays homeOverlaysDir
+    else [];
+
 in
 
 { # We combine legacy `system` and `platform` into `localSystem`, if
   # `localSystem` was not passed. Strictly speaking, this is pure desugar, but
   # it is most convient to do so before the impure `localSystem.system` default,
   # so we do it now.
-  localSystem ? builtins.intersectAttrs { system = null; platform = null; } args
+  localSystem ? intersectAttrs { system = null; platform = null; } args
 
 , # These are needed only because nix's `--arg` command-line logic doesn't work
   # with unnamed parameters allowed by ...
@@ -26,51 +69,12 @@ in
 
 , # Fallback: The contents of the configuration file found at $NIXPKGS_CONFIG or
   # $HOME/.config/nixpkgs/config.nix.
-  config ? let
-      configFile = getEnv "NIXPKGS_CONFIG";
-      configFile2 = homeDir + "/.config/nixpkgs/config.nix";
-      configFile3 = homeDir + "/.nixpkgs/config.nix"; # obsolete
-    in
-      if configFile != "" && pathExists configFile then import configFile
-      else if homeDir != "" && pathExists configFile2 then import configFile2
-      else if homeDir != "" && pathExists configFile3 then import configFile3
-      else {}
+  config ? config_
 
 , # Overlays are used to extend Nixpkgs collection with additional
   # collections of packages.  These collection of packages are part of the
   # fix-point made by Nixpkgs.
-  overlays ? let
-      isDir = path: pathExists (path + "/.");
-      pathOverlays = try (toString <nixpkgs-overlays>) "";
-      homeOverlaysFile = homeDir + "/.config/nixpkgs/overlays.nix";
-      homeOverlaysDir = homeDir + "/.config/nixpkgs/overlays";
-      overlays = path:
-        # check if the path is a directory or a file
-        if isDir path then
-          # it's a directory, so the set of overlays from the directory, ordered lexicographically
-          let content = readDir path; in
-          map (n: import (path + ("/" + n)))
-            (builtins.filter (n: builtins.match ".*\\.nix" n != null || pathExists (path + ("/" + n + "/default.nix")))
-              (attrNames content))
-        else
-          # it's a file, so the result is the contents of the file itself
-          import path;
-    in
-      if pathOverlays != "" && pathExists pathOverlays then overlays pathOverlays
-      else if pathExists homeOverlaysFile && pathExists homeOverlaysDir then
-        throw ''
-          Nixpkgs overlays can be specified with ${homeOverlaysFile} or ${homeOverlaysDir}, but not both.
-          Please remove one of them and try again.
-        ''
-      else if pathExists homeOverlaysFile then
-        if isDir homeOverlaysFile then
-          throw (homeOverlaysFile + " should be a file")
-        else overlays homeOverlaysFile
-      else if pathExists homeOverlaysDir then
-        if !(isDir homeOverlaysDir) then
-          throw (homeOverlaysDir + " should be a directory")
-        else overlays homeOverlaysDir
-      else []
+  overlays ? overlays_
 
 , ...
 } @ args:
@@ -79,7 +83,7 @@ in
 # not be passed.
 assert args ? localSystem -> !(args ? system || args ? platform);
 
-import ./. (builtins.removeAttrs args [ "system" "platform" ] // {
+import ./. (removeAttrs args [ "system" "platform" ] // {
   inherit config overlays crossSystem;
   # Fallback: Assume we are building packages on the current (build, in GNU
   # Autotools parlance) system.
