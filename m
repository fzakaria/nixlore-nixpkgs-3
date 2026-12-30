From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sway-unwrapped.writeSway: init
Date: Wed, 30 Dec 2026 21:54:21 +0000
Message-ID: <609588.patch.d8d3b569d386@nixpkgs.nixlore.dev>
In-Reply-To: <609588@nixpkgs.nixlore.dev>
References: <609588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609588/commits/d8d3b569d3867fc0001a2463597e31b984301442
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/sway-unwrapped/config         | 194 +++++
 pkgs/by-name/sw/sway-unwrapped/package.nix    |  21 +-
 .../sw/sway-unwrapped/sway-write-test.nix     | 723 ++++++++++++++++++
 pkgs/by-name/sw/sway-unwrapped/writer.nix     | 271 +++++++
 4 files changed, 1207 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/sw/sway-unwrapped/config
 create mode 100644 pkgs/by-name/sw/sway-unwrapped/sway-write-test.nix
 create mode 100644 pkgs/by-name/sw/sway-unwrapped/writer.nix

diff --git a/pkgs/by-name/sw/sway-unwrapped/config b/pkgs/by-name/sw/sway-unwrapped/config
new file mode 100644
index 000000000000..848804713b3b
--- /dev/null
+++ b/pkgs/by-name/sw/sway-unwrapped/config
@@ -0,0 +1,194 @@
+set $mod Mod4
+set $left h
+set $down j
+set $up k
+set $right l
+set $term wezterm
+set $menu wmenu-run
+
+# Schrift (größer/lesbarer für Tabs & Titelleisten)
+font pango:JetBrainsMono Nerd Font, Font Awesome 7 Free Solid 11
+
+# Hintergrund (optional anpassen oder weglassen, falls kein Bild vorhanden)
+output eDP-1 bg #1e1e2e solid_color
+
+# Background Wallpaper
+output DP-1 bg ~/Pictures/faehrtenleser.png fill
+output eDP-1 bg ~/Pictures/Calypso.jpg fill
+output eDP-1 allow_tearing yes
+
+# Idle & Lock (mit installierten Paketen swayidle + swaylock)
+#exec swayidle -w \
+#         timeout 300 'swaylock -f -c 000000' \
+#         timeout 600 'swaymsg "output * power off"' resume 'swaymsg "output * power on"' \
+#         before-sleep 'swaylock -f -c 000000'
+
+# Eingabegeräte
+input type:touchpad {
+    dwt enabled
+    tap enabled
+    natural_scroll enabled
+    middle_emulation enabled
+}
+
+input type:keyboard {
+    xkb_layout "eu"
+    repeat_delay 300
+    repeat_rate 30
+}
+
+input type:touch {
+    map_to_output eDP-1
+}
+
+input "10248:4117:FTS3528:00_2808:1015" {
+    map_to_output eDP-1
+}
+
+
+# Start the on-screen keyboard hidden; the touch watcher shows it on TOUCH_DOWN.
+exec_always sh -c 'pkill -x wvkbd-mobintl 2>/dev/null; exec wvkbd-mobintl --hidden -L 300'
+exec_always sh -c 'pkill -x libinput 2>/dev/null; exec wvkbd-touch'
+# Move each new window to the next empty workspace (one app per workspace).
+exec_always next-empty-workspace
+# Manual toggle (useful for non-touch input).
+bindsym --no-repeat $mod+F12 exec pkill -SIGRTMIN -x wvkbd-mobintl
+
+# Basis-Shortcuts
+bindsym $mod+Return exec $term
+bindsym $mod+Shift+q kill
+bindsym $mod+d exec $menu
+floating_modifier $mod normal
+bindsym $mod+Shift+c reload
+bindsym $mod+Shift+e exec swaynag -t warning -m 'Exit sway?' -B 'Yes, exit sway' 'swaymsg exit'
+
+# ============================================================
+# Steam Deck: Jump back to Gamescope-Session (Gaming Mode)
+# ============================================================
+# Manual switch (Steam button). Starts gamescope on TTY1; the systemd
+# conflict stops sway-tty.service (and thus this Sway session) automatically.
+# NOTE: On Steam Deck lizard mode the Steam button emits Super_L (same keysym
+# as Mod4). Binding it alone conflicts with $mod combos; --release mitigates
+# but may still trigger after mod shortcuts. Use `wev` to confirm the keysym.
+bindsym F13 exec systemctl start --no-block gamescope-tty.service
+
+# Auto-prompt when a Steam game window appears (XWayland / Proton).
+for_window [class="^steam_app_.*"] exec swaynag -t warning \
+    -m 'Steam-Spiel erkannt – zur Gamescope-Session wechseln?' \
+    -B 'Ja, wechseln' 'systemctl start --no-block gamescope-tty.service'
+
+for_window [app_id="org.wezfurlong.wezterm"] border none
+
+# Fokus & Verschieben
+bindsym $mod+Left focus left
+bindsym $mod+Down focus down
+bindsym $mod+Up focus up
+bindsym $mod+Right focus right
+
+bindsym $mod+Shift+Left move left
+bindsym $mod+Shift+Down move down
+bindsym $mod+Shift+Up move up
+bindsym $mod+Shift+Right move right
+
+# Workspaces
+bindsym $mod+1 workspace number 1
+bindsym $mod+2 workspace number 2
+bindsym $mod+3 workspace number 3
+bindsym $mod+4 workspace number 4
+bindsym $mod+5 workspace number 5
+bindsym $mod+6 workspace number 6
+bindsym $mod+7 workspace number 7
+bindsym $mod+8 workspace number 8
+bindsym $mod+9 workspace number 9
+bindsym $mod+0 workspace number 10
+
+bindsym $mod+Shift+1 move container to workspace number 1
+bindsym $mod+Shift+2 move container to workspace number 2
+bindsym $mod+Shift+3 move container to workspace number 3
+bindsym $mod+Shift+4 move container to workspace number 4
+bindsym $mod+Shift+5 move container to workspace number 5
+bindsym $mod+Shift+6 move container to workspace number 6
+bindsym $mod+Shift+7 move container to workspace number 7
+bindsym $mod+Shift+8 move container to workspace number 8
+bindsym $mod+Shift+9 move container to workspace number 9
+bindsym $mod+Shift+0 move container to workspace number 10
+
+# Layout
+bindsym $mod+b splith
+bindsym $mod+v splitv
+bindsym $mod+s layout stacking
+bindsym $mod+w layout tabbed
+bindsym $mod+e layout toggle split
+bindsym $mod+f fullscreen
+bindsym $mod+Shift+space floating toggle
+bindsym $mod+space focus mode_toggle
+bindsym $mod+a focus parent
+
+# Resize
+mode "resize" {
+    bindsym $left resize shrink width 10px
+    bindsym $down resize grow height 10px
+    bindsym $up resize shrink height 10px
+    bindsym $right resize grow width 10px
+    bindsym Left resize shrink width 10px
+    bindsym Down resize grow height 10px
+    bindsym Up resize shrink height 10px
+    bindsym Right resize grow width 10px
+    bindsym Return mode "default"
+    bindsym Escape mode "default"
+}
+bindsym $mod+r mode "resize"
+
+# Audio, Helligkeit, Screenshot
+bindsym --locked XF86AudioMute exec wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle
+bindsym --locked XF86AudioLowerVolume exec wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-
+bindsym --locked XF86AudioRaiseVolume exec wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+
+bindsym --locked XF86AudioMicMute exec wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle
+
+bindsym --locked XF86AudioPlay exec playerctl play-pause
+bindsym --locked XF86AudioPause exec playerctl play-pause
+bindsym --locked XF86AudioPrev exec playerctl previous
+bindsym --locked XF86AudioNext exec playerctl next
+bindsym --locked XF86AudioStop exec playerctl stop
+
+bindsym --locked XF86MonBrightnessDown exec brightnessctl set 5%-
+bindsym --locked XF86MonBrightnessUp exec brightnessctl set 5%+
+
+bindsym Print exec grim ~/Pictures/grim-$(date +%Y%m%d-%H%M%S).png
+
+# Fenster & Tabs (größere, schönere Titelleisten)
+default_border pixel 2
+default_floating_border pixel 2
+smart_borders on
+smart_gaps on
+gaps inner 6
+gaps outer 2
+titlebar_padding 10 6
+title_align center
+
+# Farben (Catppuccin Mocha-ish, passend zum Hintergrund)
+# class                 border  bground text    indicator child_border
+client.focused #89b4fa #313244 #cdd6f4 #89b4fa #89b4fa
+client.focused_inactive #45475a #1e1e2e #bac2de #45475a #45475a
+client.unfocused #313244 #1e1e2e #6c7086 #313244 #313244
+client.urgent #f38ba8 #f38ba8 #1e1e2e #f38ba8 #f38ba8
+client.placeholder #1e1e2e #1e1e2e #cdd6f4 #1e1e2e #313244
+
+# Statusleiste
+bar {
+    position top
+    height 28
+    status_command sway-status
+    separator_symbol " "
+    font pango:JetBrainsMono Nerd Font, Font Awesome 7 Free Solid 10
+    colors {
+        statusline #cdd6f4
+        background #1e1e2ee6
+        separator #585b70
+        focused_workspace #89b4fa #89b4fa #1e1e2e
+        active_workspace #45475a #45475a #cdd6f4
+        inactive_workspace #1e1e2e #1e1e2e #a6adc8
+        urgent_workspace #f38ba8 #f38ba8 #1e1e2e
+        binding_mode #f9e2af #f9e2af #1e1e2e
+    }
+}
diff --git a/pkgs/by-name/sw/sway-unwrapped/package.nix b/pkgs/by-name/sw/sway-unwrapped/package.nix
index 2a863ad278c4..8467f4cdfa45 100644
--- a/pkgs/by-name/sw/sway-unwrapped/package.nix
+++ b/pkgs/by-name/sw/sway-unwrapped/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  callPackage,
   fetchFromGitHub,
   replaceVars,
   fetchpatch2,
