From: "Gauthier POGAM--LE MONTAGNER" <kendos.kenlen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kde5: add hack font dependency (fix #22975)
Date: Sat, 25 Feb 2017 12:33:33 +0000
Message-ID: <23169.patch.b65cc5c59ed3@nixpkgs.nixlore.dev>
In-Reply-To: <23169@nixpkgs.nixlore.dev>
References: <23169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23169/commits/b65cc5c59ed39338d764e00e13a79a953a85004a
X-GitHub-Login: GauthierPLM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/desktop-managers/kde5.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/desktop-managers/kde5.nix b/nixos/modules/services/x11/desktop-managers/kde5.nix
index 1b44b9e42c81..12408abd20ad 100644
--- a/nixos/modules/services/x11/desktop-managers/kde5.nix
+++ b/nixos/modules/services/x11/desktop-managers/kde5.nix
@@ -209,7 +209,10 @@ in
             then { GDK_PIXBUF_MODULE_FILE = "${pkgs.librsvg.out}/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache"; }
             else { });
 
-      fonts.fonts = [ (kde5.oxygen-fonts or pkgs.noto-fonts) ];
+      fonts.fonts = [
+        (kde5.oxygen-fonts or pkgs.noto-fonts)
+        pkgs.hack-font
+      ];
 
       programs.ssh.askPassword = "${kde5.ksshaskpass.out}/bin/ksshaskpass";
 
