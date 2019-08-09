From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos/gpaste: don't set sessionPath
Date: Fri, 09 Aug 2019 16:59:20 +0000
Message-ID: <66398.patch.0722e88665c5@nixpkgs.nixlore.dev>
In-Reply-To: <66398@nixpkgs.nixlore.dev>
References: <66398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66398/commits/0722e88665c58c871161453d11c22ace85ff48d8
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not needed since f63d94eba34
---
 nixos/modules/programs/gpaste.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/programs/gpaste.nix b/nixos/modules/programs/gpaste.nix
index 33d5f58bfdd4..4f6deb77e5eb 100644
--- a/nixos/modules/programs/gpaste.nix
+++ b/nixos/modules/programs/gpaste.nix
@@ -29,7 +29,6 @@ with lib;
   config = mkIf config.programs.gpaste.enable {
     environment.systemPackages = [ pkgs.gnome3.gpaste ];
     services.dbus.packages = [ pkgs.gnome3.gpaste ];
-    services.xserver.desktopManager.gnome3.sessionPath = [ pkgs.gnome3.gpaste ];
     systemd.packages = [ pkgs.gnome3.gpaste ];
   };
 }
