From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] nixos/dux-greeter: remove quickshell
Date: Fri, 18 Dec 2026 12:37:02 +0000
Message-ID: <604193.patch.edd726ff762d@nixpkgs.nixlore.dev>
In-Reply-To: <604193@nixpkgs.nixlore.dev>
References: <604193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604193/commits/edd726ff762dcf46523c5039c47f726a6e79ad7a
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218123702.1UFhI50q88hoTHtT3fX2kdOJ1UQZ-SOEA8VVKLZDnAc@z>

---
 .../services/display-managers/dux-greeter.nix | 27 +++++--------------
 1 file changed, 7 insertions(+), 20 deletions(-)

diff --git a/nixos/modules/services/display-managers/dux-greeter.nix b/nixos/modules/services/display-managers/dux-greeter.nix
index bf0d4dc2fb16..ae68a47e99b5 100644
--- a/nixos/modules/services/display-managers/dux-greeter.nix
+++ b/nixos/modules/services/display-managers/dux-greeter.nix
@@ -19,7 +19,6 @@ let
     ;
 
   cfg = config.services.displayManager.dux-greeter;
-  cfgShell = config.programs.dux-shell;
   cfgAutoLogin = config.services.displayManager.autoLogin;
   sessionData = config.services.displayManager.sessionData;
 
@@ -42,7 +41,6 @@ let
   greeterScript = pkgs.writeShellScriptBin "dms-greeter-start" ''
     export PATH=$PATH:${
       makeBinPath [
-        cfg.quickshell.package
         compositorPkg
         pkgs.glib # provides gdbus, used by the fprintd hardware probe and portal reads
       ]
@@ -115,6 +113,13 @@ let
 in
 {
   imports = [
+    (lib.mkRemovedOptionModule [
+      "services"
+      "displayManager"
+      "dux-greeter"
+      "quickshell"
+      "package"
+    ] "Dux Greeter now uses dux-qt-runtime, which is included with the package.")
     (lib.mkRenamedOptionModule
       [ "services" "displayManager" "dms-greeter" ]
       [ "services" "displayManager" "dux-greeter" ]
@@ -222,24 +227,6 @@ in
       '';
     };
 
-    quickshell = {
-      package = mkOption {
-        type = types.package;
-        default = if cfgShell.enable then cfgShell.quickshell.package else pkgs.quickshell;
-        defaultText = literalExpression ''
-          if config.programs.dux-shell.enable
-          then config.programs.dux-shell.quickshell.package
-          else pkgs.quickshell;
-        '';
-        description = ''
-          The Quickshell package to use for the greeter.
-
-          Defaults to the quickshell package from `programs.dux-shell` if it is enabled,
-          otherwise defaults to `pkgs.quickshell`.
-        '';
-      };
-    };
-
     logs = {
       save = mkEnableOption "saving logs from Dux Greeter to a file";
 
