From: "Jan Fooken" <dev@janvhs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] nixos/gdm: make GNOME Initial Setup's session findable by GDM
Date: Fri, 30 Oct 2026 19:09:16 +0000
Message-ID: <581083.patch.20606d2d4b62@nixpkgs.nixlore.dev>
In-Reply-To: <581083@nixpkgs.nixlore.dev>
References: <581083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581083/commits/20606d2d4b623760fc4d24931e03113f86314e45
X-GitHub-Login: janvhs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By adding pkgs.gnome-initial-setup to
services.displayManager.gdm.extraPackages, the data directory of GNOME
Initial Setup is added to GDM's system data directory search path.  This
allows GDM to find the GNOME Session definition that GNOME Initial Setup
provides.  Without this, GDM is not able to start GNOME Initial Setup and
the setup dialog will not appear.
---
 nixos/modules/services/desktops/gnome/gnome-initial-setup.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/desktops/gnome/gnome-initial-setup.nix b/nixos/modules/services/desktops/gnome/gnome-initial-setup.nix
index 9dd0b9b631c3..c105b2d2d491 100644
--- a/nixos/modules/services/desktops/gnome/gnome-initial-setup.nix
+++ b/nixos/modules/services/desktops/gnome/gnome-initial-setup.nix
@@ -72,6 +72,10 @@ in
     ]
     ++ lib.optional (lib.versionOlder config.system.stateVersion "20.03") createGisStampFilesAutostart;
 
+    services.displayManager.gdm.extraPackages = [
+      pkgs.gnome-initial-setup
+    ];
+
     systemd.packages = [
       pkgs.gnome-initial-setup
     ];
