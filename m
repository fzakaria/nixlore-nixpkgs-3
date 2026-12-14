From: "different-error" <tundra.louse2584@eagereverest.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/nordvpn: add gui.enable option
Date: Mon, 14 Dec 2026 04:31:54 +0000
Message-ID: <602182.patch.631f39e6ee52@nixpkgs.nixlore.dev>
In-Reply-To: <602182@nixpkgs.nixlore.dev>
References: <602182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602182/commits/631f39e6ee528eb51a9e42e80bcddcceb822e56e
X-GitHub-Login: different-error
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Defaults to true. Installs nordvpn-gui and enables
hardware.graphics.enable, which the GUI needs to run.

Also add tests for the option and a release note.

Assisted-by: Claude Code (Claude Sonnet 5.5)
---
 doc/release-notes/rl-2705.section.md          |  2 +-
 nixos/modules/services/networking/nordvpn.nix | 13 ++--
 nixos/tests/nordvpn.nix                       | 70 +++++++++++++++++--
 3 files changed, 73 insertions(+), 12 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 7df30a6a222d..48cac3060b3e 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -72,7 +72,7 @@
 
 - `godot-mono` now supports using a dotnet version other than the one it was built with. To do so, override `useDotnetFromEnv` to `true` in the package and add your desired dotnet version (or versions using `dotnetCorePackages.combinePackages`) to your build time environment, e.g. in `stdenv.mkDerivation`'s `nativeBuildInputs`.
 
-- `nordvpn` now supports Meshnet.
+- `nordvpn` now supports Meshnet. The new `nordvpn.gui.enable` option (default `true`) installs `nordvpn-gui` and enables the graphics drivers that its Flutter UI requires. Set the option to `false` for a CLI-only setup.
 
 ## Nixpkgs Library {#sec-nixpkgs-release-27.05-lib}
 
