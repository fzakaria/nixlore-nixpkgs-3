From: "wucke13" <wucke13+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/linuxcnc: init module
Date: Sat, 25 Apr 2026 13:03:13 +0000
Message-ID: <513364.patch.4723cb28b3b9@nixpkgs.nixlore.dev>
In-Reply-To: <513364@nixpkgs.nixlore.dev>
References: <513364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513364/commits/4723cb28b3b9b117717215e9ea36d70aae954c76
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260425130313.bB4qcVN91UZUIuUOa1x5nga-xPhepkDaLrr_ws49How@z>

Add a LinuxCNC module for real-time control of CNC machines from NixOS.

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
Signed-off-by: wucke13 <wucke13+github@gmail.com>
---
 doc/release-notes/rl-2705.section.md |   2 +
 nixos/modules/module-list.nix        |   1 +
 nixos/modules/programs/linuxcnc.nix  |  43 ++++++++
 nixos/tests/all-tests.nix            |   1 +
 nixos/tests/linuxcnc.nix             | 154 +++++++++++++++++++++++++++
 pkgs/by-name/li/linuxcnc/package.nix |   2 +
 6 files changed, 203 insertions(+)
 create mode 100644 nixos/modules/programs/linuxcnc.nix
 create mode 100644 nixos/tests/linuxcnc.nix

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 5592ab3217dc..731a9f7eed93 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -43,6 +43,8 @@
 
 - `godot-mono` now supports using a dotnet version other than the one it was built with. To do so, override `useDotnetFromEnv` to `true` in the package and add your desired dotnet version (or versions using `dotnetCorePackages.combinePackages`) to your build time environment, e.g. in `stdenv.mkDerivation`'s `nativeBuildInputs`.
 
+- A LinuxCNC module has been added. This provides a notable alternative to Debian based distros for CNC machine control.
+
 ## Nixpkgs Library {#sec-nixpkgs-release-27.05-lib}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 60de0e6262b4..df08f65ee10c 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -272,6 +272,7 @@
   ./programs/less.nix
   ./programs/liboping.nix
   ./programs/librepods.nix
+  ./programs/linuxcnc.nix
   ./programs/lix.nix
   ./programs/localsend.nix
   ./programs/mdevctl.nix
diff --git a/nixos/modules/programs/linuxcnc.nix b/nixos/modules/programs/linuxcnc.nix
new file mode 100644
index 000000000000..6904a53abbd1
--- /dev/null
+++ b/nixos/modules/programs/linuxcnc.nix
@@ -0,0 +1,43 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.programs.linuxcnc;
+in
+{
+  meta.maintainers = with lib.maintainers; [ wucke13 ];
+
+  options.programs.linuxcnc = {
+
+    enable = lib.options.mkEnableOption "linuxcnc";
+
+    package = (lib.options.mkPackageOption pkgs "linuxcnc" { }) // {
+      apply = p: p.override { enableSetuidWrapperRedirection = true; };
+    };
+
+  };
+
+  config = lib.mkIf cfg.enable {
+    security.wrappers = lib.mkIf cfg.enable (
+      lib.attrsets.genAttrs' cfg.package.setuidApps (program: {
+        name = "linuxcnc-${program}";
+        value = {
+          owner = "root";
+          group = "root";
+          inherit program;
+          setuid = true;
+          source = lib.meta.getExe' cfg.package "${program}-nosetuid";
+        };
+      })
+    );
+
+    environment.systemPackages = [
+      cfg.package
+      pkgs.iptables
+    ];
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 279c554b701e..0c65703f9a50 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1056,6 +1056,7 @@ in
   linkding-postgres = runTest ./web-apps/linkding-postgres.nix;
   linkwarden = runTest ./web-apps/linkwarden.nix;
   linux-builder-vz-store-gc = runTest ./linux-builder-vz-store-gc.nix;
+  linuxcnc = runTest ./linuxcnc.nix;
   listmonk = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./listmonk.nix { };
   litellm = runTest ./litellm.nix;
   litestream = runTest ./litestream.nix;
