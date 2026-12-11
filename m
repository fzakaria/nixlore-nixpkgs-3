From: "Willem Vanhulle" <willemvanhulle@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] bootvine: 0.2.0 -> 0.5.0
Date: Fri, 11 Dec 2026 19:36:17 +0000
Message-ID: <600978.patch.8336b0b14fe0@nixpkgs.nixlore.dev>
In-Reply-To: <600978@nixpkgs.nixlore.dev>
References: <600978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600978/commits/8336b0b14fe0d9acac43eb8dc4b7d2b006b10367
X-GitHub-Login: wvhulle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2705.section.md   |   2 +
 nixos/modules/services/system/bootvine.nix    | 114 ++++++------------
 nixos/tests/bootvine.nix                      |  12 +-
 pkgs/by-name/bo/bootvine/package.nix          |  14 ++-
 4 files changed, 52 insertions(+), 90 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 2a3ad5109485..f59c55f0b1b5 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -38,6 +38,8 @@
 
 - `services.wiki-js.package` has been added and must be explicity set if `system.stateVersion` is older than 27.05, otherwise it defaults to `wiki-js_3`
 
+- `bootvine` was updated to 0.5.0. It now draws with the colours of the terminal it runs on: the keys under `colors` in [](#opt-services.bootvine.settings) take terminal palette indices such as `11`, and `console-palette` was removed. Set the colours themselves with [](#opt-console.colors) or [](#opt-services.kmscon.config). The settings are now written to {file}`/etc/bootvine.toml`, and the units come from the package. `nix run nixpkgs#bootvine -- defaults --format nix` prints every key with its default.
+
 - `runc` was removed from the default runtime list of `podman`. To keep the previous behavior, set `virtualisation.podman.extraRuntimes = [ pkgs.runc ]`.
 
 - `services.prosody.muc.*.roomDefaultPublic` now defaults to `false` instead of `true` to match the upstream Prosody default (`muc_room_default_public`).
diff --git a/nixos/modules/services/system/bootvine.nix b/nixos/modules/services/system/bootvine.nix
index 3d199d021768..b48f8bf0102c 100644
--- a/nixos/modules/services/system/bootvine.nix
+++ b/nixos/modules/services/system/bootvine.nix
@@ -7,61 +7,29 @@
 let
   cfg = config.services.bootvine;
 
-  bootvineExe = lib.getExe cfg.package;
   settingsFormat = pkgs.formats.toml { };
+  hasSettings = cfg.settings != { };
+
+  buildPlatformBootvine =
+    if cfg.package == pkgs.bootvine then
+      pkgs.buildPackages.bootvine # works in cross-compilation scenarios
+    else if pkgs.stdenv.buildPlatform.canExecute pkgs.stdenv.hostPlatform then
+      cfg.package # only works in non-cross-compilation scenarios
+    else
+      null;
 
   configFile =
     let
       uncheckedConfigFile = settingsFormat.generate "bootvine-unchecked.toml" cfg.settings;
-      configChecker =
-        if cfg.package == pkgs.bootvine then
-          pkgs.buildPackages.bootvine # works in cross-compilation scenarios
-        else if pkgs.stdenv.buildPlatform.canExecute pkgs.stdenv.hostPlatform then
-          cfg.package # only works in non-cross-compilation scenarios
-        else
-          null;
     in
-    if configChecker != null then
+    if buildPlatformBootvine != null then
       pkgs.runCommand "bootvine.toml" { } ''
-        ${lib.getExe configChecker} check ${uncheckedConfigFile}
+        ${lib.getExe buildPlatformBootvine} check ${uncheckedConfigFile}
         cp ${uncheckedConfigFile} $out
       ''
     else
       uncheckedConfigFile;
 
-  configArgs = lib.optionalString (cfg.settings != { }) "--config ${configFile}";
-
-  # Draws on its own virtual terminal and switches the console to it.
-  consoleServiceConfig = {
-    Type = "simple";
-    StandardInput = "tty";
-    StandardOutput = "tty";
-    StandardError = "journal";
-    TTYPath = "/dev/tty12";
-    TTYReset = true;
-    TTYVTDisallocate = false;
-  };
-
-  bootService = {
-    description = "Live dependency tree of boot jobs";
-    wantedBy = [ "sysinit.target" ];
-    before = [
-      "display-manager.service"
-      "shutdown.target"
-    ];
-    conflicts = [ "shutdown.target" ];
-    unitConfig = {
-      DefaultDependencies = false;
-      IgnoreOnIsolate = true;
-    };
-    serviceConfig = consoleServiceConfig // {
-      # bootvine starts in the initrd and keeps running in the real root.
-      # When leaving the initrd, systemd kills all remaining processes except
-      # those whose argv[0] starts with `@`. `ExecStart=@<path> <argv0> ...`
-      # is how systemd sets argv[0], so this runs bootvine as `@bootvine`.
-      ExecStart = "@${bootvineExe} @bootvine ${configArgs}";
-    };
-  };
 in
 {
   options.services.bootvine = {
@@ -80,53 +48,41 @@ in
       inherit (settingsFormat) type;
       default = { };
       example = {
-        colors.tree.running-marker = "light-yellow";
+        colors.tree.running-marker = 11;
         timing.keep-final-frame-for = "500ms";
       };
       description = ''
-        Configuration for bootvine. `bootvine defaults --format nix` prints
-        every key with its default. The build fails if `bootvine check`
-        rejects the result (disabled if cfg.package is non-default and
-        cross-compiling).
+        Written to {file}`/etc/bootvine.toml`, in the real root and the
+        initrd. Colours are indices into the palette of the terminal that
+        bootvine draws on. `nix run nixpkgs#bootvine -- defaults --format nix`
+        prints every key with its default. The build fails if `bootvine check` rejects the
+        result (disabled if cfg.package is non-default and cross-compiling).
       '';
     };
   };
 