diff --git a/nixos/modules/services/networking/nordvpn.nix b/nixos/modules/services/networking/nordvpn.nix
index e0fae6562fd1..052af2e62834 100644
--- a/nixos/modules/services/networking/nordvpn.nix
+++ b/nixos/modules/services/networking/nordvpn.nix
@@ -35,16 +35,16 @@ let
     in
     pkgs.symlinkJoin {
       inherit (cfg.package) pname version meta;
-      paths = [
-        cli
-        cfg.package.gui
-      ];
+      paths = [ cli ] ++ lib.optional cfg.gui.enable cfg.package.gui;
     };
 in
 {
   options.services.nordvpn = {
-    enable = lib.mkEnableOption "Enable NordVPN";
+    enable = lib.mkEnableOption "NordVPN";
     package = lib.mkPackageOption pkgs "nordvpn" { };
+    gui.enable = lib.mkEnableOption "the NordVPN GUI" // {
+      default = true;
+    };
     user = lib.mkOption {
       type = lib.types.str;
       default = defaultUser;
@@ -65,6 +65,9 @@ in
 
   config = lib.mkIf cfg.enable {
 
+    # the flutter gui does not start without graphics support
+    hardware.graphics.enable = lib.mkIf cfg.gui.enable true;
+
     # create the default user if that's the one used
     users.users = lib.mkIf (cfg.user == defaultUser) {
       ${defaultUser} = {
diff --git a/nixos/tests/nordvpn.nix b/nixos/tests/nordvpn.nix
index 18d9c5be17d7..5d92486b0630 100644
--- a/nixos/tests/nordvpn.nix
+++ b/nixos/tests/nordvpn.nix
@@ -2,6 +2,7 @@
 {
   name = "nordvpn";
   meta.maintainers = pkgs.nordvpn.meta.maintainers;
+  enableOCR = true;
   nodes =
     let
       commonConfig = user: {
@@ -17,6 +18,8 @@
           linger = true;
         };
 
+        virtualisation.memorySize = 2048;
+
         # norduserd reads DBUS_SESSION_BUS_ADDRESS which the
         # desktopManager sets on user session creation (i.e. login)
         services.xserver.enable = true;
@@ -30,6 +33,28 @@
     in
     {
       nada = { ... }: { };
+      # no desktop: nothing but the nordvpn module can enable graphics here
+      withGui =
+        { ... }:
+        {
+          users.users.alice = {
+            extraGroups = [ "nordvpn" ];
+            isNormalUser = true;
+          };
+          services.nordvpn.enable = true;
+        };
+      noGui =
+        { ... }:
+        {
+          users.users.alice = {
+            extraGroups = [ "nordvpn" ];
+            isNormalUser = true;
+          };
+          services.nordvpn = {
+            enable = true;
+            gui.enable = false;
+          };
+        };
       basic =
         { ... }:
         lib.recursiveUpdate {
@@ -94,9 +119,10 @@
     def is_in_allowed(s):
       assert s in ALLOWED, f"{s} is not in ALLOWED"
 
-    class UserGroupTestCase:
-      def __init__(self, machine, machine_user, nordvpn_user, nordvpn_group):
+    class NordvpnTestCase:
+      def __init__(self, machine, machine_user, nordvpn_user, nordvpn_group, check_gui=False):
         self.machine = machine
+        self.check_gui = check_gui
 
         self.machine_user = machine_user
         self.nordvpn_user = NORDVPN if nordvpn_user is None else nordvpn_user
@@ -127,6 +153,9 @@
         self.verify_fileshare_socket()
         self.verify_nonmember_service()
 
+        if self.check_gui:
+          self.verify_gui_launches()
+
         self.machine.shutdown()
 
       def verify_nordvpn_user(self):
@@ -230,6 +259,18 @@
         self.machine.fail(f"test -e /tmp/{uid}-norduserd.sock")
         self.machine.fail("sudo -u mallory nordvpn status")
 
+      def verify_gui_launches(self):
+        user = self.machine_user
+        gui_path = "/run/current-system/sw/bin/nordvpn-gui"
+        # starts inside the user's session and inherits its display variables
+        self.machine.succeed(f"systemd-run --user -M {user}@ --unit=nordvpn-gui {gui_path}")
+        try:
+          # first launch shows the consent screen or the login screen
+          self.machine.wait_for_text("We value your privacy|Log in", timeout=120)
+          self.machine.succeed(f"pgrep -u {user} -f nordvpn-gui")
+        finally:
+          self.machine.screenshot("nordvpn-gui")
+
       def __verify_group_and_permissions(self, path, perm):
         # has the correct group
         actual_group, actual_perm = self.machine.succeed(
@@ -241,10 +282,10 @@
         assert actual_perm == perm, f"expected {path} permission {perm}, got {actual_perm}"
 
     test_cases = [
-      UserGroupTestCase(basic, machine_user=ALICE, nordvpn_user=None,  nordvpn_group=None),
-      UserGroupTestCase(userOnly, machine_user=BOB, nordvpn_user=BOB, nordvpn_group=None),
-      UserGroupTestCase(groupOnly, machine_user=ALICE, nordvpn_user=None,  nordvpn_group=BOB),
-      UserGroupTestCase(userAndGroup, machine_user=BOB, nordvpn_user=BOB, nordvpn_group=BOB),
+      NordvpnTestCase(basic, machine_user=ALICE, nordvpn_user=None,  nordvpn_group=None, check_gui=True),
+      NordvpnTestCase(userOnly, machine_user=BOB, nordvpn_user=BOB, nordvpn_group=None),
+      NordvpnTestCase(groupOnly, machine_user=ALICE, nordvpn_user=None,  nordvpn_group=BOB),
+      NordvpnTestCase(userAndGroup, machine_user=BOB, nordvpn_user=BOB, nordvpn_group=BOB),
     ]
 
     # NADA
@@ -253,8 +294,25 @@
     nada.fail("nordvpnd")
     nada.fail("nordvpn")
     nada.fail("norduserd")
+    nada.fail("command -v nordvpn-gui")
     nada.shutdown()
 
+    # GUI is on by default and brings graphics with it
+    withGui.start()
+    withGui.wait_for_unit("multi-user.target", timeout=60)
+    withGui.succeed("command -v nordvpn")
+    withGui.succeed("command -v nordvpn-gui")
+    withGui.succeed("test -e /run/opengl-driver")
+    withGui.shutdown()
+
+    # opting out of gui does not include graphics drivers
+    noGui.start()
+    noGui.wait_for_unit("nordvpnd", timeout=60)
+    noGui.succeed("command -v nordvpn")
+    noGui.fail("command -v nordvpn-gui")
+    noGui.fail("test -e /run/opengl-driver")
+    noGui.shutdown()
+
     for test_case in test_cases:
       test_case.run()
   '';
