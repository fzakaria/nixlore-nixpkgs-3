From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/programs/kopia: init
Date: Sun, 03 May 2026 02:15:55 +0000
Message-ID: <516018.patch.d509e59ab30d@nixpkgs.nixlore.dev>
In-Reply-To: <516018@nixpkgs.nixlore.dev>
References: <516018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516018/commits/d509e59ab30d4b4b7dfc97aa27116c56fac430e0
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2705.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/programs/kopia.nix              | 95 +++++++++++++++++++
 3 files changed, 98 insertions(+)
 create mode 100644 nixos/modules/programs/kopia.nix

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 57183797a509..bc3c017e1124 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -16,6 +16,8 @@
 
 - [Edgepad](https://github.com/assembledev/edgepad), a touchpad edge gesture daemon. Available as [services.edgepad](#opt-services.edgepad.enable).
 
+- [kopia](https://kopia.io), a fast and secure open-source backup tool. Available as [programs.kopia](#opt-programs.kopia.enable).
+
 - [LiberaForms](https://liberaforms.org), a libre software tool for creating online forms. Available as [services.liberaforms](#opt-services.liberaforms.enable).
 
 - [Musivault](https://github.com/Jeanball/Musivault), a web application to catalog and explore your vinyl and CD collection. Available as [services.musivault](#opt-services.musivault.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 9aa75d68218f..d688dc6741fa 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -266,6 +266,7 @@
   ./programs/kclock.nix
   ./programs/kde-pim.nix
   ./programs/kdeconnect.nix
+  ./programs/kopia.nix
   ./programs/kubeswitch.nix
   ./programs/ladybird.nix
   ./programs/lazygit.nix
diff --git a/nixos/modules/programs/kopia.nix b/nixos/modules/programs/kopia.nix
new file mode 100644
index 000000000000..a261501d31d8
--- /dev/null
+++ b/nixos/modules/programs/kopia.nix
@@ -0,0 +1,95 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.programs.kopia;
+  needsWrapper = cfg.systemdProperties != [ ];
+  kopiaFinal =
+    if !needsWrapper then
+      cfg.package
+    else
+      pkgs.symlinkJoin {
+        name = "kopia-wrapped";
+        meta.mainProgram = "kopia";
+        paths = [
+          (pkgs.writeShellScriptBin "kopia" ''
+            # --pty gives kopia a real tty (colours, progress bars); --pipe lets
+            # kopia detect non-interactive context when output is redirected.
+            _sd_tty=--pipe
+            [ -t 1 ] && _sd_tty=--pty
+
+            # Root has no user manager; use the system manager instead.
+            _sd_scope=--user
+            [ "$(${pkgs.coreutils}/bin/id -u)" = "0" ] && _sd_scope=
+
+            exec ${config.systemd.package}/bin/systemd-run $_sd_scope --collect --quiet --same-dir --service-type=exec --wait "$_sd_tty" --unit="kopia-$$" \
+              ${lib.concatStringsSep " \\\n  " (map (p: "--property=${p}") cfg.systemdProperties)} \
+              -- ${lib.escapeShellArg "${lib.getExe cfg.package}"} "$@"
+          '')
+          cfg.package # preserves completions, manpages, etc.
+        ];
+      };
+in
+{
+  options.programs.kopia = {
+    enable = lib.mkEnableOption "kopia, a fast and secure open-source backup/restore tool";
+
+    package = lib.mkPackageOption pkgs "kopia" { };
+
+    systemdProperties = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
+      default = [ ];
+      example = [
+        "Nice=10"
+        "IOSchedulingClass=idle"
+        "IOWeight=50"
+        "CPUWeight=50"
+      ];
+      description = ''
+        systemd service properties to apply to each kopia invocation, passed as
+        `--property=` flags to {manpage}`systemd-run(1)`. See
+        {manpage}`systemd.exec(5)` and {manpage}`systemd.resource-control(5)`
+        for available properties.
+
+        This requires systemd. Non-root invocations use the user manager
+        (present in standard desktop and SSH logins, absent in some containers);
+        root uses the system manager.
+      '';
+    };
+
+    ui = {
+      enable = lib.mkEnableOption "KopiaUI, the Electron-based GUI for kopia";
+
+      package = lib.mkPackageOption pkgs "kopia-ui" { };
+    };
+  };
+
+  config = lib.mkMerge [
+    (lib.mkIf cfg.enable {
+      environment.systemPackages = [ kopiaFinal ];
+    })
+    (lib.mkIf cfg.ui.enable {
+      environment.systemPackages = [
+        # Wrap rather than override kopia= to avoid rebuilding the electron app
+        # every time wrapper options change.
+        (
+          if !needsWrapper then
+            cfg.ui.package
+          else
+            pkgs.symlinkJoin {
+              name = "kopia-ui-wrapped";
+              nativeBuildInputs = [ pkgs.makeWrapper ];
+              paths = [ cfg.ui.package ];
+              postBuild = ''
+                wrapProgram $out/bin/kopia-ui \
+                  --set-default KOPIA_EXECUTABLE ${lib.getExe kopiaFinal}
+              '';
+            }
+        )
+      ];
+    })
+  ];
+}