-  config = lib.mkIf cfg.enable {
-    systemd.services = {
-      bootvine = bootService;
+  config = lib.mkIf cfg.enable (
+    lib.mkMerge [
+      {
+        environment.etc."bootvine.toml" = lib.mkIf hasSettings { source = configFile; };
 
-      bootvine-shutdown = {
-        description = "Live dependency tree of shutdown jobs";
-        wantedBy = [ "shutdown.target" ];
-        before = [ "shutdown.target" ];
-        after = [
-          "bootvine.service"
-          "display-manager.service"
-        ];
-        unitConfig.DefaultDependencies = false;
-        serviceConfig = consoleServiceConfig // {
-          ExecStart = "${bootvineExe} --shutdown ${configArgs}";
-        };
-      };
-    };
-
-    boot.initrd.systemd = {
-      storePaths = [ bootvineExe ] ++ lib.optional (cfg.settings != { }) configFile;
+        boot.kernelParams = [ "systemd.show_status=auto" ];
 
-      services = {
-        bootvine = bootService;
+        systemd = {
+          packages = [ cfg.package ];
+          services.bootvine.wantedBy = [ "sysinit.target" ];
+          services.bootvine-shutdown.wantedBy = [ "shutdown.target" ];
+        };
 
-        systemd-hibernate-resume = {
-          after = [ "systemd-vconsole-setup.service" ];
-          serviceConfig = {
-            ExecStartPre = "-${bootvineExe} open-resume-console";
-            ExecStopPost = "-${bootvineExe} close-resume-console";
-          };
+        boot.initrd.systemd = {
+          packages = [ cfg.package ];
+          storePaths = [ (lib.getExe cfg.package) ];
+          services.bootvine.wantedBy = [ "sysinit.target" ];
+          contents."/etc/bootvine.toml" = lib.mkIf hasSettings { source = configFile; };
         };
-      };
-    };
-  };
+      }
+    ]
+  );
 
   meta.maintainers = with lib.maintainers; [
     tfc
diff --git a/nixos/tests/bootvine.nix b/nixos/tests/bootvine.nix
index 13b0f1bf4b4d..29f384eac6e6 100644
--- a/nixos/tests/bootvine.nix
+++ b/nixos/tests/bootvine.nix
@@ -28,7 +28,7 @@
       services.bootvine = {
         enable = true;
         settings = {
-          colors.tree.running-marker = "light-yellow";
+          colors.tree.running-marker = 11;
           timing.keep-final-frame-for = "500ms";
         };
       };
@@ -39,16 +39,13 @@
         return machine.succeed("cat /sys/class/tty/tty0/active").strip()
 
     def config_file():
-        exec_start = machine.succeed("systemctl show -p ExecStart --value bootvine.service")
-        t.assertIn("--config", exec_start)
-        path = exec_start.split("--config ")[1].split()[0]
-        return machine.succeed(f"cat {path}")
+        return machine.succeed("cat /etc/bootvine.toml")
 
     machine.start()
 
     with subtest("bootvine draws the boot tree in the initrd"):
         machine.wait_for_unit("bootvine.service")
-        t.assertIn("light-yellow", config_file())
+        t.assertIn("running-marker = 11", config_file())
         # The initrd has no grep, so compare in Python.
         retry(lambda _: foreground_terminal() == "tty12", timeout_seconds=30)
         retry(lambda _: "Initrd" in machine.succeed("cat /dev/vcs12"), timeout_seconds=30)
@@ -65,8 +62,7 @@
 
     with subtest("bootvine hands the console over in stage 2"):
         machine.wait_for_unit("multi-user.target")
-        t.assertIn("light-yellow", config_file())
-        machine.fail("test -e /etc/bootvine.toml")
+        t.assertIn("running-marker = 11", config_file())
         machine.wait_until_fails("systemctl is-active bootvine.service", timeout=60)
         journal = machine.succeed("journalctl -b -u bootvine -o cat")
         t.assertIn("handing the console over", journal)
diff --git a/pkgs/by-name/bo/bootvine/package.nix b/pkgs/by-name/bo/bootvine/package.nix
index bb788e9fe5f1..9d9fe7079de8 100644
--- a/pkgs/by-name/bo/bootvine/package.nix
+++ b/pkgs/by-name/bo/bootvine/package.nix
@@ -12,17 +12,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "bootvine";
-  version = "0.2.0";
+  version = "0.5.0";
   __structuredAttrs = true;
 
   src = fetchFromCodeberg {
     owner = "wvhulle";
     repo = "bootvine";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pG3ZNAY7Ykp6zJqF9mZpTuLOSLmOqwjK5u0nFeFs4H8=";
+    hash = "sha256-Uozsvf5lkghSR+jz7nEOkGIZXuEQ+DbdkuFbWIyxMFc=";
   };
 
-  cargoHash = "sha256-hGzxktjQLz/Fa7QayDXIcJdXNBqgkKb6ezPnd3jyRys=";
+  cargoHash = "sha256-e+FFar/afYcDikEt/lWSAuBX/iPJtncWi1rNHnuLWfI=";
 
   cargoBuildFlags = [
     "--bin"
@@ -38,6 +38,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
     systemdLibs
   ];
 
+  postInstall = ''
+    mkdir -p $out/lib/systemd/system
+    cp -r bootvine-systemd/system-files/systemd/{bootvine.service,bootvine-shutdown.service,systemd-hibernate-resume.service.d} \
+      $out/lib/systemd/system/
+    substituteInPlace $(find $out/lib/systemd -type f) \
+      --replace-fail /usr/bin/bootvine $out/bin/bootvine
+  '';
+
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
