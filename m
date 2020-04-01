From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/syncthing: install desktop menu link to GUI
Date: Wed, 01 Apr 2020 12:37:57 +0000
Message-ID: <83974.patch.eb77379d87cf@nixpkgs.nixlore.dev>
In-Reply-To: <83974@nixpkgs.nixlore.dev>
References: <83974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83974/commits/eb77379d87cfd14aaec2f4917dc8d1f4fb3ddb20
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/syncthing.nix    | 13 ++++++++++++-
 pkgs/applications/networking/syncthing/default.nix |  6 ++++++
 2 files changed, 18 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
index e717d78feed5..97e8f289f5df 100644
--- a/nixos/modules/services/networking/syncthing.nix
+++ b/nixos/modules/services/networking/syncthing.nix
@@ -431,12 +431,23 @@ in {
 
   config = mkIf cfg.enable {
 
+    environment.systemPackages = lib.optional config.xdg.menus.enable
+      (pkgs.makeDesktopItem {
+        name = "net.syncthing.syncthing-gui";
+        exec = "xdg-open http://${cfg.guiAddress}";
+        icon = "syncthing";
+        comment = "Open Syncthing GUI in a web browser";
+        desktopName = "Syncthing GUI";
+        genericName = "Continuous file synchronization";
+        categories = "System;FileTransfer;Monitor;RemoteAccess";
+      }) ++ lib.optional config.xdg.icons.enable cfg.package.icons;
+
     networking.firewall = mkIf cfg.openDefaultPorts {
       allowedTCPPorts = [ 22000 ];
       allowedUDPPorts = [ 21027 ];
     };
 
-    systemd.packages = [ pkgs.syncthing ];
+    systemd.packages = [ cfg.package ];
 
     users.users = mkIf (cfg.systemService && cfg.user == defaultUser) {
       ${defaultUser} =
diff --git a/pkgs/applications/networking/syncthing/default.nix b/pkgs/applications/networking/syncthing/default.nix
index 94fec82fdf72..79e6e3a480d4 100644
--- a/pkgs/applications/networking/syncthing/default.nix
+++ b/pkgs/applications/networking/syncthing/default.nix
@@ -5,6 +5,7 @@ let
     buildGoModule rec {
       version = "1.4.2";
       name = "${stname}-${version}";
+      outputs = [ "out" "icons" ];
 
       src = fetchFromGitHub {
         owner  = "syncthing";
@@ -30,6 +31,11 @@ let
       installPhase = ''
         runHook preInstall
         install -Dm755 ${target} $out/bin/${target}
+
+        for res in 32 64 128 256; do
+          install -Dm644 "assets/logo-$res.png" \
+            "$icons/share/icons/hicolor/"$res"x"$res"/apps/syncthing.png"
+        done
         runHook postInstall
       '';
 
