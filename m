From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] nixos/dux-shell: remove quickshell
Date: Fri, 18 Dec 2026 12:36:59 +0000
Message-ID: <604193.patch.9bfad37f3e01@nixpkgs.nixlore.dev>
In-Reply-To: <604193@nixpkgs.nixlore.dev>
References: <604193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604193/commits/9bfad37f3e01cc93b6d5564ddc533f8cfdd179e5
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218123659.U8Sr2BTCts7SL7Ty4-y49XHca9NmEu7J1C6XxGFqOPY@z>

---
 nixos/modules/programs/wayland/dux-shell.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/programs/wayland/dux-shell.nix b/nixos/modules/programs/wayland/dux-shell.nix
index 639677631354..6b1f42242cea 100644
--- a/nixos/modules/programs/wayland/dux-shell.nix
+++ b/nixos/modules/programs/wayland/dux-shell.nix
@@ -30,6 +30,13 @@ in
 {
   imports = [
     (lib.mkRenamedOptionModule [ "programs" "dms-shell" ] [ "programs" "dux-shell" ])
+    (lib.mkRemovedOptionModule (
+      path
+      ++ [
+        "quickshell"
+        "package"
+      ]
+    ) "Dux Shell now uses dux-qt-runtime, which is included with the package.")
     (lib.mkRemovedOptionModule (path ++ [ "enableBrightnessControl" ]) builtInRemovedMsg)
     (lib.mkRemovedOptionModule (path ++ [ "enableColorPicker" ]) builtInRemovedMsg)
     (lib.mkRemovedOptionModule (
@@ -95,10 +102,6 @@ in
       };
     };
 
-    quickshell = {
-      package = mkPackageOption pkgs "quickshell" { };
-    };
-
     plugins = mkOption {
       type = types.attrsOf (
         types.submodule {
@@ -147,7 +150,6 @@ in
 
     environment.systemPackages = utils.removePackagesByName [
       cfg.package
-      cfg.quickshell.package
       pkgs.matugen
       pkgs.cava
     ] cfg.excludePackages;
