From: "Langston Barrett" <langston.barrett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/17] modify @matthiasbeyer's dunst service
Date: Mon, 03 Oct 2016 04:10:34 +0000
Message-ID: <19183.patch.696db7b1553e@nixpkgs.nixlore.dev>
In-Reply-To: <19183@nixpkgs.nixlore.dev>
References: <19183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19183/commits/696db7b1553e3c2c3f2a325f8e89b8440a0c8cb5
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 * add plain_text option
 * add a hint of documentation
 * remove unused uid, gid
 * make new service based on upstream, uses Type=dbus
 * don't require dmenu
 * add extraConfig option
 * add package option
---
 nixos/modules/misc/ids.nix                |   2 -
 nixos/modules/module-list.nix             |   1 -
 nixos/modules/services/desktops/dunst.nix | 829 +++++++++++-----------
 nixos/modules/services/x11/dunst.nix      | 107 ---
 4 files changed, 425 insertions(+), 514 deletions(-)
 delete mode 100644 nixos/modules/services/x11/dunst.nix

diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index 9cec950ca918..2881d843760d 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -276,7 +276,6 @@
       telegraf = 256;
       gitlab-runner = 257;
       postgrey = 258;
-      dunst = 259;
 
       # When adding a uid, make sure it doesn't match an existing gid. And don't use uids above 399!
 
@@ -523,7 +522,6 @@
       #telegraf = 256; # unused
       gitlab-runner = 257;
       postgrey = 258;
-      dunst = 259;
 
       # When adding a gid, make sure it doesn't match an existing
       # uid. Users and groups with the same name should have equal
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index cf6a84e8397f..1e6a6daa6594 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -501,7 +501,6 @@
   ./services/web-servers/zope2.nix
   ./services/x11/colord.nix
   ./services/x11/compton.nix
-  ./services/x11/dunst.nix
   ./services/x11/unclutter.nix
   ./services/x11/desktop-managers/default.nix
   ./services/x11/display-managers/auto.nix
diff --git a/nixos/modules/services/desktops/dunst.nix b/nixos/modules/services/desktops/dunst.nix
index dc69f041b224..b20e4a2929cf 100644
--- a/nixos/modules/services/desktops/dunst.nix
+++ b/nixos/modules/services/desktops/dunst.nix
@@ -2,441 +2,462 @@
 
 { config, lib, pkgs, ... }:
 
+# Maintainers: siddharthist, matthiasbeyer
+
 let
-    cfg = config.services.dunst;
-    mkBoolStr = b: if b then "yes" else "false";
+  cfg = config.services.dunst;
+  mkBoolStr = b: if b then "yes" else "false";
 
-    dmenuConfig = if cfg.global.dmenu != null then
-          '' dmenu = ${cfg.global.dmenu}''
-      else
-          "";
+  dmenuConfig = if cfg.global.dmenu != null then
+      '' dmenu = ${cfg.global.dmenu}''
+    else
+      "";
 
-    browserConfig = if cfg.global.browser != null then
-          '' browser = ${cfg.global.browser}''
-      else
-          "";
+  browserConfig = if cfg.global.browser != null then
+      '' browser = ${cfg.global.browser}''
+    else
+      "";
 
-    iconFoldersConfig = if cfg.global.iconFolders != null then
-          '' icon_folders = ${cfg.global.iconFolders}''
-      else
-          "";
+  iconFoldersConfig = if cfg.global.iconFolders != null then
+      '' icon_folders = ${cfg.global.iconFolders}''
+    else
+      "";
 
-    dunstConf = builtins.toFile "dunstrc" ''
+  dunstConf = with cfg; builtins.toFile "dunstrc" ''
 [global]
