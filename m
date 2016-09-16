From: "Tuomas Tynkkynen" <tuomas@tuxera.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] gnome2.gnome_panel: Fix build
Date: Fri, 16 Sep 2016 22:33:16 +0000
Message-ID: <18679.patch.3c878fb9caeb@nixpkgs.nixlore.dev>
In-Reply-To: <18679@nixpkgs.nixlore.dev>
References: <18679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18679/commits/3c878fb9caeb03b59d3e4ad0f30708eff2196074
X-GitHub-Login: mikefaille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8f023eb129f16a35970e8536df99188c43ca6d6d)
---
 pkgs/desktops/gnome-2/desktop/gnome-panel/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/gnome-2/desktop/gnome-panel/default.nix b/pkgs/desktops/gnome-2/desktop/gnome-panel/default.nix
index a126cd53432e..1732b81f0704 100644
--- a/pkgs/desktops/gnome-2/desktop/gnome-panel/default.nix
+++ b/pkgs/desktops/gnome-2/desktop/gnome-panel/default.nix
@@ -22,5 +22,5 @@ stdenv.mkDerivation {
 
   configureFlags = [ "--disable-scrollkeeper" "--disable-introspection"/*not useful AFAIK*/ ];
 
-  NIX_CFLAGS_COMPILE="-I${GConf}/include/gconf/2";
+  NIX_CFLAGS_COMPILE="-I${GConf.dev}/include/gconf/2";
 }
