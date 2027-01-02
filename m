From: "berker-z" <berker.zor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/marcel: add opt-in desktop integration
Date: Sat, 02 Jan 2027 17:00:59 +0000
Message-ID: <610679.patch.0ebe471bb830@nixpkgs.nixlore.dev>
In-Reply-To: <610679@nixpkgs.nixlore.dev>
References: <610679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610679/commits/0ebe471bb830d0c4b85eb2e502439baeced51d3b
X-GitHub-Login: berker-z
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270102170059.A_cp0lDy7Sxrt_7Wrmb1y2pEAIJYMsn-tNKdeX0WvUo@z>

Assisted-by: OpenAI Codex (GPT-6)
---
 .../manual/release-notes/rl-2705.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/programs/marcel.md              |  32 +++++
 nixos/modules/programs/marcel.nix             | 116 ++++++++++++++++++
 4 files changed, 151 insertions(+)
 create mode 100644 nixos/modules/programs/marcel.md
 create mode 100644 nixos/modules/programs/marcel.nix

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 14bb6a22e7be..d2f191f8ba75 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -24,6 +24,8 @@
 
 - [Musivault](https://github.com/Jeanball/Musivault), a web application to catalog and explore your vinyl and CD collection. Available as [services.musivault](#opt-services.musivault.enable).
 
+- [Marcel](https://github.com/berker-z/marcel), a graphical file manager with a preview pane and opt-in desktop integration. Available as [programs.marcel](#opt-programs.marcel.enable).
+
 - [Nightjar](https://rubylight.de/nightjar/), a game streaming client for Moonlight-compatible hosts. Available as [programs.nightjar](#opt-programs.nightjar.enable).
 
 - [RPCS3](https://rpcs3.net), a PlayStation 3 emulator and debugger. Available as [programs.rpcs3](#opt-programs.rpcs3.enable). It also raises the hard `memlock` limit so RPCS3 can lock the 2 GiB it requests on startup.
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 984b82b90359..8b4d8bec3bb5 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -273,6 +273,7 @@
   ./programs/librepods.nix
   ./programs/lix.nix
   ./programs/localsend.nix
+  ./programs/marcel.nix
   ./programs/mdevctl.nix
   ./programs/mepo.nix
   ./programs/mininet.nix
diff --git a/nixos/modules/programs/marcel.md b/nixos/modules/programs/marcel.md
new file mode 100644
index 000000000000..45ceb3748e88
--- /dev/null
+++ b/nixos/modules/programs/marcel.md
@@ -0,0 +1,32 @@
+# Marcel {#module-programs-marcel}
+
+Marcel is a graphical file manager with a persistent preview pane.
+Set `programs.marcel.enable = true` to install it with the desktop defaults you already use.
+
+`programs.marcel.defaultDirectoryHandler` makes Marcel the default for opening folders.
+`programs.marcel.fileManager1` lets Marcel answer D-Bus requests such as “Show in Folder”.
+A per-user D-Bus service registration can take precedence over the system service.
+
+`programs.marcel.fileChooserPortal` registers Marcel as a backend for the XDG file chooser.
+Set the FileChooser preference in the portal configuration your desktop uses, alongside the preferences for its other portals.
+For example, a Hyprland setup that uses GTK for general portals and Hyprland for screen sharing can use the following configuration.
+
+```nix
+{
+  programs.marcel = {
+    enable = true;
+    defaultDirectoryHandler = true;
+    fileManager1 = true;
+    fileChooserPortal = true;
+  };
+
+  xdg.portal.config.hyprland = {
+    default = [ "gtk" ];
+    "org.freedesktop.impl.portal.ScreenCast" = [ "hyprland" ];
+    "org.freedesktop.impl.portal.FileChooser" = [ "marcel" ];
+  };
+}
+```
+
+Applications that use the XDG file chooser will open Marcel's file picker.
+Firefox uses the portal picker when `widget.use-xdg-desktop-portal.file-picker` is `1`.
diff --git a/nixos/modules/programs/marcel.nix b/nixos/modules/programs/marcel.nix
new file mode 100644
index 000000000000..124a0e6f679e
--- /dev/null
+++ b/nixos/modules/programs/marcel.nix
@@ -0,0 +1,116 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.programs.marcel;
+
+  integratedPackage = pkgs.symlinkJoin {
+    name = "marcel-integrated-${lib.getVersion cfg.package}";
+    paths = [ cfg.package ];
+    nativeBuildInputs = [ pkgs.makeWrapper ];
+    inherit (cfg.package) meta;
+
+    postBuild = ''
+      wrapProgram "$out/bin/marcel-rs" ${
+        lib.escapeShellArgs (
+          lib.optionals cfg.fileManager1 [
+            "--set"
+            "MARCEL_CLAIM_FILE_MANAGER1"
+            "1"
+          ]
+          ++ lib.optionals cfg.fileChooserPortal [
+            "--set"
+            "MARCEL_CLAIM_FILE_CHOOSER"
+            "1"
+          ]
+        )
+      }
+
+      service="$out/share/dbus-1/services/io.github.berker_z.Marcel.service"
+      cp --remove-destination "$(readlink -f "$service")" "$service"
+      substituteInPlace "$service" \
+        --replace-fail "${cfg.package}/bin/marcel-rs" "$out/bin/marcel-rs"
+
+      installService() {
+        local name="$1"
+        install -Dm644 "${cfg.package}/share/marcel/$name.service" \
+          "$out/share/dbus-1/services/$name.service"
+        substituteInPlace "$out/share/dbus-1/services/$name.service" --replace-fail @marcel@ "$out"
+      }
+
+      ${lib.optionalString cfg.fileManager1 ''
+        installService org.freedesktop.FileManager1
+      ''}
+
+      ${lib.optionalString cfg.fileChooserPortal ''
+        installService org.freedesktop.impl.portal.desktop.marcel
+        install -Dm644 "${cfg.package}/share/marcel/marcel.portal" \
+          "$out/share/xdg-desktop-portal/portals/marcel.portal"
+      ''}
+    '';
+  };
+
+  package =
+    if cfg.fileManager1 then
+      lib.hiPrio integratedPackage
+    else if cfg.fileChooserPortal then
+      integratedPackage
+    else
+      cfg.package;
+in
+{
+  options.programs.marcel = {
+    enable = lib.mkEnableOption "the Marcel file manager";
+
+    package = lib.mkPackageOption pkgs "marcel-rs" { };
+
+    defaultDirectoryHandler = lib.mkEnableOption "Marcel as the default application for opening folders";
+
+    fileManager1 = lib.mkEnableOption ''
+      Marcel as the system's session D-Bus service for
+      `org.freedesktop.FileManager1` actions such as “Show in Folder”
+    '';
+
+    fileChooserPortal = lib.mkEnableOption "Marcel's XDG FileChooser backend" // {
+      description = ''
+        Register Marcel as an XDG FileChooser backend. Select it by setting
+        `xdg.portal.config.<desktop>."org.freedesktop.impl.portal.FileChooser"`
+        to `[ "marcel" ]` alongside the desktop's other portal preferences.
+        Use `common` for a desktop that uses the generic portal configuration.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable (
+    lib.mkMerge [
+      {
+        environment.systemPackages = [ package ];
+      }
+
+      (lib.mkIf cfg.defaultDirectoryHandler {
+        xdg.mime.enable = lib.mkDefault true;
+        xdg.mime.defaultApplications."inode/directory" = lib.mkDefault "io.github.berker_z.Marcel.desktop";
+      })
+
+      (lib.mkIf cfg.fileManager1 {
+        services.dbus.packages = lib.mkBefore [ package ];
+      })
+
+      (lib.mkIf cfg.fileChooserPortal {
+        xdg.portal = {
+          enable = lib.mkDefault true;
+          extraPortals = [ package ];
+        };
+      })
+    ]
+  );
+
+  meta = {
+    maintainers = [ lib.maintainers.berker-z ];
+    doc = ./marcel.md;
+  };
+}
