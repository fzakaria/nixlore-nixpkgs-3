From: "Willem Vanhulle" <willemvanhulle@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/bootvine: add kmscon.enable to draw with a TrueType font
Date: Fri, 11 Dec 2026 19:36:18 +0000
Message-ID: <600978.patch.a2ce73d5ab73@nixpkgs.nixlore.dev>
In-Reply-To: <600978@nixpkgs.nixlore.dev>
References: <600978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600978/commits/a2ce73d5ab7353bc93e03f410cb504b891f049f9
X-GitHub-Login: wvhulle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2705.section.md   |   2 +
 nixos/modules/services/system/bootvine.nix    | 154 ++++++++++++++++++
 2 files changed, 156 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 236f993dc429..32992779ba4b 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -84,6 +84,8 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- [](#opt-services.bootvine.kmscon.enable) runs bootvine inside kmscon in the initrd, in stage 2 and at shutdown, so it draws with a TrueType font from [](#opt-services.kmscon.config) and [](#opt-fonts.packages). It defaults to [](#opt-services.kmscon.enable).
+
 - Cinnamon has been updated to 6.8, please check the [upstream announcement](https://www.linuxmint.com/rel_adrien_whatsnew.php) for more details.
   - The software rendering session (cinnamon2d) has been removed.
   - `clockenstein` replaces `gnome-calendar`, `unfold` replaces `file-roller`, `velocitty` replaces `gnome-terminal`, and `cinnamon-screenshot` replaces `gnome-screenshot`.
diff --git a/nixos/modules/services/system/bootvine.nix b/nixos/modules/services/system/bootvine.nix
index 21ef48dbcf6d..354ec79da182 100644
--- a/nixos/modules/services/system/bootvine.nix
+++ b/nixos/modules/services/system/bootvine.nix
@@ -2,6 +2,7 @@
   config,
   lib,
   pkgs,
+  utils,
   ...
 }:
 let
@@ -31,6 +32,111 @@ let
     else
       uncheckedConfigFile;
 
+  kmscon = config.services.kmscon;
+  kmsconFontName = kmscon.config.font-name or "monospace";
+  xkbDirectory = config.services.xserver.xkb.dir;
+
+  kmsconConfigDirectory = pkgs.writeTextDir "kmscon.conf" (
+    lib.generators.toKeyValue
+      {
+        mkKeyValue =
+          setting: value:
+          if lib.isBool value then
+            lib.optionalString (!value) "no-" + setting
+          else
+            "${setting}=${toString value}";
+      }
+      (
+        lib.optionalAttrs kmscon.useXkbConfig (
+          lib.filterAttrs (_: value: value != "") {
+            xkb-layout = config.services.xserver.xkb.layout;
+            xkb-model = config.services.xserver.xkb.model;
+            xkb-options = config.services.xserver.xkb.options;
+            xkb-variant = config.services.xserver.xkb.variant;
+          }
+        )
+        // lib.filterAttrs (_: value: value != null) kmscon.config
+        // {
+          hwaccel = false;
+          libseat = false;
+        }
+      )
+  );
+
+  kmsconFontFiles =
+    pkgs.runCommand "bootvine-kmscon-fonts"
+      {
+        BOOTVINE_FONTCONFIG_LIBRARY = "${lib.getLib pkgs.buildPackages.fontconfig}/lib/libfontconfig.so.1";
+        FONTCONFIG_FILE = pkgs.makeFontsConf {
+          fontDirectories = config.fonts.packages;
+          impureFontDirectories = [ ];
+          includes = [ "${config.environment.etc.fonts.source}/conf.d" ];
+        };
+      }
+      ''
+        export XDG_CACHE_HOME=$TMPDIR
+        ${lib.getExe buildPlatformBootvine} copy-font-files ${lib.escapeShellArg kmsconFontName} $out
+      '';
+
+  kmsconFontsConf = pkgs.makeFontsConf {
+    fontDirectories = [ kmsconFontFiles ];
+    impureFontDirectories = [ ];
+    includes = [ ];
+  };
+
+  kmsconConsoleService = bootvineArguments: {
+    unitConfig.SurviveFinalKillSignal = true;
+    environment = {
+      BOOTVINE_TERMINAL_FONT = kmsconFontName;
+      DBUS_SYSTEM_BUS_ADDRESS = "null";
+      FONTCONFIG_FILE = "${kmsconFontsConf}";
+      BOOTVINE_FONTCONFIG_LIBRARY = "${lib.getLib pkgs.fontconfig}/lib/libfontconfig.so.1";
+      XKB_CONFIG_ROOT = xkbDirectory;
+    };
+    serviceConfig = {
+      ExecStart = [
+        ""
+        (
+          "@${lib.getExe kmscon.package} "
+          + utils.escapeSystemdExecArgs (
+            [
+              "@kmscon"
+              "--configdir=${kmsconConfigDirectory}"
+              "--vt=12"
+              "--switchvt"
+              "--oneshot"
+              "--no-issue"
+              "--no-reset-env"
+              "--no-mouse"
+              "--login"
+              "--"
+              bootvineExe
+            ]
+            ++ bootvineArguments
+          )
+        )
+      ];
+      StandardInput = "null";
+      StandardOutput = "journal";
+    };
+  };
+
+  kmsconBootService =
+    systemctl:
+    lib.recursiveUpdate (kmsconConsoleService [ ]) {
+      after = [
+        "systemd-udevd.service"
+        "systemd-udev-trigger.service"
+        "systemd-ask-password-console.path"
+      ];
+      serviceConfig = {
+        ExecStartPre = "-${systemctl} --no-block stop systemd-ask-password-console.path systemd-ask-password-console.service";
+        ExecStopPost = "-${systemctl} --no-block start systemd-ask-password-console.path";
+      };
+    };
+
+  stageTwoSystemctl = lib.getExe' config.systemd.package "systemctl";
+  initrdSystemctl = lib.getExe' config.boot.initrd.systemd.package "systemctl";
 in
 {
   options.services.bootvine = {
@@ -61,6 +167,22 @@ in
       '';
     };
 
+    kmscon.enable =
+      lib.mkEnableOption ''
+        running bootvine inside kmscon, in the initrd, in stage 2 and for
+        shutdown, so it draws with an anti-aliased TrueType font instead of the
+        kernel's bitmap console font. The "Mono" variant of a Nerd Font adds
+        icons.
+
+        kmscon's package, font name, palette and keyboard layout come from
+        {option}`services.kmscon`, and the font from {option}`fonts.packages`.
+        Only the regular and bold files of that font go into the initrd, along
+        with kmscon and its libraries, which add tens of megabytes
+      ''
+      // {
+        default = config.services.kmscon.enable;
+        defaultText = lib.literalExpression "config.services.kmscon.enable";
+      };
   };
 
   config = lib.mkIf cfg.enable (
@@ -86,6 +208,38 @@ in
           contents."/etc/bootvine.toml" = lib.mkIf hasSettings { source = configFile; };
         };
       }
+      (lib.mkIf cfg.kmscon.enable {
+        assertions = [
+          {
+            assertion = config.fonts.fontconfig.enable;
+            message = "services.bootvine.kmscon.enable needs fonts.fontconfig.enable to find kmscon's font.";
+          }
+          {
+            assertion = buildPlatformBootvine != null;
+            message = "services.bootvine.kmscon.enable needs a services.bootvine.package that the build platform can run, to pick kmscon's font files.";
+          }
+        ];
+
+        systemd.services = {
+          bootvine = kmsconBootService stageTwoSystemctl;
+          bootvine-shutdown = kmsconConsoleService [ "--shutdown" ];
+        };
+
+        boot.initrd.kernelModules = [ "evdev" ];
+
+        boot.initrd.systemd = {
+          storePaths = [
+            kmscon.package
+            kmsconConfigDirectory
+            kmsconFontsConf
+            kmsconFontFiles
+            (lib.getLib pkgs.fontconfig)
+            xkbDirectory
+            initrdSystemctl
+          ];
+          services.bootvine = kmsconBootService initrdSystemctl;
+        };
+      })
     ]
   );
 
