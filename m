From: "Timothy DeHerrera" <tim.deh@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] alsa: import 'mediaKeys' to work with pulseaudio
Date: Thu, 22 Aug 2019 02:11:45 +0000
Message-ID: <67227.patch.abf5c8f1b2ce@nixpkgs.nixlore.dev>
In-Reply-To: <67227@nixpkgs.nixlore.dev>
References: <67227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67227/commits/abf5c8f1b2ce34ef40eaa1f5b647e0fa9a90f460
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves https://github.com/NixOS/nixpkgs/issues/66854

Media keys are audio server agnostic and 'just work'

* declare new keybinds for pulseaudio using pamixer
* set new keybinds if pulseaudio is enabled otherwise use original binds
---
 nixos/modules/services/audio/alsa.nix | 102 ++++++++++++++++++++------
 1 file changed, 78 insertions(+), 24 deletions(-)

diff --git a/nixos/modules/services/audio/alsa.nix b/nixos/modules/services/audio/alsa.nix
index f632644af09e..69c11df26821 100644
--- a/nixos/modules/services/audio/alsa.nix
+++ b/nixos/modules/services/audio/alsa.nix
@@ -4,10 +4,36 @@
 with lib;
 
 let
-
-  inherit (pkgs) alsaUtils;
-
-  pulseaudioEnabled = config.hardware.pulseaudio.enable;
+  inherit (pkgs) alsaUtils pulseaudio;
+
+  cfg = config.sound;
+  pulseCfg = config.hardware.pulseaudio;
+  pulseaudioEnabled = pulseCfg.enable;
+
+  volumeCmds =
+    let
+      inherit (cfg.mediaKeys) volumeStep;
+      amixer = "${alsaUtils}/bin/amixer";
+      pactl = "${pulseaudio}/bin/pactl";
+    in
+      {
+        pulseVolume =
+          {
+            up = "${pactl} set-sink-volume @DEFAULT_SINK@ +${volumeStep}";
+            down = "${pactl} set-sink-volume @DEFAULT_SINK@ -${volumeStep}";
+            mute = "${pactl} set-sink-mute @DEFAULT_SINK@ toggle";
+            micMute = "${pactl} set-source-mute @DEFAULT_SOURCE@ toggle";
+            userService = true;
+          };
+        alsaVolume =
+          {
+            up = "${amixer} -q set Master ${volumeStep}%+ unmute";
+            down = "${amixer} -q set Master ${volumeStep}%- unmute";
+            mute = "${amixer} -q set Master toggle";
+            micMute = "${amixer} -q set Capture toggle";
+            userService = false;
+          };
+      };
 
 in
 
@@ -83,13 +109,14 @@ in
 
   ###### implementation
 
-  config = mkIf config.sound.enable {
+  config = mkIf cfg.enable {
 
     environment.systemPackages = [ alsaUtils ];
 
-    environment.etc = mkIf (!pulseaudioEnabled && config.sound.extraConfig != "")
+    environment.etc = mkIf (!pulseaudioEnabled && cfg.extraConfig != "")
       [
-        { source = pkgs.writeText "asound.conf" config.sound.extraConfig;
+        {
+          source = pkgs.writeText "asound.conf" cfg.extraConfig;
           target = "asound.conf";
         }
       ];
@@ -97,10 +124,11 @@ in
     # ALSA provides a udev rule for restoring volume settings.
     services.udev.packages = [ alsaUtils ];
 
-    boot.kernelModules = optional config.sound.enableOSSEmulation "snd_pcm_oss";
+    boot.kernelModules = optional cfg.enableOSSEmulation "snd_pcm_oss";
 
     systemd.services.alsa-store =
-      { description = "Store Sound Card State";
+      {
+        description = "Store Sound Card State";
         wantedBy = [ "multi-user.target" ];
         unitConfig.RequiresMountsFor = "/var/lib/alsa";
         unitConfig.ConditionVirtualization = "!systemd-nspawn";
@@ -112,23 +140,49 @@ in
         };
       };
 
-    services.actkbd = mkIf config.sound.mediaKeys.enable {
+    services.actkbd = mkIf cfg.mediaKeys.enable {
       enable = true;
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
+      bindings =
+        let
+          volume =
+            if pulseaudioEnabled
+            then volumeCmds.pulseVolume
+            else volumeCmds.alsaVolume;
+        in
+          [
+            # "Mute" media key
+            {
+              userMode = volume.userService;
+              keys = [ 113 ];
+              events = [ "key" ];
+              command = "${volume.mute}";
+            }
+
+            # "Mic Mute" media key
+            {
+              userMode = volume.userService;
+              keys = [ 190 ];
+              events = [ "key" ];
+              command = "${volume.micMute}";
+            }
+
+            # "Lower Volume" media key
+            {
+              userMode = volume.userService;
+              keys = [ 114 ];
+              events = [ "key" "rep" ];
+              command = "${volume.down}";
+            }
+
+            # "Raise Volume" media key
+            {
+              userMode = volume.userService;
+              keys = [ 115 ];
+              events = [ "key" "rep" ];
+              command = "${volume.up}";
+            }
+          ];
     };
-
   };
 
 }
