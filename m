From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [18.09] X-Server fails to start since latest update
Date: Sun, 10 Mar 2019 11:19:47 +0000
Message-ID: <56904.c471278847@nixpkgs.nixlore.dev>
In-Reply-To: <56904@nixpkgs.nixlore.dev>
References: <56904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56904#issuecomment-471278847
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, now the fun beginns:

I tried the following:

1. Updating the channel (to 37694c8cc0)
2. `git checkout` the configuration from the last update that worked
3. build the system
4. reboot
5. works

Damn.

Now here's my config diff from "works" to "doesn't work" (excluding some private stuff):

```
$ git diff HEAD..master  --name-only
nixos/lucy.nix
nixos/pkgs/desktopPackages.nix
nixos/programs/utils.nix
nixos/services/x-noautostart.nix
nixos/services/x.nix
nixos/terry.nix
vdirsyncer/config

$ git diff HEAD..master -- nixos/
[ excluded because different machine: /nixos/lucy.nix ]
diff --git a/nixos/pkgs/desktopPackages.nix b/nixos/pkgs/desktopPackages.nix
index c3af2c8..39e02b8 100644
--- a/nixos/pkgs/desktopPackages.nix
+++ b/nixos/pkgs/desktopPackages.nix
@@ -15,9 +15,6 @@ let
     ((utils pkgs).optimizeForThisHost (muttWithoutThings pkgs)
     );
 
-  xfce4term = pkgs:
-    (utils pkgs).optimizeForThisHost pkgs.xfce4-12.xfce4terminal;
-
 in
 pkgs: [
   pkgs.acpi
@@ -59,35 +56,6 @@ pkgs: [
   pkgs.youtube-dl
   pkgs.zathura
 
-  # Packages for desktop env
-  #pkgs.xfce4-12.xinitrc
-  pkgs.arc-icon-theme
-  pkgs.arc-theme
-  pkgs.adapta-gtk-theme
-  pkgs.papirus-icon-theme
-  pkgs.xfce.xfce4_xkb_plugin
-  pkgs.xfce4-12.gtk-xfce-engine
-  pkgs.xfce4-12.xfce4-sensors-plugin
-  pkgs.xfce4-12.xfce4_appfinder
-  pkgs.xfce4-12.xfce4_genmon_plugin
-  pkgs.xfce4-12.xfce4_battery_plugin
-  pkgs.xfce4-12.xfce4_datetime_plugin
-  pkgs.xfce4-12.xfce4_mpc_plugin
-  pkgs.xfce4-12.xfce4_mailwatch_plugin
-  pkgs.xfce4-12.xfce4_timer_plugin
-  pkgs.xfce4-12.xfce4_power_manager
-  pkgs.xfce4-12.xfce4icontheme
-  pkgs.xfce4-12.xfce4mixer
-  pkgs.xfce4-12.xfce4notifyd
-  pkgs.xfce4-12.xfce4panel
-  pkgs.xfce4-12.xfce4session
-  pkgs.xfce4-12.xfce4settings
-  (xfce4term pkgs)
-  pkgs.xfce4-12.xfce4volumed
-  pkgs.xfce4-12.xfconf
-  pkgs.xfce4-12.xfdesktop
-  pkgs.xfce4-12.xfwm4
-
   pkgs.plymouth
 
   # Finance packages
diff --git a/nixos/programs/utils.nix b/nixos/programs/utils.nix
deleted file mode 100644
index e76fb7a..0000000
--- a/nixos/programs/utils.nix
+++ /dev/null
@@ -1,16 +0,0 @@
-{
-  makei3config = { alacrittyConfigFilePath, i3Config }:
-    (builtins.toFile "i3.conf" ''
-      ${i3Config}
-
-      # start a terminal
-      bindsym Mod4+Return exec xterm -bg grey10 -fg grey90
-
-      # start a terminal in floating mode
-      bindsym Mod4+Shift+Return exec xterm -bg grey10 -fg grey90 -geometry 80x24 -class "floating_term" -name "floating_term"
-      for_window [class="floating_term"] floating toggle
-
-      exec xterm -bg grey10 -fg grey90
-    '');
-
-}
[ excluded because not in configuration: /nixos/services/x-noautostart.nix ]
diff --git a/nixos/services/x.nix b/nixos/services/x.nix
index 1b5cd32..b335e14 100644
--- a/nixos/services/x.nix
+++ b/nixos/services/x.nix
@@ -1,7 +1,4 @@
-{ pkgs
-, i3Config
-, ...
-}:
+{ pkgs, configDir, ...  }:
 
 {
   autorun    = true;
@@ -21,6 +18,6 @@
 
   windowManager.i3 = {
     enable = true;
-    configFile = i3Config;
+    configFile = "${configDir}/i3/config";
   };
 }
diff --git a/nixos/terry.nix b/nixos/terry.nix
index 888d83e..3102c6b 100644
--- a/nixos/terry.nix
+++ b/nixos/terry.nix
@@ -23,16 +23,6 @@ let
     sidebar
   ];
 
-  # Funny shit here: We generate a custom alacritty config per hostName
-  #
-  # That config is then used in the i3Config for the bindings for starting
-  # terminals
-  #
-  # And that config is then used in the x-server service configuration for i3
-  alacrittyConfig = import ./programs/alacritty.nix { textsize = "7.0"; };
-
-  defaulti3Config = (builtins.readFile ../i3/config);
-
   utils = import "${configDir}/programs/utils.nix";
 in
 
@@ -71,12 +61,9 @@ in
   boot.initrd.luks.cryptoModules = [ "aes" "sha256" "sha1" "cbc" ];
 
   services.xserver = (import "${configDir}/services/x.nix" {
-      pkgs = pkgs;
-      i3Config = (utils.makei3config {
-        i3Config = defaulti3Config;
-        alacrittyConfigFilePath = alacrittyConfig;
-      });
-    });
+    pkgs = pkgs;
+    configDir = configDir;
+  });
 
   networking = {
 
@@ -98,7 +85,6 @@ in
     CONFIG_DIR  = "/home/m/config";
     HOST_COLOR  = ''\e[1;30m'';
     EDITOR      = "vim";
-    TERMINAL    = "xfce4-terminal";
   };
 
   # Program configuration
```


So from what I see (and maybe I'm missing something, but I looked really hard several times) I do _not_ see anything that could cause the _xserver_ to crash on startup. I removed some xfce packages from my configuration, removed some utility functions, removed alacritty-config-building and removed an environment variable. Nothing that could cause an xserver to crash, right?

---

Either way, this seems _not_ to be a kernel bug (thank god!), so please @NeQuissimus remove the kernel label.
