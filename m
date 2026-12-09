From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/24] nixos/wezterm: init
Date: Wed, 09 Dec 2026 10:46:10 +0000
Message-ID: <599780.patch.0cded3832e79@nixpkgs.nixlore.dev>
In-Reply-To: <599780@nixpkgs.nixlore.dev>
References: <599780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599780/commits/0cded3832e79e9af3cbe38a93351032ed6205f8a
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/wezterm.nix | 45 ++++++++++++++++++++----------
 1 file changed, 30 insertions(+), 15 deletions(-)

diff --git a/nixos/modules/programs/wezterm.nix b/nixos/modules/programs/wezterm.nix
index f17f3328dfff..0694a2c68399 100644
--- a/nixos/modules/programs/wezterm.nix
+++ b/nixos/modules/programs/wezterm.nix
@@ -9,13 +9,6 @@ let
   cfg = config.programs.wezterm;
   toLua = lib.generators.toLua { };
 
-  mkIntOption =
-    description: default:
-    lib.mkOption {
-      inherit default description;
-      type = lib.types.int;
-    };
-
   mkFullScreen = ''
     wezterm.on("gui-startup", function(cmd)
       -- Spawn the initial window/tab/pane
@@ -25,12 +18,21 @@ let
   '';
 
   mkStringOption =
-    description: default:
-    lib.mkOption {
-      default = default;
-      example = "udo";
-      description = description;
+    {
+      description,
+      default,
+      example ? null,
+    }:
+    let
       type = lib.types.str;
+    in
+    lib.mkOption {
+      inherit
+        description
+        default
+        type
+        example
+        ;
     };
 
   settings = {
@@ -49,13 +51,24 @@ in
     type = lib.types.submodule {
       options = {
 
-        colorScheme = mkStringOption "the used color_scheme" "FunForrest";
+        colorScheme =
+          let
+            description = "the used color_scheme";
+            default = "FunForrest";
+          in
+          lib.mkOption { inherit description default; };
 
         enable = lib.mkEnableOption "wezterm, a GPU-accelerated cross-platform terminal emulator";
 
         package = lib.mkPackageOption pkgs "wezterm" { };
 
-        fontSize = mkIntOption "wezterms font_size" 10;
+        fontSize =
+          let
+            description = "wezterms font_size";
+            default = 10;
+            type = lib.types.number;
+          in
+          lib.mkOption { inherit type default description; };
 
         fullScreen = lib.mkEnableOption "fullscreen on startup";
 
@@ -66,7 +79,9 @@ in
             options = {
               enable = lib.mkEnableOption "Whether to enable the scroll bar.";
 
-              minHeight = mkStringOption ''Controls the minimum size of the scroll bar "thumb".'' "2cell" // {
+              minHeight = mkStringOption {
+                description = ''Controls the minimum size of the scroll bar "thumb".'';
+                default = "2cell";
                 example = "2cell";
               };
             };
