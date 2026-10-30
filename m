From: "Jan Fooken" <dev@janvhs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] nixos/gnome-initial-setup: remove invalid non-template systemd unit
Date: Fri, 30 Oct 2026 19:09:15 +0000
Message-ID: <581083.patch.9b7e5c7e530c@nixpkgs.nixlore.dev>
In-Reply-To: <581083@nixpkgs.nixlore.dev>
References: <581083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581083/commits/9b7e5c7e530cf7e023672cf31b5789735f4b2bea
X-GitHub-Login: janvhs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GNOME Initial Setup is launched by GDM and GNOME Session via instantiation
of GNOME Session's gnome-session@.target template unit.  The
gnome-initial-setup package is included in systemd.packages, so its own
drop-in file is added to systemd's lookup path.  Defining a non-template
gnome-session@gnome-initial-setup unit breaks this lookup, because the
non-template unit now shadows the upstream template unit, causing it to no
be instantiated and therefore never sourcing the drop-in file.
---
 nixos/modules/services/desktops/gnome/gnome-initial-setup.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/nixos/modules/services/desktops/gnome/gnome-initial-setup.nix b/nixos/modules/services/desktops/gnome/gnome-initial-setup.nix
index 8cfcde8cd8f4..9dd0b9b631c3 100644
--- a/nixos/modules/services/desktops/gnome/gnome-initial-setup.nix
+++ b/nixos/modules/services/desktops/gnome/gnome-initial-setup.nix
@@ -84,10 +84,6 @@ in
       "gnome-initial-setup-copy-worker.service"
     ];
 
-    systemd.user.targets."gnome-session@gnome-initial-setup".wants = [
-      "gnome-initial-setup.service"
-    ];
-
     programs.dconf.profiles.gnome-initial-setup.databases = [
       "${pkgs.gnome-initial-setup}/share/gnome-initial-setup/initial-setup-dconf-defaults"
     ];
