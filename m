From: "Nicolas Petton" <nicolas@petton.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stumpwm: load gtk themes
Date: Mon, 02 May 2016 08:44:27 +0000
Message-ID: <15156.patch.d40dbb037e0d@nixpkgs.nixlore.dev>
In-Reply-To: <15156@nixpkgs.nixlore.dev>
References: <15156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15156/commits/d40dbb037e0d20424c2f6fc7e89d8119ca02d36e
X-GitHub-Login: NicolasPetton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/window-managers/stumpwm.nix      | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/window-managers/stumpwm.nix b/nixos/modules/services/x11/window-managers/stumpwm.nix
index 3d3f2e0028c0..a8d9624de9c1 100644
--- a/nixos/modules/services/x11/window-managers/stumpwm.nix
+++ b/nixos/modules/services/x11/window-managers/stumpwm.nix
@@ -15,10 +15,23 @@ in
     services.xserver.windowManager.session = singleton {
       name = "stumpwm";
       start = ''
+        # Set GTK_DATA_PREFIX so that GTK+ can find the themes
+        export GTK_DATA_PREFIX=${config.system.path}
+        # find theme engines
+        export GTK_PATH=${config.system.path}/lib/gtk-3.0:${config.system.path}/lib/gtk-2.0
+        # find the cursor themes
+        export XCURSOR_PATH = ~/.icons:${config.system.path}/share/icons
+
         ${pkgs.stumpwm}/bin/stumpwm &
         waitPID=$!
       '';
     };
-    environment.systemPackages = [ pkgs.stumpwm ];
+
+    environment.systemPackages = [
+      pkgs.stumpwm
+      pkgs.gtk # To get GTK+'s themes.
+    ];
+
+    environment.pathsToLink = [ "/share/icons" "/share/themes" ];
   };
 }
