From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] wezterm.services.default: init
Date: Wed, 09 Dec 2026 10:45:49 +0000
Message-ID: <599780.patch.5c3f963da43e@nixpkgs.nixlore.dev>
In-Reply-To: <599780@nixpkgs.nixlore.dev>
References: <599780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599780/commits/5c3f963da43e6603d9b883a3df6e06d857769505
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/documentation/modular-services.nix   |   1 +
 pkgs/by-name/we/wezterm/lib.nix               | 378 ++++++++++++++++++
 pkgs/by-name/we/wezterm/package.nix           |  27 +-
 pkgs/by-name/we/wezterm/service.nix           |  45 +++
 4 files changed, 445 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/by-name/we/wezterm/lib.nix
 create mode 100644 pkgs/by-name/we/wezterm/service.nix

diff --git a/nixos/modules/misc/documentation/modular-services.nix b/nixos/modules/misc/documentation/modular-services.nix
index 639e11ab6292..1d6c3ab89b48 100644
--- a/nixos/modules/misc/documentation/modular-services.nix
+++ b/nixos/modules/misc/documentation/modular-services.nix
@@ -29,6 +29,7 @@ let
       "<imports = [ pkgs.php.services.default ]>" = fakeSubmodule pkgs.php.services.default;
       "<imports = [ pkgs.snid.services.default ]>" = fakeSubmodule pkgs.snid.services.default;
       "<imports = [ pkgs.trailbase.services.default ]>" = fakeSubmodule pkgs.trailbase.services.default;
+      "<imports = [ pkgs.wezterm.services.default ]>" = fakeSubmodule pkgs.wezterm.services.default;
     };
   };
 in
