From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] nixos/tests: added tests for the wezterm module
Date: Wed, 09 Dec 2026 10:45:52 +0000
Message-ID: <599780.patch.9defaa0cf9a1@nixpkgs.nixlore.dev>
In-Reply-To: <599780@nixpkgs.nixlore.dev>
References: <599780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599780/commits/9defaa0cf9a17a84702ec4de0e7130207b1ba0f6
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix |  1 +
 nixos/tests/wezterm.nix   | 93 +++++++++++++++++++++++++++++++++++++++
 2 files changed, 94 insertions(+)
 create mode 100644 nixos/tests/wezterm.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 945eb45b44ae..3c8dddcc7c18 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -2050,6 +2050,7 @@ in
   watt = runTest ./watt.nix;
   webhook = runTest ./webhook.nix;
   weblate = runTest ./web-apps/weblate.nix;
+  wezterm = runTest ./wezterm.nix;
   whisparr_2 = runTest {
     imports = [ ./whisparr.nix ];
     _module.args.getPackage = pkgs: pkgs.whisparr_2;
diff --git a/nixos/tests/wezterm.nix b/nixos/tests/wezterm.nix
new file mode 100644
index 000000000000..11a2c2c92922
--- /dev/null
+++ b/nixos/tests/wezterm.nix
@@ -0,0 +1,93 @@
+{ lib, ... }:
+{
+  name = "wezterm";
+  meta.maintainers = [ ];
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      programs.wezterm = {
+        enable = true;
+        enableMuxServer = true;
+        fullScreen = true;
+        scrollBar.enable = true;
+        plugins = [ pkgs.weztermPlugins.chord ];
+        settings = {
+          font_size = 10;
+          color_scheme = "FunForrest";
+          wayland_window_background_blur = false;
+          window_background_image = "/home/ulysses/Pictures/yogul.jpg";
+          window_background_image_hsb = {
+            brightness = 0.1;
+            hue = 1.0;
+            saturation = 1.0;
+          };
+        };
+      };
+    };
+
+  testScript =
+    { nodes, ... }:
+    let
+      cfg = nodes.machine.programs.wezterm;
+      chord = builtins.head cfg.plugins;
+      weztermWithPlugins = nodes.machine.programs.wezterm.package.withPlugins [ chord ];
+    in
+    ''
+      start_all()
+      machine.wait_for_unit("multi-user.target")
+
+      config = machine.succeed("cat /etc/xdg/wezterm/wezterm.lua")
+      print(config)
+
+      with subtest("generated config contains expected settings"):
+          assert 'local wezterm = require("wezterm")' in config
+          assert "local config = wezterm.config_builder()" in config
+          assert 'config["font_size"] = 10' in config
+          assert 'config["color_scheme"] = "FunForrest"' in config
+          assert 'config["wayland_window_background_blur"] = false' in config
+          assert 'config["enable_scroll_bar"] = true' in config
+          assert 'config["window_background_image"] = "/home/ulysses/Pictures/yogul.jpg"' in config
+          assert 'config["window_background_image_hsb"] =' in config
+          assert '["brightness"] = 0.1' in config
+          assert '["hue"] = 1' in config
+          assert '["saturation"] = 1' in config
+          assert 'wezterm.on("gui-startup", function(cmd)' in config
+          assert "window:gui_window():perform_action(wezterm.action.ToggleFullScreen, pane)" in config
+          assert config.rstrip().endswith("return config")
+
+      with subtest("plugin package is built correctly"):
+          machine.succeed("test -f ${chord}/plugin/init.lua")
+
+      with subtest("withPlugins exposes the plugin in share/wezterm/plugins"):
+          machine.succeed("test -L ${weztermWithPlugins}/share/wezterm/plugins/chord")
+          machine.succeed("test -f ${weztermWithPlugins}/share/wezterm/plugins/chord/plugin/init.lua")
+
+      with subtest("plugin is integrated into the generated config"):
+          assert 'wezterm.plugin.require("file://${chord}")' in config
+          assert "apply_to_config(config)" in config
+
+      with subtest("wezterm can load the generated configuration"):
+          machine.succeed(
+              "WEZTERM_CONFIG_FILE=/etc/xdg/wezterm/wezterm.lua "
+              "wezterm --config-file /etc/xdg/wezterm/wezterm.lua show-keys --lua > /tmp/show-keys.lua"
+          )
+          machine.succeed("test -s /tmp/show-keys.lua")
+
+      with subtest("wezterm is installed"):
+          machine.succeed("command -v wezterm")
+          machine.succeed("wezterm --version")
+
+      with subtest("wezterm mux server modular service is running"):
+          status, out = machine.execute("systemctl status wezterm-mux-server.service --no-pager")
+          print(out)
+          logs = machine.succeed("journalctl -u wezterm-mux-server.service --no-pager -n 200 || true")
+          print(logs)
+          # Verify the service is executable as intended (start it explicitly so the
+          # test remains diagnostic even if target wiring differs).
+          machine.succeed("systemctl start wezterm-mux-server.service")
+          machine.wait_for_unit("wezterm-mux-server.service")
+          machine.succeed("systemctl is-active --quiet wezterm-mux-server.service")
+          machine.wait_until_succeeds("pgrep -af wezterm-mux-server")
+    '';
+}