diff --git a/nixos/tests/linuxcnc.nix b/nixos/tests/linuxcnc.nix
new file mode 100644
index 000000000000..e42fb6a2858b
--- /dev/null
+++ b/nixos/tests/linuxcnc.nix
@@ -0,0 +1,154 @@
+{ hostPkgs, ... }:
+{
+  name = "linuxcnc";
+
+  nodes.machine =
+    { nodes, pkgs, ... }:
+    let
+      user = nodes.machine.users.users.alice;
+    in
+    {
+      imports = [
+        ./common/user-account.nix
+        ./common/x11.nix
+      ];
+      test-support.displayManager.auto.user = user.name;
+      virtualisation.memorySize = 4096;
+
+      programs.linuxcnc.enable = true;
+      environment = {
+        variables.LINUXCNC_FORCE_REALTIME = "1";
+        systemPackages = [ pkgs.xdotool ];
+      };
+    };
+
+  enableOCR = true;
+
+  testScript =
+    { nodes, ... }:
+    let
+      user = nodes.machine.users.users.alice;
+    in
+    ''
+      import shlex
+      from datetime import timedelta
+
+      machine.wait_for_x()
+
+      # required so that wait_for_window can access alice's X session
+      machine.succeed("xauth merge ~${user.name}/.Xauthority")
+
+      def spawn_as_user(command: str):
+        command += " >&2 &"
+        escaped_command = shlex.quote(command)
+        machine.succeed(f"su - ${user.name} -c -- {escaped_command}")
+
+      def window_close():
+        machine.succeed("xdotool getactivewindow windowquit")
+
+      def window_maximize():
+        machine.succeed("xdotool getactivewindow windowsize --sync 100% 100%")
+
+      screenshot_counter: int = 0
+      def screenshot(name: str):
+        global screenshot_counter
+        machine.screenshot(f"{screenshot_counter:02d}-{name}")
+        screenshot_counter += 1
+
+
+      with subtest("Test latency-test"):
+        spawn_as_user("latency-test")
+        machine.wait_for_window("LinuxCNC / HAL Latency Test")
+        machine.wait_for_text("Let this test run for a few minutes")
+        machine.wait_for_text("Reset Statistics")
+        screenshot("latency-test")
+        window_close()
+        machine.wait_until_fails("pgrep rtapi_app")
+
+      with subtest("Test latency-histogram"):
+        spawn_as_user("latency-histogram")
+        machine.wait_for_window("latency-histogram")
+        machine.wait_for_text("ylogscale")
+        machine.wait_for_text("binsize")
+        screenshot("latency-histogram")
+        window_close()
+        machine.wait_until_fails("pgrep rtapi_app")
+
+      with subtest("Test latency-plot"):
+        spawn_as_user("latency-plot")
+        machine.wait_for_window("latency-plot")
+        window_maximize()
+        machine.wait_for_text("Latency \\S+ vs Time \\S+")
+        machine.wait_for_text("Pts")
+        screenshot("latency-plot")
+        window_close()
+        machine.wait_until_fails("pgrep rtapi_app")
+
+
+      with subtest("Test LinuxCNC configuration selector"):
+        spawn_as_user("linuxcnc")
+        machine.wait_for_window("LinuxCNC Configuration Selector")
+        window_maximize()
+        machine.wait_for_text("Welcome to LinuxCNC.")
+        screenshot("linuxcnc-configuration-selector")
+
+      with subtest("Test copy to new AXIS config"):
+        machine.send_key("ret")
+        machine.wait_for_text("Would you like to copy the")
+        machine.send_key("ret")
+        machine.wait_for_text("The configuration file has been copied to")
+        machine.send_key("ret")
+
+      with subtest("Test AXIS GUI"):
+        # The "AXIS Manual Toolchanger" window will appear briefly
+        machine.wait_for_window("^axis.ngc")
+        window_maximize()
+        machine.wait_for_text("ESTOP")
+        screenshot("linuxcnc-axis")
+
+        # Basic test of AXIS
+        machine.send_key("f1") # toggle e-stop
+        machine.wait_for_text("OFF")
+        machine.send_key("f2") # toggle machine power to on
+        machine.wait_for_text("ON")
+        machine.send_key("f4") # switch from Preview to DRO
+        machine.send_key("ctrl-home") # home all axes
+        machine.sleep(duration=timedelta(seconds=5)) # wait until homing is at least started
+        machine.wait_for_text("X:\\s+0.0000") # wait until homing is done
+        machine.wait_for_text("Y:\\s+0.0000")
+        machine.wait_for_text("Z:\\s+0.0000")
+        machine.send_key("f5") # switch from Manual Control to MDI
+        machine.send_chars("G0 X.1337 Y.42 Z-.13\n") # go to specific coordinates
+        machine.wait_for_text("0.1337") # wait until machine reached desired X coordinate
+        screenshot("linuxcnc-axis-moved-mdi-dro")
+        machine.send_key("f4") # switch from DRO to Preview
+        machine.sleep(duration=timedelta(seconds=5)) # avoid the keys beeing eaten
+        machine.send_key("f3") # switch from MDI to Manual Control
+        machine.wait_for_text("Touch off") # wait for Manual Control to be rendered
+        screenshot("linuxcnc-axis-moved-manual-control-preview")
+
+      with subtest("Test image-to-gcode"):
+        machine.copy_from_host("${hostPkgs.nixos-icons}/share/icons/hicolor/128x128/apps/nix-snowflake.png",
+          "/home/${user.name}/linuxcnc/nc_files/test-image.png")
+        machine.send_key("o")
+        machine.wait_for_window("Open")
+        machine.send_chars("test-image.png\n")
+        machine.send_key("ret")
+        machine.wait_for_window("Image to G-code")
+        screenshot("linuxcnc-axis-image-to-gcode")
+        machine.send_key("ret")
+        machine.wait_for_text("M3")
+        machine.wait_for_text("P3")
+        screenshot("linuxcnc-axis-image-to-gcode-preview")
+
+      with subtest("Test shutdown AXIS"):
+        window_close()
+        machine.wait_for_text("Do you really want to close LinuxCNC?")
+        machine.send_key("tab")
+        machine.send_key("ret")
+        machine.wait_until_fails("pgrep rtapi_app")
+
+
+      machine.shutdown()
+    '';
+}
diff --git a/pkgs/by-name/li/linuxcnc/package.nix b/pkgs/by-name/li/linuxcnc/package.nix
index 077c4eb03afc..e59a9cf6c41f 100644
--- a/pkgs/by-name/li/linuxcnc/package.nix
+++ b/pkgs/by-name/li/linuxcnc/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  nixosTests,
 
   fetchurl,
   fetchFromGitHub,
@@ -381,6 +382,7 @@ stdenv.mkDerivation (finalAttrs: {
   passthru = {
     inherit pythonEnv;
     inherit (finalAttrs) setuidApps;
+    tests.nixos-module = nixosTests.linuxcnc;
   };
 
   meta = {
