From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] nixos/dux-calendar: remove quickshell
Date: Fri, 18 Dec 2026 12:37:06 +0000
Message-ID: <604193.patch.ce47ab2e6411@nixpkgs.nixlore.dev>
In-Reply-To: <604193@nixpkgs.nixlore.dev>
References: <604193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604193/commits/ce47ab2e6411237c63cc19abfc1ab8901a990fe3
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218123706.-klkusQLuuXXWIPWJTddcbbLMBj-6BaA_EBGM-3xhL8@z>

---
 nixos/modules/programs/dux-calendar.nix | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/programs/dux-calendar.nix b/nixos/modules/programs/dux-calendar.nix
index 6f309798491b..a3b0feca147a 100644
--- a/nixos/modules/programs/dux-calendar.nix
+++ b/nixos/modules/programs/dux-calendar.nix
@@ -9,15 +9,20 @@ let
   cfg = config.programs.dux-calendar;
 in
 {
+  imports = [
+    (lib.mkRemovedOptionModule [
+      "programs"
+      "dux-calendar"
+      "quickshell"
+      "package"
+    ] "Dux Calendar now uses dux-qt-runtime, which is included with the package.")
+  ];
+
   options.programs.dux-calendar = {
     enable = lib.mkEnableOption "Dux Calendar, a standalone calendar application";
 
     package = lib.mkPackageOption pkgs "dux-calendar" { };
 
-    quickshell.package = lib.mkPackageOption pkgs "quickshell" {
-      extraDescription = "The Quickshell package used to run the calendar interface.";
-    };
-
     systemd = {
       enable = lib.mkEnableOption "starting Dux Calendar with the graphical session";
 
@@ -37,16 +42,12 @@ in
   };
 
   config = lib.mkIf cfg.enable {
-    environment.systemPackages = [
-      cfg.package
-      cfg.quickshell.package
-    ];
+    environment.systemPackages = [ cfg.package ];
 
     systemd.packages = lib.mkIf cfg.systemd.enable [ cfg.package ];
     systemd.user.services.dcal = lib.mkIf cfg.systemd.enable {
       wantedBy = [ cfg.systemd.target ];
       restartIfChanged = cfg.systemd.restartIfChanged;
-      path = [ cfg.quickshell.package ];
     };
   };
 
