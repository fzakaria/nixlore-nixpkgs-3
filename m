From: "Jan Fooken" <dev@janvhs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] nixos/gdm: allow gnome-initial-setup to run
Date: Fri, 30 Oct 2026 19:09:12 +0000
Message-ID: <581083.patch.4d935c540dd6@nixpkgs.nixlore.dev>
In-Reply-To: <581083@nixpkgs.nixlore.dev>
References: <581083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581083/commits/4d935c540dd6edc2cddc5970a4471aba9d2d36ff
X-GitHub-Login: janvhs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The stamp file prevented gnome-initial-setup from executing.  The user
should disable the gnome-initial-setup service, if they want to prevent it
from executing.  Removing this stamp allows users to use GNOME Initial
Setup for user and system provisioning.  This change is gated behind
a system version check, so it is invisible for users with existing systems
without normal users.
---
 nixos/modules/services/display-managers/gdm.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/display-managers/gdm.nix b/nixos/modules/services/display-managers/gdm.nix
index 8d1b901a2427..442d022cb79b 100644
--- a/nixos/modules/services/display-managers/gdm.nix
+++ b/nixos/modules/services/display-managers/gdm.nix
@@ -263,10 +263,16 @@ in
           ]) greeterUsers
         )
       )
-      ++ lib.optionals config.services.gnome.gnome-initial-setup.enable [
-        # Create stamp file for gnome-initial-setup to prevent it starting in GDM.
-        "f /run/gdm/gdm.ran-initial-setup 0711 gdm gdm - yes"
-      ];
+      ++
+        lib.optionals
+          (
+            config.services.gnome.gnome-initial-setup.enable
+            && lib.versionOlder config.system.stateVersion "27.05"
+          )
+          [
+            # Create stamp file for gnome-initial-setup to prevent it starting in GDM.
+            "f /run/gdm/gdm.ran-initial-setup 0711 gdm gdm - yes"
+          ];
 
     # Otherwise GDM will not be able to start correctly and display Wayland sessions
     systemd.packages = [
