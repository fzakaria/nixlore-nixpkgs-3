From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] nixos/coolercontrol: add package, gui.enable and gui.package options
Date: Sat, 21 Nov 2026 12:32:42 +0000
Message-ID: <591265.patch.07ee152c6301@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/07ee152c63014e48949a0ad8931a08adb7755791
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121123242.aHbSHCiaeqi4XIlp1deXSPKzcM_cdIWNRdS8HPS7fHQ@z>

Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/modules/programs/coolercontrol.nix | 20 +++++++++++++-------
 nixos/tests/coolercontrol.nix            |  5 +++++
 2 files changed, 18 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/programs/coolercontrol.nix b/nixos/modules/programs/coolercontrol.nix
index 0e4ab27aaa5b..93f13e3f9b43 100644
--- a/nixos/modules/programs/coolercontrol.nix
+++ b/nixos/modules/programs/coolercontrol.nix
@@ -13,7 +13,17 @@ in
   ##### interface
   options = {
     programs.coolercontrol = {
-      enable = lib.mkEnableOption "CoolerControl GUI & its background services";
+      enable = lib.mkEnableOption "CoolerControl, a monitoring and control service for cooling devices";
+
+      package = lib.mkPackageOption pkgs "coolercontrold" { };
+
+      gui = {
+        enable = lib.mkEnableOption "the CoolerControl desktop app" // {
+          default = true;
+        };
+
+        package = lib.mkPackageOption pkgs "coolercontrol-gui" { };
+      };
 
       plugins.enable = lib.mkEnableOption ''
         support for CoolerControl service plugins.
@@ -36,14 +46,10 @@ in
     lib.mkMerge [
       # Common
       {
-        environment.systemPackages = [
-          pkgs.coolercontrol-gui
-        ];
+        environment.systemPackages = lib.mkIf cfg.gui.enable [ cfg.gui.package ];
 
         systemd = {
-          packages = [
-            pkgs.coolercontrold
-          ];
+          packages = [ cfg.package ];
 
           # https://github.com/NixOS/nixpkgs/issues/81138
           services = {
diff --git a/nixos/tests/coolercontrol.nix b/nixos/tests/coolercontrol.nix
index 80b7332e95f6..d77251443880 100644
--- a/nixos/tests/coolercontrol.nix
+++ b/nixos/tests/coolercontrol.nix
@@ -25,6 +25,7 @@ in
     plugins = {
       programs.coolercontrol = {
         enable = true;
+        gui.enable = false;
         plugins.enable = true;
       };
     };
@@ -57,6 +58,10 @@ in
         plugins.wait_until_succeeds("systemctl is-active cc-plugin-test.service", timeout=60)
         plugins.succeed("pgrep --uid cc-plugin-user --full 'sleep infinity'")
 
+    with subtest("Desktop app can be left out"):
+        machine.succeed("type -P coolercontrol")
+        plugins.fail("type -P coolercontrol")
+
     machine.log(machine.execute("systemd-analyze security coolercontrold.service --no-pager")[1])
   '';
 
