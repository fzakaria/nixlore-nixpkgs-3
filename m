From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/16] nixos/phosh: replace GNOME portal with wlroots portal
Date: Mon, 14 Dec 2026 21:29:07 +0000
Message-ID: <602501.patch.32a3aa7bcad1@nixpkgs.nixlore.dev>
In-Reply-To: <602501@nixpkgs.nixlore.dev>
References: <602501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602501/commits/32a3aa7bcad1fce0ef6dadb11585c8c1e1e3a15d
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to ${pkgs.phosh}/share/xdg-desktop-portal/phosh-portals.conf,
Phosh depends on the wlroots portal instead of the GNOME portal.

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 nixos/modules/services/desktop-managers/phosh.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/desktop-managers/phosh.nix b/nixos/modules/services/desktop-managers/phosh.nix
index 84776d0792f5..5246a8014ab6 100644
--- a/nixos/modules/services/desktop-managers/phosh.nix
+++ b/nixos/modules/services/desktop-managers/phosh.nix
@@ -225,7 +225,7 @@ in
       enable = true;
       extraPortals = [
         pkgs.xdg-desktop-portal-phosh
-        pkgs.xdg-desktop-portal-gnome
+        pkgs.xdg-desktop-portal-wlr
         pkgs.xdg-desktop-portal-gtk
       ];
       configPackages = lib.mkDefault [ pkgs.phosh ];
