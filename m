From: "gnidorah" <gnidorah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] actkbd module: move sound.mediaKeys options to services.actkbd.volumeControl
Date: Sun, 31 Mar 2019 06:27:51 +0000
Message-ID: <58609.patch.4cd3e6c85171@nixpkgs.nixlore.dev>
In-Reply-To: <58609@nixpkgs.nixlore.dev>
References: <58609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58609/commits/4cd3e6c85171115d6a3d10b59773d20aeac07bec
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/rename.nix                   |  2 +
 nixos/modules/services/audio/alsa.nix      | 47 ----------------------
 nixos/modules/services/hardware/actkbd.nix | 45 ++++++++++++++++++++-
 3 files changed, 46 insertions(+), 48 deletions(-)

diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
index 325f92308402..931fe9ccadf0 100644
--- a/nixos/modules/rename.nix
+++ b/nixos/modules/rename.nix
@@ -126,6 +126,8 @@ with lib;
 
     # alsa
     (mkRenamedOptionModule [ "sound" "enableMediaKeys" ] [ "sound" "mediaKeys" "enable" ])
+    (mkRenamedOptionModule [ "sound" "mediaKeys" "enable" ] [ "services" "actkbd" "volumeControl" "enable" ])
+    (mkRenamedOptionModule [ "sound" "mediaKeys" "volumeStep" ] [ "services" "actkbd" "volumeControl" "step" ])
 
     # postgrey
     (mkMergedOptionModule [ [ "services" "postgrey" "inetAddr" ] [ "services" "postgrey" "inetPort" ] ] [ "services" "postgrey" "socket" ] (config: let
diff --git a/nixos/modules/services/audio/alsa.nix b/nixos/modules/services/audio/alsa.nix
index 376aad66e236..1bd1c2734498 100644
--- a/nixos/modules/services/audio/alsa.nix
+++ b/nixos/modules/services/audio/alsa.nix
@@ -46,36 +46,6 @@ in
         '';
       };
 
-      mediaKeys = {
-
-        enable = mkOption {
-          type = types.bool;
-          default = false;
-          description = ''
-            Whether to enable volume and capture control with keyboard media keys.
-
-            You want to leave this disabled if you run a desktop environment
-            like KDE, Gnome, Xfce, etc, as those handle such things themselves.
-            You might want to enable this if you run a minimalistic desktop
-            environment or work from bare linux ttys/framebuffers.
-
-            Enabling this will turn on <option>services.actkbd</option>.
-          '';
-        };
-
-        volumeStep = mkOption {
-          type = types.string;
-          default = "1";
-          example = "1%";
-          description = ''
-            The value by which to increment/decrement volume on media keys.
-
-            See amixer(1) for allowed values.
-          '';
-        };
-
-      };
-
     };
 
   };
@@ -112,23 +82,6 @@ in
         };
       };
 
-    services.actkbd = mkIf config.sound.mediaKeys.enable {
-      enable = true;
-      bindings = [
-        # "Mute" media key
-        { keys = [ 113 ]; events = [ "key" ];       command = "${alsaUtils}/bin/amixer -q set Master toggle"; }
-
-        # "Lower Volume" media key
-        { keys = [ 114 ]; events = [ "key" "rep" ]; command = "${alsaUtils}/bin/amixer -q set Master ${config.sound.mediaKeys.volumeStep}- unmute"; }
-
-        # "Raise Volume" media key
-        { keys = [ 115 ]; events = [ "key" "rep" ]; command = "${alsaUtils}/bin/amixer -q set Master ${config.sound.mediaKeys.volumeStep}+ unmute"; }
-
-        # "Mic Mute" media key
-        { keys = [ 190 ]; events = [ "key" ];       command = "${alsaUtils}/bin/amixer -q set Capture toggle"; }
-      ];
-    };
-
   };
 
 }
diff --git a/nixos/modules/services/hardware/actkbd.nix b/nixos/modules/services/hardware/actkbd.nix
index 4168140b287a..85a3cf45e685 100644
--- a/nixos/modules/services/hardware/actkbd.nix
+++ b/nixos/modules/services/hardware/actkbd.nix
@@ -83,7 +83,7 @@ in
 
           See <command>actkbd</command> <filename>README</filename> for documentation.
 
-          The example shows a piece of what <option>sound.enableMediaKeys</option> does when enabled.
+          The example shows a piece of what <option>services.actkbd.volumeControl.enable</option> does when enabled.
         '';
       };
 
@@ -95,6 +95,34 @@ in
         '';
       };
 
+      volumeControl = {
+
+        enable = mkOption {
+          type = types.bool;
+          default = false;
+          description = ''
+            Whether to enable ALSA volume and capture control with keyboard media keys.
+
+            You want to leave this disabled if you run a desktop environment
+            like KDE, Gnome, Xfce, etc, as those handle such things themselves.
+            You might want to enable this if you run a minimalistic desktop
+            environment or work from bare linux ttys/framebuffers.
+          '';
+        };
+
+        step = mkOption {
+          type = types.string;
+          default = "1";
+          example = "1%";
+          description = ''
+            The value by which to increment/decrement volume on media keys.
+
+            See amixer(1) for allowed values.
+          '';
+        };
+
+      };
+
     };
 
   };
@@ -128,6 +156,21 @@ in
     # For testing
     environment.systemPackages = [ pkgs.actkbd ];
 
+    services.actkbd.bindings = []
+      ++ optionals cfg.volumeControl.enable [
+        # "Mute" media key
+        { keys = [ 113 ]; events = [ "key" ];       command = "${pkgs.alsaUtils}/bin/amixer -q set Master toggle"; }
+
+        # "Lower Volume" media key
+        { keys = [ 114 ]; events = [ "key" "rep" ]; command = "${pkgs.alsaUtils}/bin/amixer -q set Master ${cfg.volumeControl.step}- unmute"; }
+
+        # "Raise Volume" media key
+        { keys = [ 115 ]; events = [ "key" "rep" ]; command = "${pkgs.alsaUtils}/bin/amixer -q set Master ${cfg.volumeControl.step}+ unmute"; }
+
+        # "Mic Mute" media key
+        { keys = [ 190 ]; events = [ "key" ];       command = "${pkgs.alsaUtils}/bin/amixer -q set Capture toggle"; }
+      ];
+
   };
 
 }
