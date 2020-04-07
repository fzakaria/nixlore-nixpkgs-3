From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gnome-remote-desktop: enable pipewire
Date: Tue, 07 Apr 2020 22:47:57 +0000
Message-ID: <84675.patch.d8d51e795b22@nixpkgs.nixlore.dev>
In-Reply-To: <84675@nixpkgs.nixlore.dev>
References: <84675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84675/commits/d8d51e795b22d189b1cbc1440d6e921601b8fd4e
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need the pipewire service to actually use this.
Tested with g-c-c Sharing.
---
 nixos/modules/services/desktops/gnome3/gnome-remote-desktop.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/desktops/gnome3/gnome-remote-desktop.nix b/nixos/modules/services/desktops/gnome3/gnome-remote-desktop.nix
index 4fbf726e724c..164a0a44f8c8 100644
--- a/nixos/modules/services/desktops/gnome3/gnome-remote-desktop.nix
+++ b/nixos/modules/services/desktops/gnome3/gnome-remote-desktop.nix
@@ -17,6 +17,8 @@ with lib;
 
   ###### implementation
   config = mkIf config.services.gnome3.gnome-remote-desktop.enable {
+    services.pipewire.enable = true;
+
     systemd.packages = [ pkgs.gnome3.gnome-remote-desktop ];
   };
 }