-    font                = ${cfg.global.font}
-    allow_markup        = ${mkBoolStr cfg.global.allowMarkup}
-    format              = ${cfg.global.format}
-    sort                = ${mkBoolStr cfg.global.sort}
-    indicate_hidden     = ${mkBoolStr cfg.global.indicateHidden}
-    alignment           = ${cfg.global.alignment}
-    bounce_freq         = ${toString cfg.global.bounceFreq}
-    show_age_threshold  = ${toString cfg.global.showAgeThreshold}
-    word_wrap           = ${mkBoolStr cfg.global.wordWrap}
-    ignore_newline      = ${mkBoolStr cfg.global.ignoreNewline}
-    geometry            = ${cfg.global.geometry}
-    shrink              = ${mkBoolStr cfg.global.shrink}
-    transparency        = ${toString cfg.global.transparency}
-    idle_threshold      = ${toString cfg.global.idlethreshold}
-    monitor             = ${toString cfg.global.monitor}
-    follow              = ${cfg.global.follow}
-    sticky_history      = ${mkBoolStr cfg.global.stickyHistory}
-    history_length      = ${toString cfg.global.historyLength}
-    show_indicators     = ${mkBoolStr cfg.global.showIndicators}
-    line_height         = ${toString cfg.global.lineHeight}
-    separator_height    = ${toString cfg.global.separatorHeight}
-    padding             = ${toString cfg.global.padding}
-    horizontal_padding  = ${toString cfg.global.horizontalPadding}
-    separator_color     = ${cfg.global.separatorColor}
-    startup_notification= ${mkBoolStr cfg.global.startupNotification}
-    icon_position       = ${cfg.global.iconPosition}
-
-    ${dmenuConfig}
-    ${browserConfig}
-    ${iconFoldersConfig}
+  font        = ${global.font}
+  allow_markup    = ${mkBoolStr global.allowMarkup}
+  plain_text   =  ${mkBoolStr global.plainText}
+  format        = ${global.format}
+  sort        = ${mkBoolStr global.sort}
+  indicate_hidden   = ${mkBoolStr global.indicateHidden}
+  alignment       = ${global.alignment}
+  bounce_freq     = ${toString global.bounceFreq}
+  show_age_threshold  = ${toString global.showAgeThreshold}
+  word_wrap       = ${mkBoolStr global.wordWrap}
+  ignore_newline    = ${mkBoolStr global.ignoreNewline}
+  geometry      = ${global.geometry}
+  shrink        = ${mkBoolStr global.shrink}
+  transparency    = ${toString global.transparency}
+  idle_threshold    = ${toString global.idlethreshold}
+  monitor       = ${toString global.monitor}
+  follow        = ${global.follow}
+  sticky_history    = ${mkBoolStr global.stickyHistory}
+  history_length    = ${toString global.historyLength}
+  show_indicators   = ${mkBoolStr global.showIndicators}
+  line_height     = ${toString global.lineHeight}
+  separator_height  = ${toString global.separatorHeight}
+  padding       = ${toString global.padding}
+  horizontal_padding  = ${toString global.horizontalPadding}
+  separator_color   = ${global.separatorColor}
+  startup_notification= ${mkBoolStr global.startupNotification}
+  icon_position     = ${global.iconPosition}
+
+  ${dmenuConfig}
+  ${browserConfig}
+  ${iconFoldersConfig}
 
 [frame]
-    width = ${toString cfg.frame.width}
-    color = ${cfg.frame.color}
+  width = ${toString frame.width}
+  color = ${frame.color}
 
 [shortcuts]
-    close       = ${cfg.shortcuts.close}
-    close_all   = ${cfg.shortcuts.closeAll}
-    history     = ${cfg.shortcuts.history}
-    context     = ${cfg.shortcuts.context}
+  close     = ${shortcuts.close}
+  close_all   = ${shortcuts.closeAll}
+  history   = ${shortcuts.history}
+  context   = ${shortcuts.context}
 
 [urgency_low]
-    background  = ${cfg.urgency.low.background}
-    foreground  = ${cfg.urgency.low.foreground}
-    timeout     = ${toString cfg.urgency.low.timeout}
+  background  = ${urgency.low.background}
+  foreground  = ${urgency.low.foreground}
+  timeout   = ${toString urgency.low.timeout}
 
 [urgency_normal]
-    background  = ${cfg.urgency.normal.background}
-    foreground  = ${cfg.urgency.normal.foreground}
-    timeout     = ${toString cfg.urgency.normal.timeout}
+  background  = ${urgency.normal.background}
+  foreground  = ${urgency.normal.foreground}
+  timeout   = ${toString urgency.normal.timeout}
 
 [urgency_critical]
