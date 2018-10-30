From: "Michishige Kaito" <me@mkaito.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] display-manager: allow executable
Date: Tue, 30 Oct 2018 22:23:55 +0000
Message-ID: <49492.patch.05ad5137ee2a@nixpkgs.nixlore.dev>
In-Reply-To: <49492@nixpkgs.nixlore.dev>
References: <49492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49492/commits/05ad5137ee2a8848da67d4b67d1dcc66b3a57bba
X-GitHub-Login: mkaito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If ~/.background-image is executable, run it to set background image.

Useful when using something like Nitrogen
---
 nixos/modules/services/x11/desktop-managers/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/desktop-managers/default.nix b/nixos/modules/services/x11/desktop-managers/default.nix
index cce35aa28ba8..09a9ffda87ab 100644
--- a/nixos/modules/services/x11/desktop-managers/default.nix
+++ b/nixos/modules/services/x11/desktop-managers/default.nix
@@ -73,7 +73,9 @@ in
             manage = "desktop";
             start = d.start
             + optionalString (needBGCond d) ''
-              if [ -e $HOME/.background-image ]; then
+              if [ -x $HOME/.background-image ]; then
+                $HOME/.background-image
+              elif [ -r $HOME/.background-image ]; then
                 ${pkgs.feh}/bin/feh --bg-${cfg.wallpaper.mode} ${optionalString cfg.wallpaper.combineScreens "--no-xinerama"} $HOME/.background-image
               else
                 # Use a solid black background as fallback
