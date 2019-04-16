From: "gnidorah" <gnidorah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/light: add control options
Date: Tue, 16 Apr 2019 19:54:28 +0000
Message-ID: <59742.patch.7682ecb8b4d0@nixpkgs.nixlore.dev>
In-Reply-To: <59742@nixpkgs.nixlore.dev>
References: <59742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59742/commits/7682ecb8b4d0bc5c4c4b8add9484be092f1c78eb
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/light.nix | 72 ++++++++++++++++++++++++++++++++
 1 file changed, 72 insertions(+)

diff --git a/nixos/modules/programs/light.nix b/nixos/modules/programs/light.nix
index 9f2a03e7e763..5eecb528a76c 100644
--- a/nixos/modules/programs/light.nix
+++ b/nixos/modules/programs/light.nix
@@ -4,6 +4,7 @@ with lib;
 
 let
   cfg = config.programs.light;
+  light = "${pkgs.light}/bin/light" + optionalString (cfg.devicePath != null) " -s ${cfg.devicePath}";
 
 in
 {
@@ -17,11 +18,82 @@ in
           and udev rules granting access to members of the "video" group.
         '';
       };
+
+      minimumBrightness = mkOption {
+        type = types.int;
+        default = 1;
+        description = ''
+          Set minimum cap on the brightness value, as some controllers set
+          the display to be pitch black at a 0 (or higher).
+        '';
+      };
+
+      devicePath = mkOption {
+        type = with types; nullOr string;
+        default = null;
+        example = "sysfs/backlight/intel_backlight";
+        description = ''
+          Specify device target path.  Use <command>light -L</command> to
+          list available devices.
+        '';
+      };
+
+      mediaKeys = {
+
+        enable = mkOption {
+          type = types.bool;
+          default = false;
+          description = ''
+            Whether to enable brightness control with keyboard media keys.
+            You want to leave this disabled if you run a desktop environment
+            like KDE, Gnome, Xfce, etc, as those handle such things themselves.
+            You might want to enable this if you run a minimalistic desktop
+            environment or work from bare linux ttys/framebuffers.
+            Enabling this will turn on <option>services.actkbd</option>.
+          '';
+        };
+
+        step = mkOption {
+          type = types.int;
+          default = 1;
+          description = ''
+            The value by which to increment/decrement brightness on media keys.
+            See light(1) for allowed values.
+          '';
+        };
+
+      };
+
     };
   };
 
   config = mkIf cfg.enable {
     environment.systemPackages = [ pkgs.light ];
     services.udev.packages = [ pkgs.light ];
+
+    services.actkbd = mkIf cfg.mediaKeys.enable {
+      enable = true;
+      bindings = [
+        { keys = [ 224 ]; events = [ "key" "rep" ]; command = "${light} -U ${toString cfg.mediaKeys.step}"; }
+        { keys = [ 225 ]; events = [ "key" "rep" ]; command = "${light} -A ${toString cfg.mediaKeys.step}"; }
+      ];
+    };
+
+    system.activationScripts.setup-light = ''
+      ${light} -N ${toString cfg.minimumBrightness}
+      ${light} -O
+    '';
+
+    systemd.services.light = {
+      description = "Save/restore backlight state";
+      wantedBy = [ "multi-user.target" ];
+      serviceConfig = {
+        Type = "oneshot";
+        RemainAfterExit = true;
+        ExecStart = "${light} -I";
+        ExecStop = "${light} -O";
+      };
+    };
+
   };
 }
