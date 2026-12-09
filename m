From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/tests: added tests for the wezterm module
Date: Wed, 09 Dec 2026 10:45:49 +0000
Message-ID: <599780.patch.cebf33f81ebc@nixpkgs.nixlore.dev>
In-Reply-To: <599780@nixpkgs.nixlore.dev>
References: <599780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599780/commits/cebf33f81ebcb4101791b78c1263b9ce36e52e02
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix |  1 +
 nixos/tests/wezterm.nix   | 56 +++++++++++++++++++++++++++++++++++++++
 2 files changed, 57 insertions(+)
 create mode 100644 nixos/tests/wezterm.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index af6ef0de25b8..03d11c33da4f 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -2042,6 +2042,7 @@ in
   watt = runTest ./watt.nix;
   webhook = runTest ./webhook.nix;
   weblate = runTest ./web-apps/weblate.nix;
+  wezterm = runTest ./wezterm.nix;
   whisparr_2 = runTest {
     imports = [ ./whisparr.nix ];
     _module.args.getPackage = pkgs: pkgs.whisparr_2;
diff --git a/nixos/tests/wezterm.nix b/nixos/tests/wezterm.nix
new file mode 100644
index 000000000000..24c1d6980f6c
--- /dev/null
+++ b/nixos/tests/wezterm.nix
@@ -0,0 +1,56 @@
+{ ... }:
+{
+  name = "wezterm";
+  meta.maintainers = [ ];
+
+  nodes.machine = {
+    programs.wezterm = {
+      enable = true;
+      scrollBar.enable = true;
+      settings = {
+        font_size = 10;
+        color_scheme = "FunForrest";
+        wayland_window_background_blur = false;
+        window_background_image = "/home/ulysses/Pictures/yogul.jpg";
+        window_background_image_hsb = {
+          brightness = 0.1;
+          hue = 1.0;
+          saturation = 1.0;
+        };
+      };
+      extraConfig = ''
+        wezterm.on("gui-startup", function(cmd)
+          local tab, pane, window = wezterm.mux.spawn_window(cmd or {})
+          window:gui_window():perform_action(wezterm.action.ToggleFullScreen, pane)
+        end)
+      '';
+    };
+  };
+
+  testScript = ''
+    start_all()
+    machine.wait_for_unit("multi-user.target")
+
+    config = machine.succeed("cat /etc/xdg/wezterm/wezterm.lua")
+    print(config)
+
+    assert 'local wezterm = require("wezterm")' in config
+    assert "local config = wezterm.config_builder()" in config
+    assert 'config["font_size"] = 10' in config
+    assert 'config["color_scheme"] = "FunForrest"' in config
+    assert 'config["wayland_window_background_blur"] = false' in config
+    assert 'config["enable_scroll_bar"] = true' in config
+    assert 'config["window_background_image"] = "/home/ulysses/Pictures/yogul.jpg"' in config
+    assert 'config["window_background_image_hsb"] =' in config
+    assert '["brightness"] = 0.1' in config
+    assert '["hue"] = 1' in config
+    assert '["saturation"] = 1' in config
+    assert 'wezterm.on("gui-startup", function(cmd)' in config
+    assert "window:gui_window():perform_action(wezterm.action.ToggleFullScreen, pane)" in config
+    assert config.rstrip().endswith("return config")
+
+    # Verify wezterm is installed.
+    machine.succeed("command -v wezterm")
+    machine.succeed("wezterm --version")
+  '';
+}
