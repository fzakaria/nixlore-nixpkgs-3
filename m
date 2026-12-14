From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/18] nixos/gnome: add option to override default xdg.portal.extraPortals
Date: Mon, 14 Dec 2026 21:29:07 +0000
Message-ID: <602501.patch.3b3fe68d40f4@nixpkgs.nixlore.dev>
In-Reply-To: <602501@nixpkgs.nixlore.dev>
References: <602501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602501/commits/3b3fe68d40f4f94145c04fde2e42dc209e1855d7
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214212907.PKuAFPcEu35N2w6H0w6RIbyHTUdr3Uvc9a_9DoBXcvw@z>

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 .../services/desktop-managers/gnome.nix       | 20 +++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/desktop-managers/gnome.nix b/nixos/modules/services/desktop-managers/gnome.nix
index 15e95b8346ef..a01afbb81422 100644
--- a/nixos/modules/services/desktop-managers/gnome.nix
+++ b/nixos/modules/services/desktop-managers/gnome.nix
@@ -181,6 +181,21 @@ in
 
       debug = mkEnableOption "pkgs.gnome-session debug messages";
 
+      portals = mkOption {
+        default = [
+          pkgs.xdg-desktop-portal-gnome
+          pkgs.xdg-desktop-portal-gtk
+        ];
+        defaultText = literalExpression ''
+          [
+            pkgs.xdg-desktop-portal-gnome
+            pkgs.xdg-desktop-portal-gtk
+          ]
+        '';
+        type = types.listOf types.package;
+        description = "List of XDG Desktop Portal packages";
+      };
+
       flashback = {
         enableMetacity = mkEnableOption "the standard GNOME Flashback session with Metacity";
 
@@ -353,10 +368,7 @@ in
       xdg.icons.enable = true;
 
       xdg.portal.enable = true;
-      xdg.portal.extraPortals = [
-        pkgs.xdg-desktop-portal-gnome
-        pkgs.xdg-desktop-portal-gtk
-      ];
+      xdg.portal.extraPortals = cfg.portals;
       xdg.portal.configPackages = mkDefault [ pkgs.gnome-session ];
 
       networking.networkmanager.enable = mkDefault true;
