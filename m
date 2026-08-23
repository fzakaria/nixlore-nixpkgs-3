From: "Rachala Raj" <rachalaraj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/caelestia-shell: init module
Date: Sun, 23 Aug 2026 19:24:56 +0000
Message-ID: <555829.patch.5952b78585b9@nixpkgs.nixlore.dev>
In-Reply-To: <555829@nixpkgs.nixlore.dev>
References: <555829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555829/commits/5952b78585b9abe96b368444ad1494b14c434f22
X-GitHub-Login: rachalaraj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini 3.8 Flash)
---
 nixos/doc/manual/redirects.json               |  15 +
 .../manual/release-notes/rl-2705.section.md   |   8 +
 nixos/modules/module-list.nix                 |   1 +
 .../programs/wayland/caelestia-shell.md       |  63 ++++
 .../programs/wayland/caelestia-shell.nix      | 326 ++++++++++++++++++
 5 files changed, 413 insertions(+)
 create mode 100644 nixos/modules/programs/wayland/caelestia-shell.md
 create mode 100644 nixos/modules/programs/wayland/caelestia-shell.nix

diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index de92e9508fc2..c2378fd62acd 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -1975,6 +1975,21 @@
   "module-security-acme-reload-dependencies": [
     "index.html#module-security-acme-reload-dependencies"
   ],
+  "module-programs-caelestia-shell": [
+    "index.html#module-programs-caelestia-shell"
+  ],
+  "module-programs-caelestia-shell-authentication": [
+    "index.html#module-programs-caelestia-shell-authentication"
+  ],
+  "module-programs-caelestia-shell-basic-usage": [
+    "index.html#module-programs-caelestia-shell-basic-usage"
+  ],
+  "module-programs-caelestia-shell-starting": [
+    "index.html#module-programs-caelestia-shell-starting"
+  ],
+  "module-programs-caelestia-shell-theming": [
+    "index.html#module-programs-caelestia-shell-theming"
+  ],
   "module-programs-zsh-ohmyzsh": [
     "index.html#module-programs-zsh-ohmyzsh"
   ],
diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 40b8ceebaec2..a9499660bfb1 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -12,6 +12,14 @@
 
 - [playit.gg](https://playit.gg), a tunnel service that exposes local game servers on the internet without port forwarding. Available as [services.playit](#opt-services.playit.enable).
 
+- [Caelestia Shell](#opt-programs.caelestia-shell.enable), a fluid, morphing desktop shell for Wayland (Hyprland).
+
+  ```nix
+  {
+    programs.caelestia-shell.enable = true;
+  }
+  ```
+
 - [Cloud Foundry CLI](https://github.com/cloudfoundry/cli), the command line client for Cloud Foundry, with declarative plugin management. Available as [programs.cloudfoundry-cli](#opt-programs.cloudfoundry-cli.enable).
 
 - [LiberaForms](https://liberaforms.org), a libre software tool for creating online forms. Available as [services.liberaforms](#opt-services.liberaforms.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 34952319ab8b..63637975dc1d 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -370,6 +370,7 @@
   ./programs/vlc.nix
   ./programs/vscode.nix
   ./programs/wavemon.nix
+  ./programs/wayland/caelestia-shell.nix
   ./programs/wayland/dux-shell.nix
   ./programs/wayland/dwl.nix
   ./programs/wayland/gtklock.nix
diff --git a/nixos/modules/programs/wayland/caelestia-shell.md b/nixos/modules/programs/wayland/caelestia-shell.md
new file mode 100644
index 000000000000..c55966a7b9ad
--- /dev/null
+++ b/nixos/modules/programs/wayland/caelestia-shell.md
@@ -0,0 +1,63 @@
+# Caelestia Shell {#module-programs-caelestia-shell}
+
+[Caelestia Shell](https://github.com/caelestia-dots/shell) is a fluid, morphing desktop shell for Wayland, built with [Quickshell](https://quickshell.outfoxxed.me) and designed for the [Hyprland](https://hypr.land) window manager.
+For the complete desktop experience, use it with the [Caelestia dotfiles](https://github.com/caelestia-dots/caelestia).
+The module installs Caelestia Shell and its NixOS integration, not the dotfiles.
+
+## Basic usage {#module-programs-caelestia-shell-basic-usage}
+
+```nix
+{
+  programs.caelestia-shell = {
+    enable = true;
+    systemd.enable = true;
+  };
+}
+```
+
+The module installs Caelestia Shell and starts it from a systemd user service.
+It also enables the recommended services and integrations: Hyprland, NetworkManager, Bluetooth, I2C, Power Profiles Daemon, GeoClue2, and GPU Screen Recorder.
+To manage these services yourself, set [`programs.caelestia-shell.recommendedServices.enable`](#opt-programs.caelestia-shell.recommendedServices.enable) to `false`.
+
+## Starting the shell {#module-programs-caelestia-shell-starting}
+
+Enable [`programs.caelestia-shell.systemd.enable`](#opt-programs.caelestia-shell.systemd.enable) to start Caelestia Shell from a systemd user service.
+The service starts when the target configured with [`programs.caelestia-shell.systemd.target`](#opt-programs.caelestia-shell.systemd.target) is reached.
+With the default UWSM-based Hyprland setup, the target is `graphical-session.target`.
+
+::: {.note}
+If your Hyprland configuration already starts the shell, for example when using the [Caelestia dotfiles](https://github.com/caelestia-dots/caelestia), leave `programs.caelestia-shell.systemd.enable` disabled to avoid starting it twice.
+:::
+
+## Authentication {#module-programs-caelestia-shell-authentication}
+
+Caelestia Shell 2.6.0 and later supports fingerprint and face authentication on the lock screen.
+The shell looks for the required commands in the service `PATH` and for PAM modules in `/run/current-system/sw/lib/security`.
+The service `PATH` includes `/run/current-system/sw`, so packages installed in `environment.systemPackages` are available to the shell.
+
+Fingerprint authentication is enabled in the shell by default.
+Enable [`services.fprintd.enable`](#opt-services.fprintd.enable) to provide `fprintd-list` and `pam_fprintd.so`.
+
+Face authentication uses Howdy by default (`lock.faceAuthProvider` is `"Howdy"`).
+Enable [`services.howdy.enable`](#opt-services.howdy.enable) to provide `howdy` and `pam_howdy.so`.
+
+The shell also supports [Visage](https://github.com/sovren-software/visage) (`"Visage"`).
+nixpkgs does not provide a Visage package or NixOS module.
+Add an out-of-tree Visage package that provides the `visage` executable and `lib/security/pam_visage.so` to [`programs.caelestia-shell.extraPackages`](#opt-programs.caelestia-shell.extraPackages), then set `lock.faceAuthProvider` to `"Visage"` in `~/.config/caelestia/shell.json` and configure the Visage daemon according to its documentation.
+
+```json
+{
+  "lock": {
+    "faceAuthProvider": "Visage"
+  }
+}
+```
+
+To disable face or fingerprint authentication, set `lock.enableFaceAuth` or `lock.enableFprint` to `false` in `~/.config/caelestia/shell.json`.
+
+## Theming {#module-programs-caelestia-shell-theming}
+
+The module installs and configures the Bibata-Caelestia cursor and Papirus icon themes by default.
+Disable [`programs.caelestia-shell.cursor.enable`](#opt-programs.caelestia-shell.cursor.enable) or [`programs.caelestia-shell.icons.enable`](#opt-programs.caelestia-shell.icons.enable) to use your own themes.
+
+The module enables the `qtengine` Qt platform theme by default, so Qt applications follow the colours generated by [`caelestia-cli`](https://github.com/caelestia-dots/cli).
diff --git a/nixos/modules/programs/wayland/caelestia-shell.nix b/nixos/modules/programs/wayland/caelestia-shell.nix
new file mode 100644
index 000000000000..05fc2e60192c
--- /dev/null
+++ b/nixos/modules/programs/wayland/caelestia-shell.nix
@@ -0,0 +1,326 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.programs.caelestia-shell;
+
+  hyprVars = pkgs.writeText "hypr-vars.lua" ''
+    return {}
+  '';
+
+  hyprUser = pkgs.writeText "hypr-user.lua" ''
+    -- User Hyprland configuration
+  '';
+in
+{
+  options.programs.caelestia-shell = {
+    enable = lib.mkEnableOption "caelestia-shell, a fluid, morphing desktop shell for Wayland";
+
+    package = lib.mkPackageOption pkgs "caelestia-shell" { };
+
+    extraPackages = lib.mkOption {
+      type = lib.types.listOf lib.types.package;
+      default = [ ];
+      description = ''
+        Extra packages to install in `environment.systemPackages` and add to the
+        systemd user service `PATH`. Use this for runtime dependencies that are
+        not provided by nixpkgs, such as an out-of-tree Visage package.
+      '';
+    };
+
+    systemd = {
+      enable = lib.mkEnableOption "the Caelestia Shell systemd user service";
+
+      target = lib.mkOption {
+        type = lib.types.str;
+        default = "graphical-session.target";
+        example = "wayland-session@Hyprland.target";
+        description = ''
+          The systemd user target that will automatically start the Caelestia Shell service.
+        '';
+      };
+    };
+
+    resizer.enable = lib.mkEnableOption "the caelestia window resizer daemon service";
+
+    polkit = {
+      enable = lib.mkEnableOption "the Polkit authentication agent for Caelestia Shell" // {
+        default = true;
+      };
+
+      package = lib.mkPackageOption pkgs "polkit_gnome" { };
+    };
+
+    cursor = {
+      enable = lib.mkEnableOption "the Bibata-Caelestia cursor theme" // {
+        default = true;
+      };
+
+      package = lib.mkPackageOption pkgs "bibata-caelestia" { };
+
+      theme = lib.mkOption {
+        type = lib.types.str;
+        default = "Bibata-Caelestia";
+        example = "Bibata-Modern-Ice";
+        description = ''
+          The cursor theme name to set in fallback themes and session variables.
+        '';
+      };
+
+      size = lib.mkOption {
+        type = lib.types.ints.positive;
+        default = 24;
+        example = 32;
+        description = ''
+          Default cursor size.
+        '';
+      };
+    };
+
+    icons = {
+      enable = lib.mkEnableOption "the Papirus icon theme for Caelestia Shell" // {
+        default = true;
+      };
+
+      package = lib.mkPackageOption pkgs "papirus-icon-theme" { };
+
+      theme = lib.mkOption {
+        type = lib.types.str;
+        default = "Papirus-Dark";
+        example = "Papirus";
+        description = ''
+          The icon theme name to set in session variables.
+        '';
+      };
+    };
+
+    portal = {
+      enable = lib.mkEnableOption "the XDG desktop portal configuration for Caelestia Shell" // {
+        default = true;
+      };
+
+      extraPortals = lib.mkOption {
+        type = lib.types.listOf lib.types.package;
+        default = [ pkgs.xdg-desktop-portal-gtk ];
+        defaultText = lib.literalExpression "[ pkgs.xdg-desktop-portal-gtk ]";
+        example = lib.literalExpression "[ pkgs.xdg-desktop-portal-gtk pkgs.xdg-desktop-portal-gnome ]";
+        description = ''
+          List of additional portal backends to enable for Caelestia Shell.
+        '';
+      };
+    };
+
+    recommendedServices = {
+      enable = lib.mkEnableOption "recommended services and integrations" // {
+        default = true;
+        description = ''
+          Whether to enable recommended services and integrations
+          (Hyprland, NetworkManager, Bluetooth, I2C, Power Profiles Daemon,
+          GeoClue2, and GPU Screen Recorder).
+        '';
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable (
+    lib.mkMerge [
+      {
+        services = {
+          pipewire = {
+            enable = lib.mkDefault true;
+            pulse.enable = lib.mkDefault true;
+          };
+          upower.enable = lib.mkDefault true;
+          accounts-daemon.enable = lib.mkDefault true;
+          gnome.gnome-keyring.enable = lib.mkDefault true;
+        };
+
+        hardware.graphics.enable = lib.mkDefault true;
+        qt.enable = lib.mkDefault true;
+
+        security = {
+          polkit.enable = lib.mkDefault true;
+          rtkit.enable = lib.mkDefault true;
+        };
+
+        systemd.user = {
+          tmpfiles.rules = [
+            "d %h/.config/caelestia 0755 - - -"
+            "C %h/.config/caelestia/hypr-vars.lua 0644 - - - ${hyprVars}"
+            "C %h/.config/caelestia/hypr-user.lua 0644 - - - ${hyprUser}"
+          ];
+
+          services = {
+            caelestia-shell = lib.mkIf cfg.systemd.enable {
+              description = "Caelestia Shell Wayland desktop UI";
+              documentation = [ "https://github.com/caelestia-dots/shell" ];
+              path = [
+                pkgs.procps
+                pkgs.libnotify
+              ]
+              ++ cfg.extraPackages
+              ++ [ "/run/current-system/sw" ];
+              partOf = [ cfg.systemd.target ];
+              after = [ cfg.systemd.target ];
+              wantedBy = [ cfg.systemd.target ];
+
+              serviceConfig = {
+                Type = "exec";
+                ExecStart = lib.getExe cfg.package;
+                Restart = "on-failure";
+                RestartSec = "5s";
+                TimeoutStopSec = "5s";
+                Slice = "session.slice";
+              };
+
+              environment = {
+                QT_QPA_PLATFORM = "wayland";
+              };
+            };
+
+            caelestia-polkit-agent = lib.mkIf (cfg.polkit.enable && config.security.polkit.enable) {
+              description = "Polkit authentication agent for Caelestia Shell";
+              documentation = [ "https://gitlab.gnome.org/Archive/policykit-gnome" ];
+              partOf = [ cfg.systemd.target ];
+              after = [ cfg.systemd.target ];
+              wantedBy = [ cfg.systemd.target ];
+
+              serviceConfig = {
+                Type = "simple";
+                ExecStart = "${cfg.polkit.package}/libexec/polkit-gnome-authentication-agent-1";
+                Restart = "on-failure";
+                RestartSec = "1s";
+                TimeoutStopSec = "10s";
+                Slice = "session.slice";
+              };
+            };
+
+            caelestia-resizer = lib.mkIf cfg.resizer.enable {
+              description = "Caelestia window resizer daemon";
+              documentation = [ "https://github.com/caelestia-dots/cli" ];
+              partOf = [ cfg.systemd.target ];
+              after = [ cfg.systemd.target ];
+              wantedBy = [ cfg.systemd.target ];
+
+              serviceConfig = {
+                Type = "exec";
+                ExecStart = "${lib.getExe pkgs.caelestia-cli} resizer";
+                Restart = "on-failure";
+                RestartSec = "5s";
+                TimeoutStopSec = "5s";
+              };
+            };
+          };
+        };
+
+        environment = {
+          systemPackages = [
+            cfg.package
+            pkgs.caelestia-cli
+            pkgs.procps
+            pkgs.qtengine
+            pkgs.wl-clipboard
+            pkgs.cliphist
+            pkgs.adw-gtk3
+          ]
+          ++ lib.optional (cfg.polkit.enable && config.security.polkit.enable) cfg.polkit.package
+          ++ lib.optional cfg.cursor.enable cfg.cursor.package
+          ++ lib.optionals cfg.icons.enable [
+            cfg.icons.package
+            pkgs.papirus-folders
+          ]
+          ++ lib.optionals cfg.recommendedServices.enable [
+            pkgs.gammastep
+            pkgs.trash-cli
+            pkgs.hyprpicker
+          ]
+          ++ cfg.extraPackages;
+
+          etc = lib.mkIf cfg.icons.enable {
+            "xdg/gtk-3.0/settings.ini".text = ''
+              [Settings]
+              gtk-icon-theme-name=${cfg.icons.theme}
+            '';
+            "xdg/gtk-4.0/settings.ini".text = ''
+              [Settings]
+              gtk-icon-theme-name=${cfg.icons.theme}
+            '';
+          };
+
+          sessionVariables = lib.mkMerge [
+            (lib.mkIf cfg.cursor.enable {
+              XCURSOR_THEME = lib.mkDefault cfg.cursor.theme;
+              XCURSOR_SIZE = lib.mkDefault (toString cfg.cursor.size);
+              HYPRCURSOR_THEME = lib.mkDefault cfg.cursor.theme;
+              HYPRCURSOR_SIZE = lib.mkDefault (toString cfg.cursor.size);
+            })
+            (lib.mkIf cfg.icons.enable {
+              QS_ICON_THEME = lib.mkDefault cfg.icons.theme;
+            })
+            (lib.mkIf (config.qt.enable && config.qt.platformTheme == null) {
+              QT_QPA_PLATFORMTHEME = lib.mkDefault "qtengine";
+            })
+          ];
+        };
+
+        xdg.icons.fallbackCursorThemes = lib.mkIf cfg.cursor.enable (lib.mkDefault [ cfg.cursor.theme ]);
+
+        xdg.portal = lib.mkIf cfg.portal.enable {
+          enable = lib.mkDefault true;
+          extraPortals = cfg.portal.extraPortals;
+          config = {
+            hyprland.default = lib.mkDefault [
+              "hyprland"
+              "gtk"
+            ];
+          };
+        };
+
+        fonts.packages = with pkgs; [
+          material-symbols
+          rubik
+          nerd-fonts.caskaydia-cove
+        ];
+      }
+
+      (lib.mkIf cfg.recommendedServices.enable {
+        programs.hyprland = {
+          enable = lib.mkDefault true;
+          withUWSM = lib.mkDefault true;
+        };
+
+        networking.networkmanager.enable = lib.mkDefault true;
+
+        programs.gpu-screen-recorder.enable = lib.mkDefault true;
+
+        hardware = {
+          bluetooth.enable = lib.mkDefault true;
+          i2c.enable = lib.mkDefault true;
+        };
+
+        location.provider = lib.mkDefault "geoclue2";
+
+        services = {
+          power-profiles-daemon.enable = lib.mkDefault true;
+          geoclue2 = {
+            enable = lib.mkDefault true;
+            appConfig.gammastep = {
+              isAllowed = true;
+              isSystem = true;
+            };
+          };
+        };
+      })
+    ]
+  );
+
+  meta.maintainers = with lib.maintainers; [
+    rachalaraj
+  ];
+
+  meta.doc = ./caelestia-shell.md;
+}
