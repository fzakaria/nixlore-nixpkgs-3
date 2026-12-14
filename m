From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/17] nixos/gnome: add option to override default xdg.portal.extraPortals
Date: Mon, 14 Dec 2026 21:29:07 +0000
Message-ID: <602501.patch.befbd35a93a7@nixpkgs.nixlore.dev>
In-Reply-To: <602501@nixpkgs.nixlore.dev>
References: <602501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602501/commits/befbd35a93a7437dc04fd74ec33ab0bbbabbf893
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 nixos/modules/services/desktop-managers/gnome.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/desktop-managers/gnome.nix b/nixos/modules/services/desktop-managers/gnome.nix
index 15e95b8346ef..cc03f0dc0a5d 100644
--- a/nixos/modules/services/desktop-managers/gnome.nix
+++ b/nixos/modules/services/desktop-managers/gnome.nix
@@ -181,6 +181,15 @@ in
 
       debug = mkEnableOption "pkgs.gnome-session debug messages";
 
+      portals = mkOption {
+        default = [
+          pkgs.xdg-desktop-portal-gnome
+          pkgs.xdg-desktop-portal-gtk
+        ];
+        type = types.listOf types.package;
+        description = "List of XDG Desktop Portal packages";
+      };
+
       flashback = {
         enableMetacity = mkEnableOption "the standard GNOME Flashback session with Metacity";
 
@@ -353,10 +362,7 @@ in
       xdg.icons.enable = true;
 
       xdg.portal.enable = true;
-      xdg.portal.extraPortals = [
-        pkgs.xdg-desktop-portal-gnome
-        pkgs.xdg-desktop-portal-gtk
-      ];
+      xdg.portal.extraPortals = cfg.portals;
       xdg.portal.configPackages = mkDefault [ pkgs.gnome-session ];
 
       networking.networkmanager.enable = mkDefault true;
