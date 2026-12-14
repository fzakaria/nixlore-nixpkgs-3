From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/20] nixos/phosh: replace GNOME portal with wlroots portal
Date: Mon, 14 Dec 2026 21:29:06 +0000
Message-ID: <602501.patch.c346b13b8575@nixpkgs.nixlore.dev>
In-Reply-To: <602501@nixpkgs.nixlore.dev>
References: <602501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602501/commits/c346b13b85755d6b5c7f7208980f9bd9958b6534
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214212906.jrYwVIDlp2PkJid74DAh_QAEWUSgPdKk-oI1DfCo1AY@z>

According to ${pkgs.phosh}/share/xdg-desktop-portal/phosh-portals.conf,
Phosh prefers the wlroots portal instead of the GNOME portal.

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
