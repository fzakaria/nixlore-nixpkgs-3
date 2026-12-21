From: "Patrizio Bekerle" <patrizio@bekerle.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/nixbit: expose embedded terminal and system settings
Date: Mon, 21 Dec 2026 07:47:32 +0000
Message-ID: <605372.patch.8ddd2e5d48b1@nixpkgs.nixlore.dev>
In-Reply-To: <605372@nixpkgs.nixlore.dev>
References: <605372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605372/commits/8ddd2e5d48b11ff4ffa4a5141b7e92a3f583616d
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Patrizio Bekerle <patrizio@bekerle.com>
Assisted-by: OpenCode (GPT-6.2 Sol)
---
 nixos/modules/programs/nixbit.nix | 64 +++++++++++++++++++++++++++++--
 1 file changed, 60 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/programs/nixbit.nix b/nixos/modules/programs/nixbit.nix
index 23bc5273409a..cbfd2a3e7524 100644
--- a/nixos/modules/programs/nixbit.nix
+++ b/nixos/modules/programs/nixbit.nix
@@ -7,19 +7,44 @@
 
 let
   inherit (lib)
+    literalExpression
     mkEnableOption
     mkIf
     mkOption
-    mkPackageOption
     types
     ;
   cfg = config.programs.nixbit;
+
+  # QSettings treats unquoted commas as list separators and leading @ as a type marker.
+  quoteIniString =
+    value:
+    let
+      escaped = lib.replaceStrings [ "\\" "\"" "\n" "\r" "\t" ] [ "\\\\" "\\\"" "\\n" "\\r" "\\t" ] value;
+    in
+    ''"${lib.optionalString (lib.hasPrefix "@" value) "@"}${escaped}"'';
 in
 {
   options.programs.nixbit = {
     enable = mkEnableOption "Nixbit configuration";
 
-    package = mkPackageOption pkgs "nixbit" { };
+    package = mkOption {
+      type = types.package;
+      default =
+        if cfg.enableEmbeddedTerminal then pkgs.nixbit else pkgs.nixbit.override { withKwi = false; };
+      defaultText = literalExpression ''
+        if config.programs.nixbit.enableEmbeddedTerminal then
+          pkgs.nixbit
+        else
+          pkgs.nixbit.override { withKwi = false; }
+      '';
+      description = "The Nixbit package to use.";
+    };
+
+    enableEmbeddedTerminal = mkOption {
+      type = types.bool;
+      default = true;
+      description = "Whether to include the Ghostty-powered Kwi embedded terminal in the default Nixbit package.";
+    };
 
     repository = mkOption {
       type = types.str;
@@ -29,6 +54,29 @@ in
     forceAutostart = mkEnableOption "" // {
       description = "Force creation of autostart desktop entry when application starts";
     };
+
+    useNh = mkOption {
+      type = types.nullOr types.bool;
+      default = null;
+      description = ''
+        Whether to use {command}`nh` for building, switching, and booting in the
+        embedded terminal. Requires the embedded terminal and {command}`nh` on
+        the user's {env}`PATH`. When set, users cannot change this setting in
+        Nixbit. If `null`, users can choose in the application settings.
+      '';
+    };
+
+    notificationCommand = mkOption {
+      type = types.nullOr types.str;
+      default = null;
+      example = ''notify-send Nixbit "$(cat)"'';
+      description = ''
+        Shell command that receives build, switch, and boot notification text on
+        standard input. An empty string disables notifications. When set, users
+        cannot change the command in Nixbit. If `null`, users can choose the
+        command in the application settings.
+      '';
+    };
   };
 
   config = mkIf cfg.enable {
@@ -38,11 +86,19 @@ in
       etc."nixbit.conf".text =
         lib.optionalString (cfg.repository != "") ''
           [Repository]
-          Url = ${cfg.repository}
+          Url = ${quoteIniString cfg.repository}
         ''
         + ''
           [Autostart]
-          Force = ${if cfg.forceAutostart then "true" else "false"}
+          Force = ${lib.boolToString cfg.forceAutostart}
+        ''
+        + lib.optionalString (cfg.useNh != null) ''
+          [General]
+          UseNh = ${lib.boolToString cfg.useNh}
+        ''
+        + lib.optionalString (cfg.notificationCommand != null) ''
+          [Notifications]
+          Command = ${quoteIniString cfg.notificationCommand}
         '';
     };
   };