-    background  = ${cfg.urgency.critical.background}
-    foreground  = ${cfg.urgency.critical.foreground}
-    timeout     = ${toString cfg.urgency.critical.timeout}
+  background  = ${urgency.critical.background}
+  foreground  = ${urgency.critical.foreground}
+  timeout   = ${toString urgency.critical.timeout}
+
+${extraConfig}
 '';
 
 in
 with lib;
 {
+  options.services.dunst = {
+    enable = mkEnableOption "dunst daemon";
+
+    global = {
+      font = mkOption {
+        type = types.str;
+        default = "Monospace 8";
+        description = ''
+        '';
+      };
+
+      allowMarkup = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Allow a small subset of html markup in notifications and formats
+        '';
+      };
+
+      plainText = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Treat incoming notifications as plain text
+        '';
+      };
+
+      format = mkOption {
+        type = types.str;
+        default = ''<b>%s</b>\n%b'';
+        description = ''
+        '';
+      };
+
+      sort = mkOption {
+        type = types.bool;
+        default = true;
+        description = ''
+        '';
+      };
+
+      indicateHidden = mkOption {
+        type = types.bool;
+        default = true;
+        description = ''
+        '';
+      };
+
+      alignment = mkOption {
+        type = types.str;
+        default = "right";
+        description = ''
+        '';
+      };
+
+      bounceFreq = mkOption {
+        type = types.int;
+        default = 0;
+        description = ''
+        '';
+      };
+
+      showAgeThreshold = mkOption {
+        type = types.int;
+        default = 0;
+        description = ''
+        '';
+      };
+
+      wordWrap = mkOption {
+        type = types.bool;
+        default = true;
+        description = ''
+        '';
+      };
+
+      ignoreNewline = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+        '';
+      };
+
+      geometry = mkOption {
+        type = types.str;
+        default = "320x5-3+19";
+        description = ''
+        '';
+      };
+
+      shrink = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+        '';
+      };
+
+      transparency = mkOption {
+        type = types.int;
+        default = 0;
+        description = ''
+        '';
+      };
+
+      idlethreshold = mkOption {
+        type = types.int;
+        default = 120;
+        description = ''
+        '';
+      };
+
+      monitor = mkOption {
+        type = types.int;
+        default = 0;
+        description = ''
+        '';
+      };
+
+      follow = mkOption {
+        type = types.str;
+        default = "mouse";
+        description = ''
+        '';
+      };
+
+      stickyHistory = mkOption {
+        type = types.bool;
+        default = true;
+        description = ''
+        '';
+      };
+
+      historyLength = mkOption {
+        type = types.int;
+        default = 20;
+        description = ''
+        '';
+      };
+
+      showIndicators = mkOption {
+        type = types.bool;
+        default = true;
+        description = ''
+        '';
+      };
+
+      lineHeight = mkOption {
+        type = types.int;
+        default = 0;
+        description = ''
+        '';
+      };
+
+      separatorHeight = mkOption {
+        type = types.int;
+        default = 2;
+        description = ''
+        '';
+      };
+
+      padding = mkOption {
+        type = types.int;
+        default = 8;
+        description = ''
+        '';
+      };
+
+      horizontalPadding = mkOption {
+        type = types.int;
+        default = 8;
+        description = ''
+        '';
+      };
+
+      separatorColor = mkOption {
+        type = types.str;
+        default = "frame";
+        description = ''
+        '';
+      };
+
+      startupNotification = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+        '';
+      };
+
+      dmenu = mkOption {
+        type = types.nullOr types.str;
+        default = null;
+        description = ''
+        '';
+      };
+
+      browser = mkOption {
+        type = types.nullOr types.str;
+        default = null;
+        description = ''
+        '';
+      };
+
+      iconPosition = mkOption {
+        type = types.str;
+        default = "off";
+        description = ''
+        '';
+      };
+
+      iconFolders = mkOption {
+        type = types.nullOr types.path;
+        default = null;
+        description = ''
+        '';
+      };
 
