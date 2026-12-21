From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/uwsm: init
Date: Mon, 21 Dec 2026 10:50:42 +0000
Message-ID: <605432.patch.0a2b435b7f80@nixpkgs.nixlore.dev>
In-Reply-To: <605432@nixpkgs.nixlore.dev>
References: <605432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605432/commits/0a2b435b7f80dd7a00e908a4cfab5391a2d7ba20
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/tests/all-tests.nix        |  1 +
 nixos/tests/uwsm.nix             | 45 ++++++++++++++++++++++++++++++++
 pkgs/by-name/uw/uwsm/package.nix |  2 ++
 3 files changed, 48 insertions(+)
 create mode 100644 nixos/tests/uwsm.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 279c554b701e..f2beee8256ae 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1996,6 +1996,7 @@ in
   utils = pkgs.callPackage ./utils { inherit runTest; };
   utmp = runTest ./utmp.nix;
   uwsgi = runTest ./uwsgi.nix;
+  uwsm = runTest ./uwsm.nix;
   v2ray = runTest ./v2ray.nix;
   valkey = runTest {
     imports = [ ./redis.nix ];
diff --git a/nixos/tests/uwsm.nix b/nixos/tests/uwsm.nix
new file mode 100644
index 000000000000..040213bf4e1b
--- /dev/null
+++ b/nixos/tests/uwsm.nix
@@ -0,0 +1,45 @@
+{ pkgs, lib, ... }:
+{
+  name = "uwsm";
+  meta.maintainers = with lib.maintainers; [ yiyu ];
+
+  nodes.machine = {
+    imports = [ ./common/user-account.nix ];
+    services.getty.autologinUser = "alice";
+
+    programs.sway.enable = true;
+    programs.uwsm = {
+      enable = true;
+      waylandCompositors.sway = {
+        prettyName = "Sway";
+        binPath = "/run/current-system/sw/bin/sway";
+      };
+    };
+
+    # The GLES2 renderer of wlroots does not work in the VM
+    environment.variables.WLR_RENDERER = "pixman";
+
+    programs.bash.loginShellInit = ''
+      if [ "$(tty)" = /dev/tty1 ]; then
+        exec uwsm start -- sway-uwsm.desktop
+      fi
+    '';
+  };
+
+  testScript = ''
+    machine.wait_for_unit("user@1000.service")
+    machine.wait_until_succeeds("systemctl --user --machine=alice@ is-active graphical-session.target")
+
+    env = machine.succeed("systemctl --user --machine=alice@ show-environment")
+    assert "WAYLAND_DISPLAY=" in env, "uwsm did not export the session environment"
+    for guard in ["__ETC_PROFILE_DONE", "__NIXOS_SET_ENVIRONMENT_DONE"]:
+        assert f"{guard}=" not in env, f"{guard} leaked into the user manager"
+
+    # A login shell of a user service with a minimal PATH sets up the environment
+    machine.succeed(
+        "systemd-run --user --machine=alice@ --wait --collect --pipe"
+        " --setenv=PATH=${lib.makeBinPath [ pkgs.coreutils ]}"
+        " ${lib.getExe pkgs.bashInteractive} -lc 'command -v sway'"
+    )
+  '';
+}
diff --git a/pkgs/by-name/uw/uwsm/package.nix b/pkgs/by-name/uw/uwsm/package.nix
index b59e8fd97d4e..5e8e4b4fc9b8 100644
--- a/pkgs/by-name/uw/uwsm/package.nix
+++ b/pkgs/by-name/uw/uwsm/package.nix
@@ -9,6 +9,7 @@
   pkg-config,
   fetchpatch,
   nix-update-script,
+  nixosTests,
   bash,
   dmenu,
   libnotify,
@@ -91,6 +92,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     updateScript = nix-update-script { };
+    tests.nixos = nixosTests.uwsm;
   };
 
   meta = {