diff --git a/pkgs/by-name/we/wezterm/lib.nix b/pkgs/by-name/we/wezterm/lib.nix
new file mode 100644
index 000000000000..8a8e0b6fa368
--- /dev/null
+++ b/pkgs/by-name/we/wezterm/lib.nix
@@ -0,0 +1,378 @@
+{ lib }:
+let
+  inherit (lib) mkEnableOption mkOption types;
+  toLua = lib.generators.toLua { };
+
+  mkFullScreen = ''
+    wezterm.on("gui-startup", function(cmd)
+      -- Spawn the initial window/tab/pane
+      local tab, pane, window = wezterm.mux.spawn_window(cmd or {})
+      window:gui_window():perform_action(wezterm.action.ToggleFullScreen, pane)
+    end)
+  '';
+
+  mkSettings =
+    cfg:
+    {
+      enable_scroll_bar = cfg.scrollBar.enable;
+      min_scroll_bar_height = cfg.scrollBar.minHeight;
+      color_scheme = cfg.colorScheme;
+      font_size = cfg.fontSize;
+    }
+    // cfg.settings;
+
+  mkWeztermSettings =
+    {
+      example ? null,
+      description,
+    }:
+    let
+      type = types.attrsOf types.anything;
+      default = { };
+    in
+    mkOption {
+      inherit
+        default
+        description
+        example
+        type
+        ;
+    };
+
+  mkPluginUrl =
+    p:
+    let
+      src = if builtins.isAttrs p && p ? source then p.source else p;
+      s = toString src;
+    in
+    if lib.hasPrefix "https://" s || lib.hasPrefix "http://" s || lib.hasPrefix "file://" s then
+      s
+    else
+      "file://${s}";
+
+  mkPluginRequires =
+    plugins:
+    lib.concatStringsSep "\n" (
+      lib.imap0 (
+        i: p:
+        let
+          url = mkPluginUrl p;
+          hasSettings = builtins.isAttrs p && p ? source && p ? settings && p.settings != null;
+          var = "_plugin_${toString i}";
+        in
+        if hasSettings then
+          ''
+            local ${var} = wezterm.plugin.require(${builtins.toJSON url})
+            ${var}.apply_to_config(config, ${toLua p.settings})''
+        else
+          ''
+            local ${var} = wezterm.plugin.require(${builtins.toJSON url})
+            ${var}.apply_to_config(config)''
+      ) plugins
+    );
+
+  mkAction =
+    action:
+    if builtins.isString action then
+      lib.generators.mkLuaInline "wezterm.action.${action}"
+    else if action._type or null == "lua-inline" then
+      action
+    else if builtins.isAttrs action then
+      let
+        names = builtins.attrNames action;
+      in
+      if builtins.length names == 1 then
+        let
+          name = builtins.head names;
+          val = action.${name};
+        in
+        if val == null then
+          lib.generators.mkLuaInline "wezterm.action.${name}"
+        else
+          lib.generators.mkLuaInline "wezterm.action.${name}(${toLua val})"
+      else
+        throw "wezterm keymap action must have exactly one attribute name, got: ${lib.concatStringsSep ", " names}"
+    else
+      throw "wezterm keymap action must be a string, an attribute set, or a lua inline value";
+
+  mkMods =
+    mods:
+    if mods == null then
+      null
+    else if builtins.isList mods then
+      lib.concatStringsSep "|" mods
+    else
+      mods;
+
+  mkKeymap =
+    km:
+    {
+      inherit (km) key;
+      action = mkAction km.action;
+    }
+    // lib.optionalAttrs ((km.mods or null) != null) {
+      mods = mkMods km.mods;
+    };
+
+  mkWeztermConfig =
+    {
+      settings,
+      extraConfig,
+      fullScreen,
+      plugins ? [ ],
+      keymaps ? [ ],
+    }:
+    ''
+      -- Generated by NixOS
+      local wezterm = require("wezterm")
+      local config = wezterm.config_builder()
+
+      ${lib.optionalString (plugins != [ ]) (mkPluginRequires plugins + "\n")}
+      ${lib.concatStringsSep "\n" (
+        lib.mapAttrsToList (name: value: "config[${builtins.toJSON name}] = ${toLua value}") settings
+      )}
+      ${lib.optionalString (keymaps != [ ]) "config.keys = ${toLua (map mkKeymap keymaps)}"}
+      ${lib.optionalString fullScreen mkFullScreen}
+      ${extraConfig}
+      return config
+    '';
+
+  mkPackage =
+    cfg:
+    let
+      overrides =
+        if cfg.shellCompletion == null then
+          {
+            withBash = false;
+            withFish = false;
+            withZsh = false;
+          }
+        else
+          {
+            withBash = cfg.shellCompletion.bash;
+            withFish = cfg.shellCompletion.fish;
+            withZsh = cfg.shellCompletion.zsh;
+          };
+    in
+    if (cfg.package.override.__functionArgs or { }) ? withBash then
+      cfg.package.override overrides
+    else
+      cfg.package;
+
+  pluginAttributes = types.submodule {
+    options = {
+      enable = lib.mkEnableOption "plugin";
+      settings = mkWeztermSettings {
+        description = "Optional settings passed to the plugin's `apply_to_config`.";
+      };
+    };
+  };
+
+  weztermOptions = types.submodule {
+    options = {
+      colorScheme = mkOption {
+        description = "the used color_scheme";
+        default = "FunForrest";
+        type = types.str;
+      };
+
+      enable = mkEnableOption "wezterm";
+
+      enableMuxServer = mkEnableOption "the wezterm multiplexer server (`wezterm-mux-server`) as a service, useful on headless systems";
+
+      package = mkOption {
+        description = "The wezterm package to use.";
+        type = types.package;
+        defaultText = lib.literalMD "The wezterm package that provided this module.";
+      };
+
+      fontSize = mkOption {
+        description = "wezterms font_size";
+        default = 10;
+        type = types.number;
+      };
+
+      fullScreen = mkEnableOption "fullscreen on startup";
+
+      scrollBar = mkOption {
+        default = { };
+        description = "Scroll bar specific options.";
+        type = types.submodule {
+          options = {
+            enable = mkEnableOption "scroll bar.";
+
+            minHeight = mkOption {
+              type = types.str;
+              description = ''Controls the minimum size of the scroll bar "thumb".'';
+              default = "2cell";
+              example = "2cell";
+            };
+          };
+        };
+      };
+
+      settings = mkWeztermSettings {
+        example = {
+          font_size = 10;
+          color_scheme = "FunForrest";
+          window_background_image_hsb = {
+            brightness = 0.1;
+            hue = 1.0;
+            saturation = 1.0;
+          };
+        };
+        description = ''
+          Configuration options written to the system-wide wezterm configuration.
+          Each attribute is assigned to the wezterm config builder.
+          See <https://wezterm.org/config/lua/config/index.html> for available options.
+        '';
+      };
+
+      keymaps = mkOption {
+        type = types.listOf (
+          types.submodule {
+            options = {
+              key = mkOption {
+                type = types.str;
+                description = "The key to bind. See <https://wezterm.org/config/keys.html>.";
+                example = "l";
+              };
+
+              mods = mkOption {
+                type = types.nullOr (types.either types.str (types.listOf types.str));
+                default = null;
+                description = ''
+                  Modifier keys for the binding. Accepts a string like `"CTRL|SHIFT"`
+                  or a list like `[ "CTRL" "SHIFT" ]`.
+                  See <https://wezterm.org/config/keys.html> for available modifiers.
+                '';
+                example = "CTRL|SHIFT";
+              };
+
+              action = mkOption {
+                type = types.oneOf [
+                  types.str
+                  (types.attrsOf types.anything)
+                ];
+                description = ''
+                  Action to perform. A string is treated as a no-argument action name
+                  (for example, `"DisableDefaultAssignment"` becomes
+                  `wezterm.action.DisableDefaultAssignment`).
+
+                  An attribute set with a single key is treated as an action constructor:
+                  `{ ActivateTab = 1; }` becomes `wezterm.action.ActivateTab(1)`.
+
+                  For full control, pass a Lua inline value via
+                  `lib.generators.mkLuaInline`, for example
+                  `lib.generators.mkLuaInline "wezterm.action.SendKey({ key = 'a', mods = 'CTRL' })"`.
+                '';
+                example = "ShowDebugOverlay";
+              };
+            };
+          }
+        );
+        default = [ ];
+        example = lib.literalExpression ''
+          [
+            {
+              key = "l";
+              mods = "CTRL|SHIFT";
+              action = "ShowDebugOverlay";
+            }
+            {
+              key = "t";
+              mods = [ "CTRL" "SHIFT" ];
+              action.ActivateTab = 1;
+            }
+            {
+              key = "a";
+              mods = "LEADER|CTRL";
+              action.SendKey = {
+                key = "a";
+                mods = "CTRL";
+              };
+            }
+          ]
+        '';
+        description = ''
+          Key bindings written to `config.keys`.
+          See <https://wezterm.org/config/keys.html>.
+        '';
+      };
+
+      plugins = mkOption {
+        type = types.listOf (
+          types.oneOf [
+            types.package
+            pluginAttributes
+          ]
+        );
+        default = [ ];
+        example = lib.literalExpression ''
+          [
+            pkgs.weztermPlugins.chord
+            {
+              enable = true;
+              settings = {  };
+            }
+          ]
+        '';
+        description = ''
+          List of WezTerm plugins to load. Each entry can be a plugin package,
+          a URL/path, or an attribute set with `source` and optional `settings`
+          (passed as the second argument to `apply_to_config`). Local/store paths
+          are loaded via the `file://` protocol.
+        '';
+      };
+
+      # Set to null to build without shell completions.
+      shellCompletion = mkOption {
+        description = "Shell completions to install. Set to null to build without shell completions.";
+        default = null;
+        example = {
+          bash = true;
+          fish = false;
+          zsh = true;
+        };
+        type = types.nullOr (
+          types.submodule {
+            options = {
+              bash = mkEnableOption "bash shell completion for wezterm";
+              fish = mkEnableOption "fish shell completion for wezterm";
+              zsh = mkEnableOption "zsh shell completion for wezterm";
+            };
+          }
+        );
+      };
+
+      extraConfig = mkOption {
+        type = types.lines;
+        default = "";
+        example = ''
+          wezterm.on("gui-startup", function(cmd)
+            local tab, pane, window = wezterm.mux.spawn_window(cmd or {})
+            window:gui_window():maximize()
+          end)
+        '';
+        description = ''
+          Extra Lua code appended to the system-wide wezterm configuration before
+          `return config`.
+        '';
+      };
+    };
+  };
+in
+{
+  inherit
+    mkAction
+    mkFullScreen
+    mkKeymap
+    mkMods
+    mkPackage
+    mkPluginRequires
+    mkPluginUrl
+    mkSettings
+    mkWeztermConfig
+    weztermOptions
+    ;
+}
diff --git a/pkgs/by-name/we/wezterm/package.nix b/pkgs/by-name/we/wezterm/package.nix
index f303915ebd81..6bc64fc53ea5 100644
--- a/pkgs/by-name/we/wezterm/package.nix
+++ b/pkgs/by-name/we/wezterm/package.nix
@@ -29,6 +29,9 @@
   zlib,
   zstd,
   rcodesign,