-    ###### interface
-
-    options = {
-
-        services.dunst = {
-
-            enable = mkEnableOption "dunst daemon";
-
-            global = {
-                font = mkOption {
-                    type = types.str;
-                    default = "Monospace 8";
-                    description = ''
-                    '';
-                };
-
-                allowMarkup = mkOption {
-                    type = types.bool;
-                    default = false;
-                    description = ''
-                    '';
-                };
-
-                format = mkOption {
-                    type = types.str;
-                    default = ''<b>%s</b>\n%b'';
-                    description = ''
-                    '';
-                };
-
-                sort = mkOption {
-                    type = types.bool;
-                    default = true;
-                    description = ''
-                    '';
-                };
-
-                indicateHidden = mkOption {
-                    type = types.bool;
-                    default = true;
-                    description = ''
-                    '';
-                };
-
-                alignment = mkOption {
-                    type = types.str;
-                    default = "right";
-                    description = ''
-                    '';
-                };
-
-                bounceFreq = mkOption {
-                    type = types.int;
-                    default = 0;
-                    description = ''
-                    '';
-                };
-
-                showAgeThreshold = mkOption {
-                    type = types.int;
-                    default = 0;
-                    description = ''
-                    '';
-                };
-
-                wordWrap = mkOption {
-                    type = types.bool;
-                    default = true;
-                    description = ''
-                    '';
-                };
-
-                ignoreNewline = mkOption {
-                    type = types.bool;
-                    default = false;
-                    description = ''
-                    '';
-                };
-
-                geometry = mkOption {
-                    type = types.str;
-                    default = "320x5-3+19";
-                    description = ''
-                    '';
-                };
-
-                shrink = mkOption {
-                    type = types.bool;
-                    default = false;
-                    description = ''
-                    '';
-                };
-
-                transparency = mkOption {
-                    type = types.int;
-                    default = 0;
-                    description = ''
-                    '';
-                };
-
-                idlethreshold = mkOption {
-                    type = types.int;
-                    default = 120;
-                    description = ''
-                    '';
-                };
-
-                monitor = mkOption {
-                    type = types.int;
-                    default = 0;
-                    description = ''
-                    '';
-                };
-
-                follow = mkOption {
-                    type = types.str;
-                    default = "mouse";
-                    description = ''
-                    '';
-                };
-
-                stickyHistory = mkOption {
-                    type = types.bool;
-                    default = true;
-                    description = ''
-                    '';
-                };
-
-                historyLength = mkOption {
-                    type = types.int;
-                    default = 20;
-                    description = ''
-                    '';
-                };
-
-                showIndicators = mkOption {
-                    type = types.bool;
-                    default = true;
-                    description = ''
-                    '';
-                };
-
-                lineHeight = mkOption {
-                    type = types.int;
-                    default = 0;
-                    description = ''
-                    '';
-                };
-
-                separatorHeight = mkOption {
-                    type = types.int;
-                    default = 2;
-                    description = ''
-                    '';
-                };
-
-                padding = mkOption {
-                    type = types.int;
-                    default = 8;
-                    description = ''
-                    '';
-                };
-
-                horizontalPadding = mkOption {
-                    type = types.int;
-                    default = 8;
-                    description = ''
-                    '';
-                };
-
-                separatorColor = mkOption {
-                    type = types.str;
-                    default = "frame";
-                    description = ''
-                    '';
-                };
-
-                startupNotification = mkOption {
-                    type = types.bool;
-                    default = false;
-                    description = ''
-                    '';
-                };
-
-                dmenu = mkOption {
-                    type = types.nullOr types.str;
-                    default = null;
-                    description = ''
-                    '';
-                };
-
-                browser = mkOption {
-                    type = types.nullOr types.str;
-                    default = null;
-                    description = ''
-                    '';
-                };
-
-                iconPosition = mkOption {
-                    type = types.str;
-                    default = "off";
-                    description = ''
-                    '';
-                };
-
-                iconFolders = mkOption {
-                    type = types.nullOr types.path;
-                    default = null;
-                    description = ''
-                    '';
-                };
-
-            };
-
-
-            frame = {
-                width = mkOption {
-                    type = types.int;
-                    default = 3;
-                    description = ''
-                    '';
-                };
-
-                color = mkOption {
-                    type = types.str;
-                    default = ''#aaaaaa'';
-                    description = ''
-                    '';
-                };
-
-            };
-
-            shortcuts = {
-                close = mkOption {
-                    type = types.str;
-                    default = "ctrl+space";
-                    description = ''
-                    '';
-                };
-
-                closeAll = mkOption {
-                    type = types.str;
-                    default = "ctrl+shift+space";
-                    description = ''
-                    '';
-                };
-
-                history = mkOption {
-                    type = types.str;
-                    default = "ctrl+Escape";
-                    description = ''
-                    '';
-                };
-
-                context = mkOption {
-                    type = types.str;
-                    default = "ctrl+shift+period";
-                    description = ''
-                    '';
-                };
-
-            };
-
-            urgency = {
-                low = {
-                    background = mkOption {
-                        type = types.str;
-                        default = ''#222222'';
-                        description = ''
-                        '';
-                    };
-
-                    foreground = mkOption {
-                        type = types.str;
-                        default = ''#888888'';
-                        description = ''
-                        '';
-                    };
-
-                    timeout = mkOption {
-                        type = types.int;
-                        default = 10;
-                        description = ''
-                        '';
-                    };
-                };
-                normal = {
-                    background = mkOption {
-                        type = types.str;
-                        default = ''#285577'';
-                        description = ''
-                        '';
-                    };
-
-                    foreground = mkOption {
-                        type = types.str;
-                        default = ''#ffffff'';
-                        description = ''
-                        '';
-                    };
-
-                    timeout = mkOption {
-                        type = types.int;
-                        default = 10;
-                        description = ''
-                        '';
-                    };
-                };
-                critical = {
-                    background = mkOption {
-                        type = types.str;
-                        default = ''#900000'';
-                        description = ''
-                        '';
-                    };
-
-                    foreground = mkOption {
-                        type = types.str;
-                        default = ''#ffffff'';
-                        description = ''
-                        '';
-                    };
-
-                    timeout = mkOption {
-                        type = types.int;
-                        default = 0;
-                        description = ''
-                        '';
-                    };
-                };
-            };
-        };
     };
 
 
