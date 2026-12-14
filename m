From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/18] nixos/phosh: replace GNOME portal with wlroots portal
Date: Mon, 14 Dec 2026 21:29:08 +0000
Message-ID: <602501.patch.daf925fc9c61@nixpkgs.nixlore.dev>
In-Reply-To: <602501@nixpkgs.nixlore.dev>
References: <602501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602501/commits/daf925fc9c61d20399095fc34882d94be90702cd
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214212908.sKN-rURIyoVlUiAByFguOfOw-OPtXu-QxCaQro0zDAo@z>

According to ${pkgs.phosh}/share/xdg-desktop-portal/phosh-portals.conf,
Phosh depends on the wlroots portal instead of the GNOME portal.

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 nixos/modules/services/desktop-managers/phosh.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/desktop-managers/phosh.nix b/nixos/modules/services/desktop-managers/phosh.nix
index 84776d0792f5..c21eab9979c7 100644
--- a/nixos/modules/services/desktop-managers/phosh.nix
+++ b/nixos/modules/services/desktop-managers/phosh.nix
@@ -221,11 +221,13 @@ in
       };
     };
 
+    # Disable portals enabled by services.gnome.core-os-services
+    services.desktopManager.gnome.portals = [ ];
     xdg.portal = {
       enable = true;
       extraPortals = [
         pkgs.xdg-desktop-portal-phosh
-        pkgs.xdg-desktop-portal-gnome
+        pkgs.xdg-desktop-portal-wlr
         pkgs.xdg-desktop-portal-gtk
       ];
       configPackages = lib.mkDefault [ pkgs.phosh ];
