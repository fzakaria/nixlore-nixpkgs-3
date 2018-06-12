From: "gmarmstrong" <guthrie.armstrong@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/seahorse: require gnome3.dconf
Date: Tue, 12 Jun 2018 13:23:14 +0000
Message-ID: <41887.patch.2c0ba884c20a@nixpkgs.nixlore.dev>
In-Reply-To: <41887@nixpkgs.nixlore.dev>
References: <41887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41887/commits/2c0ba884c20a2f8c6f40793e254c220871937088
X-GitHub-Login: gmarmstrong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix #41886.
---
 nixos/modules/services/desktops/gnome3/seahorse.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/desktops/gnome3/seahorse.nix b/nixos/modules/services/desktops/gnome3/seahorse.nix
index e9ad738269e4..9631157934f9 100644
--- a/nixos/modules/services/desktops/gnome3/seahorse.nix
+++ b/nixos/modules/services/desktops/gnome3/seahorse.nix
@@ -29,7 +29,7 @@ with lib;
 
   config = mkIf config.services.gnome3.seahorse.enable {
 
-    environment.systemPackages = [ pkgs.gnome3.seahorse ];
+    environment.systemPackages = [ pkgs.gnome3.seahorse pkgs.gnome3.dconf ];
 
     services.dbus.packages = [ pkgs.gnome3.seahorse ];
 