-###### implementation
+    frame = {
+      width = mkOption {
+        type = types.int;
+        default = 3;
+        description = ''
+        '';
+      };
+
+      color = mkOption {
+        type = types.str;
+        default = ''#aaaaaa'';
+        description = ''
+        '';
+      };
+
+    };
+
+    shortcuts = {
+      close = mkOption {
+        type = types.str;
+        default = "ctrl+space";
+        description = ''
+        '';
+      };
+
+      closeAll = mkOption {
+        type = types.str;
+        default = "ctrl+shift+space";
+        description = ''
+        '';
+      };
+
+      history = mkOption {
+        type = types.str;
+        default = "ctrl+Escape";
+        description = ''
+        '';
+      };
+
+      context = mkOption {
+        type = types.str;
+        default = "ctrl+shift+period";
+        description = ''
+        '';
+      };
+
+    };
+
+    urgency = {
+      low = {
+        background = mkOption {
+          type = types.str;
+          default = ''#222222'';
+          description = ''
+          '';
+        };
+
+        foreground = mkOption {
+          type = types.str;
+          default = ''#888888'';
+          description = ''
+          '';
+        };
+
+        timeout = mkOption {
+          type = types.int;
+          default = 10;
+          description = ''
+          '';
+        };
+      };
+      normal = {
+        background = mkOption {
+          type = types.str;
+          default = ''#285577'';
+          description = ''
+          '';
+        };
 
-    config = mkIf config.services.dunst.enable {
+        foreground = mkOption {
+          type = types.str;
+          default = ''#ffffff'';
+          description = ''
+          '';
+        };
 
-        environment.systemPackages = [ pkgs.dunst pkgs.dmenu ];
+        timeout = mkOption {
+          type = types.int;
+          default = 10;
+          description = ''
+          '';
+        };
+      };
+      critical = {
+        background = mkOption {
+          type = types.str;
+          default = ''#900000'';
+          description = ''
+          '';
+        };
 
-        systemd.services.dunst = {
-            description = "Dunst Daemon";
-            after       = [ "multi-user.target" ];
-            wants       = [ "graphical.target" ];
+        foreground = mkOption {
+          type = types.str;
+          default = ''#ffffff'';
+          description = ''
+          '';
+        };
 
-            serviceConfig = {
-              ExecStart = "${pkgs.dunst}/bin/dunst -config ${dunstConf} ";
-              Type = "forking";
-            };
+        timeout = mkOption {
+          type = types.int;
+          default = 0;
+          description = ''
+          '';
         };
 
+      };
     };
 
-}
+    extraConfig = mkOption {
+      type = types.string;
+      default = "";
+      description = "Extra configuration to append to the config file.";
+    };
 
+    package = mkOption {
+      type = types.package;
+      default = pkgs.dunst;
+      defaultText = "pkgs.dunst";
+      description = "dunst derivation to use.";
+    };
+  };
+
+
+###### implementation
+
+  config = mkIf cfg.enable {
+    environment.systemPackages = [ pkgs.dunst ];
+    systemd.user.services.dunst = {
+      description = "Dunst: lightweight and customizable notification daemon";
+      wantedBy = [ "default.target" ];
+      serviceConfig = {
+        Type = "dbus";
+        BusName = "org.freedesktop.Notifications";
+        ExecStart = "${cfg.package}/bin/dunst -config ${dunstConf}";
+        Restart = "always";
+        RestartSec = 3;
+      };
+      environment.DISPLAY = ":${toString (
+        let display = config.services.xserver.display;
+        in if display != null then display else 0
+      )}";
+    };
+  };
+}
diff --git a/nixos/modules/services/x11/dunst.nix b/nixos/modules/services/x11/dunst.nix
deleted file mode 100644
index d03c18b0518e..000000000000
--- a/nixos/modules/services/x11/dunst.nix
+++ /dev/null
@@ -1,107 +0,0 @@
-{ config, lib, pkgs, ... }:
-
-# Maintainer: siddharthist
-with lib;
-
-let
-  cfg = config.services.dunst;
-  notNull = a: ! isNull a;
-  dunstConf = with cfg; pkgs.writeText "dunst.conf" ''
-    [global]
-      ${optionalString (notNull font) ''font = "${cfg.font}"''}
-      ${optionalString (notNull allowMarkup) ''allow_markup = "${builtins.toString cfg.allowMarkup}"''}
-      ${optionalString (notNull format) ''format = "${format}"''}
-      ${optionalString (notNull alignment) ''alignment = "${alignment}"''}
-      ${optionalString (notNull geometry) ''geometry = "${geometry}"''}
-      ${optionalString (notNull transparency) ''transparency = "${builtins.toString transparency}"''}
-    ${extraConfig}
-  '';
-in {
-  ###### interface
-
-  options.services.dunst = {
-    enable = mkOption {
-      type = types.bool;
-      default = false;
-      example = true;
-      description = "Whether to enable Dunst: ${pkgs.dunst.meta.description}.";
-    };
-
-    font = mkOption {
-      type = with types; nullOr string;
-      default = null;
-      example = "Fira Code 20";
-      description = "The font that dunst will use in notifications.";
-    };
-
-    allowMarkup = mkOption {
-      type = with types; nullOr bool;
-      default = null;
-      example = true;
-      description = "Allow a small subset of html markup.";
-    };
-
-    format = mkOption {
-      type = with types; nullOr string;
-      default = null;
-      example = "<b>%s</b>\n%b";
-      description = "The format of the message (see the Dunst documentation).";
-    };
-
-    alignment = mkOption {
-      type = with types; nullOr (enum [ "left" "center" "right" ]);
-      default = "left";
-      example = "right";
-      description = "Alignment of text within notification.";
-    };
-
-    geometry = mkOption {
-      type = with types; nullOr string;
-      default = null;
-      example = "500x300-40+40";
-      description = "The geometry of the window: [{width}]x{height}[+/-{x}+/-{y}]";
-    };
-
-    transparency = mkOption {
-      type = with types; nullOr int;
-      default = null;
-      example = 10;
-      description = "The transparency of the window.  Range: [0; 100].";
-    };
-
-    extraConfig = mkOption {
-      type = types.string;
-      default = "";
-      description = "Extra configuration to append to the config file.";
-    };
-
-    package = mkOption {
-      type = types.package;
-      default = pkgs.dunst;
-      defaultText = "pkgs.dunst";
-      description = "dunst derivation to use.";
-    };
-
-  };
-
-  ###### implementation
-
-  config = mkIf cfg.enable {
-    environment.systemPackages = [ pkgs.dunst ];
-
-    systemd.user.services.dunst = {
-      #after = [ "graphical.target" ];
-      description = "Dunst: lightweight and customizable notification daemon";
-      wantedBy = [ "default.target" ];
-      serviceConfig = {
-        ExecStart = "${cfg.package}/bin/dunst -config ${dunstConf}";
-        Restart = "always";
-        RestartSec = 3;
-      };
-      environment.DISPLAY = ":${toString (
-          let display = config.services.xserver.display;
-          in if display != null then display else 0
-        )}";
-      };
-  };
-}