@@ -26,6 +27,7 @@
   libdrm,
   evdev-proto,
   nixosTests,
+  runCommand,
   # Used by the NixOS module:
   isNixOS ? false,
   enableXWayland ? true,
@@ -33,6 +35,7 @@
   systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
   systemdLibs,
   trayEnabled ? systemdSupport,
+  withWerror ? false,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -129,10 +132,24 @@ stdenv.mkDerivation (finalAttrs: {
     [
       (mesonOption "sd-bus-provider" sd-bus-provider)
       (mesonEnable "tray" finalAttrs.trayEnabled)
-      (mesonBool "werror" false)
+      (mesonBool "werror" withWerror)
     ];
 
-  passthru.tests.basic = nixosTests.sway;
+  passthru =
+    let
+      writeSway = (callPackage ./writer.nix { }).writeSway;
+    in
+    {
+      inherit writeSway;
+
+      tests = {
+        basic = nixosTests.sway;
+        writer = runCommand "sway-write-test" { } ''
+          diff -u ${./config} ${writeSway "sway-config" (import ./sway-write-test.nix)}
+          touch $out
+        '';
+      };
+    };
 
   meta = {
     description = "I3-compatible tiling Wayland compositor";
diff --git a/pkgs/by-name/sw/sway-unwrapped/sway-write-test.nix b/pkgs/by-name/sw/sway-unwrapped/sway-write-test.nix
new file mode 100644
index 000000000000..4e06d8fee8b0
--- /dev/null
+++ b/pkgs/by-name/sw/sway-unwrapped/sway-write-test.nix
@@ -0,0 +1,723 @@
+# Sway configuration expressed as structured Nix data.
+# Rendered by write-sway.nix; the test checks it matches ./config exactly.
+[
+  {
+    set = {
+      name = "mod";
+      value = "Mod4";
+    };
+  }
+  {
+    set = {
+      name = "left";
+      value = "h";
+    };
+  }
+  {
+    set = {
+      name = "down";
+      value = "j";
+    };
+  }
+  {
+    set = {
+      name = "up";
+      value = "k";
+    };
+  }
+  {
+    set = {
+      name = "right";
+      value = "l";
+    };
+  }
+  {
+    set = {
+      name = "term";
+      value = "wezterm";
+    };
+  }
+  {
+    set = {
+      name = "menu";
+      value = "wmenu-run";
+    };
+  }
+  ""
+  "# Schrift (größer/lesbarer für Tabs & Titelleisten)"
+  { font = "pango:JetBrainsMono Nerd Font, Font Awesome 7 Free Solid 11"; }
+  ""
+  "# Hintergrund (optional anpassen oder weglassen, falls kein Bild vorhanden)"
+  {
+    output = {
+      name = "eDP-1";
+      bg = {
+        color = "#1e1e2e";
+        solid = true;
+      };
+    };
+  }
+  ""
+  "# Background Wallpaper"
+  {
+    output = {
+      name = "DP-1";
+      bg = {
+        image = "~/Pictures/faehrtenleser.png";
+        mode = "fill";
+      };
+    };
+  }
+  {
+    output = {
+      name = "eDP-1";
+      bg = {
+        image = "~/Pictures/Calypso.jpg";
+        mode = "fill";
+      };
+    };
+  }
+  {
+    output = {
+      name = "eDP-1";
+      allow_tearing = true;
+    };
+  }
+  ""
+  "# Idle & Lock (mit installierten Paketen swayidle + swaylock)"
+  "#exec swayidle -w \\"
+  "#         timeout 300 'swaylock -f -c 000000' \\"
+  "#         timeout 600 'swaymsg \"output * power off\"' resume 'swaymsg \"output * power on\"' \\"
+  "#         before-sleep 'swaylock -f -c 000000'"
+  ""
+  "# Eingabegeräte"
+  {
+    input = {
+      criteria = "type:touchpad";
+      settings = [
+        { dwt = "enabled"; }
+        { tap = "enabled"; }
+        { natural_scroll = "enabled"; }
+        { middle_emulation = "enabled"; }
+      ];
+    };
+  }
+  ""
+  {
+    input = {
+      criteria = "type:keyboard";
+      settings = [
+        { xkb_layout = ''"eu"''; }
+        { repeat_delay = "300"; }
+        { repeat_rate = "30"; }
+      ];
+    };
+  }
+  ""
+  {
+    input = {
+      criteria = "type:touch";
+      settings = [
+        { map_to_output = "eDP-1"; }
+      ];
+    };
+  }
+  ""
+  {
+    input = {
+      criteria = ''"10248:4117:FTS3528:00_2808:1015"'';
+      settings = [
+        { map_to_output = "eDP-1"; }
+      ];
+    };
+  }
+  ""
+  ""
+  "# Start the on-screen keyboard hidden; the touch watcher shows it on TOUCH_DOWN."
+  { exec_always = "sh -c 'pkill -x wvkbd-mobintl 2>/dev/null; exec wvkbd-mobintl --hidden -L 300'"; }
+  { exec_always = "sh -c 'pkill -x libinput 2>/dev/null; exec wvkbd-touch'"; }
+  "# Move each new window to the next empty workspace (one app per workspace)."
+  { exec_always = "next-empty-workspace"; }
+  "# Manual toggle (useful for non-touch input)."
+  {
+    bindsym = {
+      flags = [ "--no-repeat" ];
+      combo = "$mod+F12";
+      command = "exec pkill -SIGRTMIN -x wvkbd-mobintl";
+    };
+  }
+  ""
+  "# Basis-Shortcuts"
+  {
+    bindsym = {
+      combo = "$mod+Return";
+      command = "exec $term";
+    };
+  }
+  {
+    bindsym = {
+      combo = "$mod+Shift+q";
+      command = "kill";
+    };
+  }
+  {
+    bindsym = {
+      combo = "$mod+d";
+      command = "exec $menu";
+    };
+  }
+  {
+    floating_modifier = {
+      modifier = "$mod";
+      mode = "normal";
+    };
+  }
+  {
+    bindsym = {
+      combo = "$mod+Shift+c";
+      command = "reload";
+    };
+  }
+  {
+    bindsym = {
+      combo = "$mod+Shift+e";
+      command = "exec swaynag -t warning -m 'Exit sway?' -B 'Yes, exit sway' 'swaymsg exit'";
+    };
+  }
+  ""
+  "# ============================================================"
+  "# Steam Deck: Jump back to Gamescope-Session (Gaming Mode)"
+  "# ============================================================"
+  "# Manual switch (Steam button). Starts gamescope on TTY1; the systemd"
+  "# conflict stops sway-tty.service (and thus this Sway session) automatically."
+  "# NOTE: On Steam Deck lizard mode the Steam button emits Super_L (same keysym"
+  "# as Mod4). Binding it alone conflicts with $mod combos; --release mitigates"
+  "# but may still trigger after mod shortcuts. Use `wev` to confirm the keysym."
+  {
+    bindsym = {
+      combo = "F13";
+      command = "exec systemctl start --no-block gamescope-tty.service";
+    };
+  }
+  ""
+  "# Auto-prompt when a Steam game window appears (XWayland / Proton)."
+  {
+    for_window = {
+      criteria = ''[class="^steam_app_.*"]'';
+      command = "exec swaynag -t warning \\\n    -m 'Steam-Spiel erkannt – zur Gamescope-Session wechseln?' \\\n    -B 'Ja, wechseln' 'systemctl start --no-block gamescope-tty.service'";
+    };
+  }
+  ""
+  {
+    for_window = {
+      criteria = ''[app_id="org.wezfurlong.wezterm"]'';
+      command = "border none";
+    };
+  }
+  ""
+  "# Fokus & Verschieben"
+  {
+    bindsym = {
+      combo = "$mod+Left";
+      command = "focus left";
+    };
+  }
+  {
+    bindsym = {
+      combo = "$mod+Down";
+      command = "focus down";
+    };
+  }
+  {
+    bindsym = {
+      combo = "$mod+Up";
+      command = "focus up";
+    };
+  }
+  {
+    bindsym = {
+      combo = "$mod+Right";
+      command = "focus right";
+    };
+  }
+  ""
+  {
+    bindsym = {
+      combo = "$mod+Shift+Left";
+      command = "move left";
+    };
+  }
+  {
+    bindsym = {
+      combo = "$mod+Shift+Down";
+      command = "move down";
+    };
+  }
+  {
+    bindsym = {
+      combo = "$mod+Shift+Up";
+      command = "move up";
+    };
+  }
+  {
+    bindsym = {
+      combo = "$mod+Shift+Right";
+      command = "move right";
+    };
+  }
+  ""
+  "# Workspaces"
+  {
+    bindsym = {
+      combo = "$mod+1";
+      command = "workspace number 1";
+    };
+  }
+  {
+    bindsym = {
+      combo = "$mod+2";
+      command = "workspace number 2";
+    };
+  }
+  {
+    bindsym = {
+      combo = "$mod+3";
+      command = "workspace number 3";
+    };
+  }
+  {
+    bindsym = {
+      combo = "$mod+4";
+      command = "workspace number 4";
+    };
+  }
+  {
+    bindsym = {
+      combo = "$mod+5";
+      command = "workspace number 5";
+    };
+  }
+  {
+    bindsym = {
+      combo = "$mod+6";
+      command = "workspace number 6";
+    };
+  }
+  {
+    bindsym = {
+      combo = "$mod+7";
+      command = "workspace number 7";
+    };
+  }
+  {
+    bindsym = {
+      combo = "$mod+8";
+      command = "workspace number 8";
+    };
+  }
+  {
+    bindsym = {
+      combo = "$mod+9";
+      command = "workspace number 9";
+    };
+  }
+  {
+    bindsym = {
+      combo = "$mod+0";
+      command = "workspace number 10";
+    };
+  }
+  ""
+  {
+    bindsym = {
+      combo = "$mod+Shift+1";
+      command = "move container to workspace number 1";
+    };
+  }
+  {
+    bindsym = {
+      combo = "$mod+Shift+2";
+      command = "move container to workspace number 2";
+    };
+  }
+  {
+    bindsym = {
+      combo = "$mod+Shift+3";
+      command = "move container to workspace number 3";
+    };
+  }
+  {
+    bindsym = {
+      combo = "$mod+Shift+4";
+      command = "move container to workspace number 4";
+    };
+  }
+  {
+    bindsym = {
+      combo = "$mod+Shift+5";
+      command = "move container to workspace number 5";
+    };
+  }
+  {
+    bindsym = {
+      combo = "$mod+Shift+6";
+      command = "move container to workspace number 6";
+    };
+  }
+  {
+    bindsym = {
+      combo = "$mod+Shift+7";
+      command = "move container to workspace number 7";
+    };
+  }
+  {
+    bindsym = {
+      combo = "$mod+Shift+8";
+      command = "move container to workspace number 8";
+    };
+  }
+  {
+    bindsym = {
+      combo = "$mod+Shift+9";
+      command = "move container to workspace number 9";
+    };
+  }
+  {
+    bindsym = {
+      combo = "$mod+Shift+0";
+      command = "move container to workspace number 10";
+    };
+  }
+  ""
+  "# Layout"
+  {
+    bindsym = {
+      combo = "$mod+b";
+      command = "splith";
+    };
+  }
+  {
+    bindsym = {
+      combo = "$mod+v";
+      command = "splitv";
+    };
+  }
+  {
+    bindsym = {
+      combo = "$mod+s";
+      command = "layout stacking";
+    };
+  }
+  {
+    bindsym = {
+      combo = "$mod+w";
+      command = "layout tabbed";
+    };
+  }
+  {
+    bindsym = {
+      combo = "$mod+e";
+      command = "layout toggle split";
+    };
+  }
+  {
+    bindsym = {
+      combo = "$mod+f";
+      command = "fullscreen";
+    };
+  }
+  {
+    bindsym = {
+      combo = "$mod+Shift+space";
+      command = "floating toggle";
+    };
+  }
+  {
+    bindsym = {
+      combo = "$mod+space";
+      command = "focus mode_toggle";
+    };
+  }
+  {
+    bindsym = {
+      combo = "$mod+a";
+      command = "focus parent";
+    };
+  }
+  ""
+  "# Resize"
+  {
+    mode = {
+      name = "resize";
+      body = [
+        {
+          bindsym = {
+            combo = "$left";
+            command = "resize shrink width 10px";
+          };
+        }
+        {
+          bindsym = {
+            combo = "$down";
+            command = "resize grow height 10px";
+          };
+        }
+        {
+          bindsym = {
+            combo = "$up";
+            command = "resize shrink height 10px";
+          };
+        }
+        {
+          bindsym = {
+            combo = "$right";
+            command = "resize grow width 10px";
+          };
+        }
+        {
+          bindsym = {
+            combo = "Left";
+            command = "resize shrink width 10px";
+          };
+        }
+        {
+          bindsym = {
+            combo = "Down";
+            command = "resize grow height 10px";
+          };
+        }
+        {
+          bindsym = {
+            combo = "Up";
+            command = "resize shrink height 10px";
+          };
+        }
+        {
+          bindsym = {
+            combo = "Right";
+            command = "resize grow width 10px";
+          };
+        }
+        {
+          bindsym = {
+            combo = "Return";
+            command = ''mode "default"'';
+          };
+        }
+        {
+          bindsym = {
+            combo = "Escape";
+            command = ''mode "default"'';
+          };
+        }
+      ];
+    };
+  }
+  {
+    bindsym = {
+      combo = "$mod+r";
+      command = ''mode "resize"'';
+    };
+  }
+  ""
+  "# Audio, Helligkeit, Screenshot"
+  {
+    bindsym = {
+      flags = [ "--locked" ];
+      combo = "XF86AudioMute";
+      command = "exec wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle";
+    };
+  }
+  {
+    bindsym = {
+      flags = [ "--locked" ];
+      combo = "XF86AudioLowerVolume";
+      command = "exec wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-";
+    };
+  }
+  {
+    bindsym = {
+      flags = [ "--locked" ];
+      combo = "XF86AudioRaiseVolume";
+      command = "exec wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+";
+    };
+  }
+  {
+    bindsym = {
+      flags = [ "--locked" ];
+      combo = "XF86AudioMicMute";
+      command = "exec wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle";
+    };
+  }
+  ""
+  {
+    bindsym = {
+      flags = [ "--locked" ];
+      combo = "XF86AudioPlay";
+      command = "exec playerctl play-pause";
+    };
+  }
+  {
+    bindsym = {
+      flags = [ "--locked" ];
+      combo = "XF86AudioPause";
+      command = "exec playerctl play-pause";
+    };
+  }
+  {
+    bindsym = {
+      flags = [ "--locked" ];
+      combo = "XF86AudioPrev";
+      command = "exec playerctl previous";
+    };
+  }
+  {
+    bindsym = {
+      flags = [ "--locked" ];
+      combo = "XF86AudioNext";
+      command = "exec playerctl next";
+    };
+  }
+  {
+    bindsym = {
+      flags = [ "--locked" ];
+      combo = "XF86AudioStop";
+      command = "exec playerctl stop";
+    };
+  }
+  ""
+  {
+    bindsym = {
+      flags = [ "--locked" ];
+      combo = "XF86MonBrightnessDown";
+      command = "exec brightnessctl set 5%-";
+    };
+  }
+  {
+    bindsym = {
+      flags = [ "--locked" ];
+      combo = "XF86MonBrightnessUp";
+      command = "exec brightnessctl set 5%+";
+    };
+  }
+  ""
+  {
+    bindsym = {
+      combo = "Print";
+      command = "exec grim ~/Pictures/grim-$(date +%Y%m%d-%H%M%S).png";
+    };
+  }
+  ""
+  "# Fenster & Tabs (größere, schönere Titelleisten)"
+  { default_border = "pixel 2"; }
+  { default_floating_border = "pixel 2"; }
+  { smart_borders = "on"; }
+  { smart_gaps = "on"; }
+  { gaps = "inner 6"; }
+  { gaps = "outer 2"; }
+  { titlebar_padding = "10 6"; }
+  { title_align = "center"; }
+  ""
+  "# Farben (Catppuccin Mocha-ish, passend zum Hintergrund)"
+  "# class                 border  bground text    indicator child_border"
+  {
+    "client.focused" = {
+      border = "#89b4fa";
+      background = "#313244";
+      text = "#cdd6f4";
+      indicator = "#89b4fa";
+      child_border = "#89b4fa";
+    };
+  }
+  {
+    "client.focused_inactive" = {
+      border = "#45475a";
+      background = "#1e1e2e";
+      text = "#bac2de";
+      indicator = "#45475a";
+      child_border = "#45475a";
+    };
+  }
+  {
+    "client.unfocused" = {
+      border = "#313244";
+      background = "#1e1e2e";
+      text = "#6c7086";
+      indicator = "#313244";
+      child_border = "#313244";
+    };
+  }
+  {
+    "client.urgent" = {
+      border = "#f38ba8";
+      background = "#f38ba8";
+      text = "#1e1e2e";
+      indicator = "#f38ba8";
+      child_border = "#f38ba8";
+    };
+  }
+  {
+    "client.placeholder" = {
+      border = "#1e1e2e";
+      background = "#1e1e2e";
+      text = "#cdd6f4";
+      indicator = "#1e1e2e";
+      child_border = "#313244";
+    };
+  }
+  ""
+  "# Statusleiste"
+  {
+    bar = {
+      body = [
+        { position = "top"; }
+        { height = "28"; }
+        { status_command = "sway-status"; }
+        { separator_symbol = ''" "''; }
+        { font = "pango:JetBrainsMono Nerd Font, Font Awesome 7 Free Solid 10"; }
+        {
+          colors = [
+            { statusline = "#cdd6f4"; }
+            { background = "#1e1e2ee6"; }
+            { separator = "#585b70"; }
+            {
+              focused_workspace = {
+                border = "#89b4fa";
+                background = "#89b4fa";
+                text = "#1e1e2e";
+              };
+            }
+            {
+              active_workspace = {
+                border = "#45475a";
+                background = "#45475a";
+                text = "#cdd6f4";
+              };
+            }
+            {
+              inactive_workspace = {
+                border = "#1e1e2e";
+                background = "#1e1e2e";
+                text = "#a6adc8";
+              };
+            }
+            {
+              urgent_workspace = {
+                border = "#f38ba8";
+                background = "#f38ba8";
+                text = "#1e1e2e";
+              };
+            }
+            {
+              binding_mode = {
+                border = "#f9e2af";
+                background = "#f9e2af";
+                text = "#1e1e2e";
+              };
+            }
+          ];
+        }
+      ];
+    };
+  }
+]
diff --git a/pkgs/by-name/sw/sway-unwrapped/writer.nix b/pkgs/by-name/sw/sway-unwrapped/writer.nix
new file mode 100644
index 000000000000..d87887be496b
--- /dev/null
+++ b/pkgs/by-name/sw/sway-unwrapped/writer.nix
@@ -0,0 +1,271 @@
+{ pkgs }:
+/**
+  Nix-ified Sway config writer.
+
+   Usage:
+     writeSway "sway-config" [
+       { set = { name = "mod"; value = "Mod4"; }; }
+       { font = "pango:JetBrainsMono Nerd Font, Font Awesome 7 Free Solid 11"; }
+       { output = { name = "eDP-1"; bg = { color = "#1e1e2e"; solid = true; }; }; }
+       { input = { criteria = "type:touchpad"; settings = [ { dwt = "enabled"; } ]; }; }
+       { bindsym = { combo = "$mod+Return"; command = "exec $term"; }; }
+       { bar = { body = [ { position = "top"; } ]; }; }
+       "" # blank line
+       "# comment"
+     ]
+
+   Top-level entries are declarative attrsets (one key per directive) or raw strings.
+   Under the hood, each directive is rendered by a dedicated *Config helper.
+*/
+let
+  isAttrs = v: builtins.isAttrs v;
+  isList = v: builtins.isList v;
+  has = a: k: isAttrs a && builtins.hasAttr k a;
+
+  boolWord = v: if v then "yes" else "no";
+
+  renderScalar =
+    v:
+    if builtins.isBool v then
+      boolWord v
+    else if builtins.isInt v || builtins.isFloat v then
+      builtins.toString v
+    else
+      builtins.toString v;
+
+  # --- Helper methods: each generates the Sway config string for one directive ---
+
+  setSym =
+    { name, value }:
+    let
+      var = if builtins.substring 0 1 name == "$" then name else "\$${name}";
+    in
+    "set ${var} ${value}";
+
+  fontConfig = font: "font ${font}";
+
+  simpleConfig = name: value: "${name} ${renderScalar value}";
+
+  outputSubcommand =
+    name: value:
+    if name == "bg" || name == "background" then
+      if has value "solid" && value.solid then
+        "${name} ${value.color} solid_color"
+      else if has value "solid_color" then
+        "${name} ${value.solid_color} solid_color"
+      else if has value "image" then
+        "${name} ${value.image} ${value.mode}${
+          if has value "fallback_color" then " ${value.fallback_color}" else ""
+        }"
+      else if has value "color" then
+        "${name} ${value.color}${if has value "mode" then " ${value.mode}" else ""}"
+      else
+        throw "writeSway.output: bg/background needs image+mode or color+solid"
+    else if name == "mode" || name == "resolution" || name == "res" then
+      if isAttrs value then
+        let
+          custom = if has value "custom" && value.custom then "--custom " else "";
+          rate = if has value "rate" then "@${toString value.rate}Hz" else "";
+        in
+        "${name} ${custom}${toString value.width}x${toString value.height}${rate}"
+      else
+        "${name} ${toString value}"
+    else if name == "position" || name == "pos" then
+      if isAttrs value then
+        "${name} ${toString value.x} ${toString value.y}"
+      else
+        "${name} ${toString value}"
+    else if builtins.isBool value then
+      "${name} ${boolWord value}"
+    else
+      "${name} ${toString value}";
+
+  outputConfig =
+    spec:
+    if !(has spec "name") then
+      throw "writeSway.output: requires 'name'"
+    else
+      let
+        subKeys = builtins.filter (k: k != "name") (builtins.attrNames spec);
+      in
+      builtins.concatStringsSep "\n" (
+        map (k: "output ${spec.name} ${outputSubcommand k spec.${k}}") subKeys
+      );
+
+  inputSettingsConfig =
+    indent: settings:
+    if isList settings then
+      builtins.concatStringsSep "\n" (
+        map (
+          s:
+          if builtins.isString s then
+            s
+          else
+            let
+              k = builtins.head (builtins.attrNames s);
+              v = s.${k};
+            in
+            "${indent}${k} ${renderScalar v}"
+        ) settings
+      )
+    else
+      builtins.concatStringsSep "\n" (
+        map (k: "${indent}${k} ${renderScalar settings.${k}}") (builtins.attrNames settings)
+      );
+
+  inputConfig =
+    indent: spec:
+    if !(has spec "criteria") then
+      throw "writeSway.input: requires 'criteria'"
+    else if !(has spec "settings") then
+      throw "writeSway.input: requires 'settings'"
+    else
+      "input ${spec.criteria} {\n${inputSettingsConfig "    ${indent}" spec.settings}\n${indent}}";
+
+  bindsymConfig =
+    key: spec:
+    if builtins.isString spec then
+      "${key} ${spec}"
+    else
+      let
+        flags = if has spec "flags" then (builtins.concatStringsSep " " spec.flags) + " " else "";
+      in
+      "${key} ${flags}${spec.combo} ${spec.command}";
+
+  execConfig =
+    key: spec: if builtins.isString spec then "${key} ${spec}" else "${key} ${spec.command}";
+
+  floatingModifierConfig =
+    spec:
+    if builtins.isString spec then
+      "floating_modifier ${spec}"
+    else
+      "floating_modifier ${spec.modifier or spec.mod} ${spec.mode or "normal"}";
+
+  forWindowConfig =
+    spec:
+    if builtins.isString spec then
+      "for_window ${spec}"
+    else
+      "for_window ${spec.criteria} ${spec.command}";
+
+  modeConfig =
+    indent: spec:
+    let
+      pango = if has spec "pango_markup" && spec.pango_markup then "--pango_markup " else "";
+      inner = renderEntries "    ${indent}" spec.body;
+    in
+    ''mode ${pango}"${spec.name}" {'' + "\n${inner}\n${indent}}";
+
+  barConfig =
+    indent: spec:
+    let
+      idPart = if has spec "id" then " ${spec.id}" else "";
+      inner = renderEntries "    ${indent}" (spec.body or spec.settings);
+    in
+    "bar${idPart} {\n${inner}\n${indent}}";
+
+  colorsConfig = indent: entries: "colors {\n${renderEntries "    ${indent}" entries}\n${indent}}";
+
+  clientConfig =
+    key: spec:
+    if builtins.isString spec then
+      "${key} ${spec}"
+    else
+      "${key} ${spec.border} ${spec.background} ${spec.text} ${spec.indicator} ${spec.child_border}";
+
+  workspaceColorConfig = key: spec: "${key} ${spec.border} ${spec.background} ${spec.text}";
+
+  # --- Renderer/dispatcher: turns a Nix-ified entry into a Sway config string ---
+
+  renderEntry =
+    indent: entry:
+    if builtins.isString entry then
+      entry
+    else if isAttrs entry then
+      let
+        keys = builtins.attrNames entry;
+      in
+      if builtins.length keys != 1 then
+        throw "writeSway: each directive attrset must have exactly one key, got: ${builtins.toJSON keys}"
+      else
+        let
+          key = builtins.head keys;
+          value = entry.${key};
+        in
+        if key == "set" then
+          "${indent}${setSym value}"
+        else if key == "font" then
+          "${indent}${fontConfig value}"
+        else if key == "output" then
+          # outputConfig may return multiple lines (one per subcommand)
+          let
+            rendered = outputConfig value;
+          in
+          if indent == "" then
+            rendered
+          else
+            builtins.concatStringsSep "\n" (
+              map (l: "${indent}${l}") (builtins.filter builtins.isString (builtins.split "\n" rendered))
+            )
+        else if key == "input" then
+          "${indent}${inputConfig indent value}"
+        else if key == "bindsym" || key == "bindcode" then
+          "${indent}${bindsymConfig key value}"
+        else if key == "exec" || key == "exec_always" then
+          "${indent}${execConfig key value}"
+        else if key == "floating_modifier" then
+          "${indent}${floatingModifierConfig value}"
+        else if key == "for_window" then
+          "${indent}${forWindowConfig value}"
+        else if key == "mode" then
+          "${indent}${modeConfig indent value}"
+        else if key == "bar" then
+          if isList value then
+            "${indent}bar {\n${renderEntries "    ${indent}" value}\n${indent}}"
+          else
+            "${indent}${barConfig indent value}"
+        else if key == "colors" && isList value then
+          "${indent}${colorsConfig indent value}"
+        else if builtins.match "client\\..*" key != null then
+          "${indent}${clientConfig key value}"
+        else if
+          isAttrs value
+          && (has value "border" && has value "background" && has value "text")
+          && !(has value "indicator")
+        then
+          "${indent}${workspaceColorConfig key value}"
+        else if isAttrs value && (has value "border" && has value "background" && has value "text") then
+          "${indent}${clientConfig key value}"
+        else if isList value then
+          "${indent}${key} {\n${renderEntries "    ${indent}" value}\n${indent}}"
+        else if isAttrs value && has value "body" then
+          let
+            header =
+              if has value "name" then
+                ''${key} "${value.name}"''
+              else if has value "criteria" then
+                "${key} ${value.criteria}"
+              else
+                key;
+          in
+          "${indent}${header} {\n${renderEntries "    ${indent}" value.body}\n${indent}}"
+        else if isAttrs value then
+          throw "writeSway: unsupported structured value for '${key}' with keys: ${builtins.toJSON (builtins.attrNames value)}"
+        else
+          "${indent}${simpleConfig key value}"
+    else
+      throw "writeSway: entry must be a string or attrset, got: ${builtins.typeOf entry}";
+
+  renderEntries = indent: entries: builtins.concatStringsSep "\n" (map (renderEntry indent) entries);
+
+  render = entries: renderEntries "" entries + "\n";
+
+  # Nix-writer style entry point.
+  writeSway = name: entries: pkgs.writeText name (render entries);
+in
+{
+  inherit
+    writeSway
+    ;
+}