+  withBash ? true,
+  withFish ? true,
+  withZsh ? true,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -66,11 +69,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoHash = "sha256-OGJWS4itQIS4zVte7He4LavcveDu1Iig6XMtNUkoN2w=";
 
   nativeBuildInputs = [
-    installShellFiles
     ncurses # tic for terminfo
     pkg-config
     python3
   ]
+  ++ lib.optionals (withBash || withFish || withZsh) [
+    installShellFiles
+  ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     perl
     rcodesign
@@ -106,12 +111,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
     install -Dm644 assets/wezterm.appdata.xml $out/share/metainfo/org.wezfurlong.wezterm.appdata.xml
 
     install -Dm644 assets/shell-integration/wezterm.sh -t $out/etc/profile.d
-    installShellCompletion --cmd wezterm \
-      --bash assets/shell-completion/bash \
-      --fish assets/shell-completion/fish \
-      --zsh assets/shell-completion/zsh
-
     install -Dm644 assets/wezterm-nautilus.py -t $out/share/nautilus-python/extensions
+  ''
+  + lib.optionalString (withBash || withFish || withZsh) ''
+    installShellCompletion --cmd wezterm \
+      ${lib.optionalString withBash "--bash assets/shell-completion/bash"} \
+      ${lib.optionalString withFish "--fish assets/shell-completion/fish"} \
+      ${lib.optionalString withZsh "--zsh assets/shell-completion/zsh"}
   '';
 
   preFixup =
@@ -145,6 +151,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # the headless variant is useful when deploying wezterm's mux server on remote severs
     headless = callPackage ./headless.nix { };
 
+    lib = import ./lib.nix { inherit lib; };
+
+    services.default = {
+      imports = [
+        (lib.modules.importApply ./service.nix { })
+      ];
+      wezterm.package = lib.mkDefault finalAttrs.finalPackage;
+    };
+
     terminfo =
       runCommand "wezterm-terminfo"
         {
diff --git a/pkgs/by-name/we/wezterm/service.nix b/pkgs/by-name/we/wezterm/service.nix
new file mode 100644
index 000000000000..45f66853793f
--- /dev/null
+++ b/pkgs/by-name/we/wezterm/service.nix
@@ -0,0 +1,45 @@
+# Non-module dependencies (`importApply`)
+{ }:
+
+# Service module
+{
+  lib,
+  config,
+  options,
+  ...
+}:
+let
+  inherit (lib) getExe';
+  weztermLib = import ./lib.nix { inherit lib; };
+  cfg = config.wezterm;
+  package = weztermLib.mkPackage cfg;
+in
+{
+  # https://nixos.org/manual/nixos/unstable/#modular-services
+  _class = "service";
+
+  options.wezterm = lib.mkOption {
+    default = { };
+    description = "A GPU-accelerated cross-platform terminal emulator and multiplexer written by @wez and implemented in Rust";
+    type = weztermLib.weztermOptions;
+  };
+
+  config = {
+    process.argv = [
+      (getExe' package "wezterm-mux-server")
+    ];
+  }
+  // lib.optionalAttrs (options ? systemd) {
+    systemd.service = {
+      description = "WezTerm mux server";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+      unitConfig.Documentation = "https://wezterm.org/multiplexing.html";
+      serviceConfig = {
+        DynamicUser = true;
+        Restart = "on-failure";
+        RestartSec = 5;
+      };
+    };
+  };
+}
