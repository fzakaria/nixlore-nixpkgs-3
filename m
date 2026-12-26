From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/fprintd: only accept fingerprints in logins and lockers by default
Date: Sat, 26 Dec 2026 22:56:51 +0000
Message-ID: <607808.patch.312bc72278a0@nixpkgs.nixlore.dev>
In-Reply-To: <607808@nixpkgs.nixlore.dev>
References: <607808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607808/commits/312bc72278a022f1eb10a8754d53382058f32068
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enabling fprintd made a fingerprint sufficient in almost every PAM
service. So a program that ran sudo in the background could get root
when the user touched the reader for another reason (CVE-2024-37408).

Mark the PAM services of login screens and screen lockers with the new
internal option `ensuresUserAttention`. `services.fprintd.enablePam` now
only covers these services. Others can still opt in with `fprintAuth`.
---
 .../manual/release-notes/rl-2705.section.md   | 10 +++
 nixos/modules/programs/shadow.nix             |  1 +
 nixos/modules/programs/wayland/gtklock.nix    |  2 +-
 nixos/modules/programs/wayland/hyprlock.nix   |  2 +-
 .../programs/wayland/wayland-session.nix      |  2 +-
 nixos/modules/security/pam.nix                | 56 +++++++++---
 .../services/desktop-managers/cinnamon.nix    |  4 +-
 .../services/desktop-managers/cosmic.nix      |  2 +-
 .../services/desktop-managers/gnome.nix       |  1 +
 .../services/desktop-managers/phosh.nix       |  2 +-
 .../display-managers/cosmic-greeter.nix       |  1 +
 .../services/display-managers/dux-greeter.nix |  2 +-
 .../services/display-managers/greetd.nix      |  5 +-
 nixos/modules/services/security/fprintd.nix   | 17 ++--
 nixos/modules/services/security/physlock.nix  |  2 +-
 .../services/x11/desktop-managers/mate.nix    |  5 +-
 .../services/x11/desktop-managers/xfce.nix    |  5 +-
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/pam/pam-fprintd.nix               | 86 +++++++++++++++++++
 19 files changed, 174 insertions(+), 32 deletions(-)
 create mode 100644 nixos/tests/pam/pam-fprintd.nix

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 42ffe6d026bf..d7a7c4f6c390 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -64,6 +64,16 @@
   Newly created MUC rooms will no longer be publicly listed by default unless explicitly configured.
   Set `roomDefaultPublic = true;` on your MUC component(s) to restore the previous behavior.
 
+- [](#opt-services.fprintd.enable) no longer enables fingerprint authentication for every PAM service.
+  By default, only login screens and screen lockers accept a fingerprint.
+  Other services, such as `sudo`, `su` and `polkit-1`, now ask for the password instead.
+  Previously, a program that requested root in the background got it when the user touched the reader for another reason ([CVE-2024-37408](https://nvd.nist.gov/vuln/detail/cve-2024-37408)).
+
+  - If your user has no password, set one before upgrading.
+    Otherwise, you can no longer authenticate to `sudo`.
+  - If you define the PAM service of a login screen or screen locker yourself, set `security.pam.services.<name>.fprintAuth = true` to keep accepting fingerprints.
+  - To accept fingerprints in another service despite the risk, set `security.pam.services.<name>.fprintAuth = true`.
+
 - `programs.clash-verge` has been removed because the `clash-verge-rev` package was unmaintained and thus dropped from nixpkgs.
 
 - The `services.supybot` module has been replaced by the
diff --git a/nixos/modules/programs/shadow.nix b/nixos/modules/programs/shadow.nix
index 3c53531d90f7..17921554cebe 100644
--- a/nixos/modules/programs/shadow.nix
+++ b/nixos/modules/programs/shadow.nix
@@ -255,6 +255,7 @@ in
           allowNullPassword = true;
           showMotd = true;
           lastlog.enable = true;
+          ensuresUserAttention = true;
         };
         chpasswd.rootOK = true;
       };
diff --git a/nixos/modules/programs/wayland/gtklock.nix b/nixos/modules/programs/wayland/gtklock.nix
index f0566bebe048..fe737e6a9316 100644
--- a/nixos/modules/programs/wayland/gtklock.nix
+++ b/nixos/modules/programs/wayland/gtklock.nix
@@ -77,6 +77,6 @@ in
 
     environment.systemPackages = [ cfg.package ];
 
-    security.pam.services.gtklock = { };
+    security.pam.services.gtklock.ensuresUserAttention = true;
   };
 }
diff --git a/nixos/modules/programs/wayland/hyprlock.nix b/nixos/modules/programs/wayland/hyprlock.nix
index c1ba14ddf771..c230edd15a53 100644
--- a/nixos/modules/programs/wayland/hyprlock.nix
+++ b/nixos/modules/programs/wayland/hyprlock.nix
@@ -23,7 +23,7 @@ in
     services.hypridle.enable = true;
 
     # Hyprlock needs PAM access to authenticate, else it fallbacks to su
-    security.pam.services.hyprlock = { };
+    security.pam.services.hyprlock.ensuresUserAttention = true;
   };
 
   meta.teams = [ lib.teams.hyprland ];
diff --git a/nixos/modules/programs/wayland/wayland-session.nix b/nixos/modules/programs/wayland/wayland-session.nix
index 096a98a402cb..6597bb99d8e9 100644
--- a/nixos/modules/programs/wayland/wayland-session.nix
+++ b/nixos/modules/programs/wayland/wayland-session.nix
@@ -9,7 +9,7 @@
 {
   security = {
     polkit.enable = true;
-    pam.services.swaylock = { };
+    pam.services.swaylock.ensuresUserAttention = true;
   };
 
   programs = {
diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index db800be0dcce..471124275ec8 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -374,18 +374,37 @@ let
           '';
         };
 
+        ensuresUserAttention = lib.mkOption {
+          internal = true;
+          default = false;
+          type = lib.types.bool;
+          description = ''
+            Whether the user is looking at the prompt of this service when it
+            asks for authentication.
+
+            Set this in modules that define a login screen or screen locker. Do
+            not set it for services that a program can use in the background,
+            such as `sudo`, `su` and `polkit-1`.
+          '';
+        };
+
         fprintAuth = lib.mkOption {
-          default = config.services.fprintd.enablePam;
-          defaultText = lib.literalExpression "config.services.fprintd.enablePam";
+          default = config.services.fprintd.enablePam && cfg.ensuresUserAttention;
+          defaultText = lib.literalMD ''
+            {option}`services.fprintd.enablePam` for login screens and screen
+            lockers set up by NixOS modules, `false` for other services
+          '';
           type = lib.types.bool;
           description = ''
             If set, fingerprint reader will be used (if exists and
             your fingerprints are enrolled).
 
-            ::: {.note}
-            This setting should only be enabled for clients that can ensure
-            user attention, such as lockscreens.
-            See https://github.com/NixOS/nixpkgs/issues/442117
+            ::: {.warning}
+            Only enable this for login screens and screen lockers. A program can
+            use other services, such as `sudo`, in the background. If the user
+            touches the reader for another reason, the program's request is
+            approved.
+            See <https://github.com/NixOS/nixpkgs/issues/442117>.
             :::
           '';
         };
@@ -2752,11 +2771,26 @@ in
       };
 
       # Most of these should be moved to specific modules.
-      i3lock.enable = lib.mkDefault config.programs.i3lock.enable;
-      i3lock-color.enable = lib.mkDefault config.programs.i3lock.enable;
-      vlock.enable = lib.mkDefault config.console.enable;
-      xlock.enable = lib.mkDefault config.services.xserver.enable;
-      xscreensaver.enable = lib.mkDefault config.services.xscreensaver.enable;
+      i3lock = {
+        enable = lib.mkDefault config.programs.i3lock.enable;
+        ensuresUserAttention = true;
+      };
+      i3lock-color = {
+        enable = lib.mkDefault config.programs.i3lock.enable;
+        ensuresUserAttention = true;
+      };
+      vlock = {
+        enable = lib.mkDefault config.console.enable;
+        ensuresUserAttention = true;
+      };
+      xlock = {
+        enable = lib.mkDefault config.services.xserver.enable;
+        ensuresUserAttention = true;
+      };
+      xscreensaver = {
+        enable = lib.mkDefault config.services.xscreensaver.enable;
+        ensuresUserAttention = true;
+      };
 
       runuser = {
         rootOK = true;
diff --git a/nixos/modules/services/desktop-managers/cinnamon.nix b/nixos/modules/services/desktop-managers/cinnamon.nix
index 719c99bd48a4..baf730c393d1 100644
--- a/nixos/modules/services/desktop-managers/cinnamon.nix
+++ b/nixos/modules/services/desktop-managers/cinnamon.nix
@@ -166,8 +166,8 @@ in
 
       # Fix lockscreen
       security.pam.services = {
-        cinnamon = { };
-        cinnamon-screensaver = { };
+        cinnamon.ensuresUserAttention = true;
+        cinnamon-screensaver.ensuresUserAttention = true;
       };
 
       services.udev.packages = [ pkgs.muffin ];
diff --git a/nixos/modules/services/desktop-managers/cosmic.nix b/nixos/modules/services/desktop-managers/cosmic.nix
index f5efb937646c..e9af26e6c23c 100644
--- a/nixos/modules/services/desktop-managers/cosmic.nix
+++ b/nixos/modules/services/desktop-managers/cosmic.nix
@@ -161,7 +161,7 @@ in
     services.libinput.enable = true;
     services.upower.enable = true;
     # Required for screen locker
-    security.pam.services.cosmic-greeter = { };
+    security.pam.services.cosmic-greeter.ensuresUserAttention = true;
 
     # Good to have defaults
     services.geoclue2.enable = lib.mkDefault true;
diff --git a/nixos/modules/services/desktop-managers/gnome.nix b/nixos/modules/services/desktop-managers/gnome.nix
index 15e95b8346ef..ea18335a3bf5 100644
--- a/nixos/modules/services/desktop-managers/gnome.nix
+++ b/nixos/modules/services/desktop-managers/gnome.nix
@@ -295,6 +295,7 @@ in
 
       security.pam.services.gnome-flashback = {
         enableGnomeKeyring = true;
+        ensuresUserAttention = true;
       };
 
       systemd.packages = [
diff --git a/nixos/modules/services/desktop-managers/phosh.nix b/nixos/modules/services/desktop-managers/phosh.nix
index 84776d0792f5..2f3e8f2c0878 100644
--- a/nixos/modules/services/desktop-managers/phosh.nix
+++ b/nixos/modules/services/desktop-managers/phosh.nix
@@ -247,7 +247,7 @@ in
       ibus.waylandFrontend = true;
     };
 
-    security.pam.services.phosh = { };
+    security.pam.services.phosh.ensuresUserAttention = true;
 
     services.graphical-desktop.enable = true;
 
diff --git a/nixos/modules/services/display-managers/cosmic-greeter.nix b/nixos/modules/services/display-managers/cosmic-greeter.nix
index 9c19f2581b2c..413938ae812f 100644
--- a/nixos/modules/services/display-managers/cosmic-greeter.nix
+++ b/nixos/modules/services/display-managers/cosmic-greeter.nix
@@ -77,6 +77,7 @@ in
     # Required for authentication
     security.pam.services.cosmic-greeter = {
       allowNullPassword = true;
+      ensuresUserAttention = true;
     };
 
     hardware.graphics.enable = true;
diff --git a/nixos/modules/services/display-managers/dux-greeter.nix b/nixos/modules/services/display-managers/dux-greeter.nix
index ae68a47e99b5..d99ec765c472 100644
--- a/nixos/modules/services/display-managers/dux-greeter.nix
+++ b/nixos/modules/services/display-managers/dux-greeter.nix
@@ -369,7 +369,7 @@ in
       extraGroups = [ "video" ];
     };
 
-    security.pam.services.dms-greeter = { };
+    security.pam.services.dms-greeter.ensuresUserAttention = true;
 
     hardware.graphics.enable = mkDefault true;
     services.libinput.enable = mkDefault true;
diff --git a/nixos/modules/services/display-managers/greetd.nix b/nixos/modules/services/display-managers/greetd.nix
index 89f3ec243fc6..98696b6401be 100644
--- a/nixos/modules/services/display-managers/greetd.nix
+++ b/nixos/modules/services/display-managers/greetd.nix
@@ -111,7 +111,10 @@ in
         };
       })
       # The login PAM service is defined by the shadow module.
-      (lib.mkIf (!config.security.shadow.enable) { startSession = true; })
+      (lib.mkIf (!config.security.shadow.enable) {
+        startSession = true;
+        ensuresUserAttention = true;
+      })
     ];
 
     # This prevents nixos-rebuild from killing greetd by activating getty again
diff --git a/nixos/modules/services/security/fprintd.nix b/nixos/modules/services/security/fprintd.nix
index 5df45f0a3f0a..a4e9572c4e11 100644
--- a/nixos/modules/services/security/fprintd.nix
+++ b/nixos/modules/services/security/fprintd.nix
@@ -26,15 +26,14 @@ in
         default = cfg.enable;
         defaultText = lib.literalExpression "config.services.fprintd.enable";
         description = ''
-          When enabled, PAM services will be configured to use fprintd for authorization.
-
-          :::{.note}
-          Enabling this option will add fingerprint-based authorization to all
-          PAM services, including those which can authorize users in the background.
-          If this is undesired, you can override this setting on a per-service
-          basis through `config.security.pam.services.<name>.fprintAuth`.
-          See https://github.com/NixOS/nixpkgs/issues/442117
-          :::
+          Whether login screens and screen lockers set up by NixOS modules
+          accept fingerprints by default.
+
+          Use {option}`security.pam.services.<name>.fprintAuth` to enable or
+          disable fingerprints for a single PAM service.
+
+          GDM and the Plasma lock screen ignore this option. They accept
+          fingerprints whenever {option}`services.fprintd.enable` is set.
         '';
       };
 
diff --git a/nixos/modules/services/security/physlock.nix b/nixos/modules/services/security/physlock.nix
index 04f86fbe0110..5a2f6e310919 100644
--- a/nixos/modules/services/security/physlock.nix
+++ b/nixos/modules/services/security/physlock.nix
@@ -138,7 +138,7 @@ in
           };
         };
 
-        security.pam.services.physlock = { };
+        security.pam.services.physlock.ensuresUserAttention = true;
 
       }
 
diff --git a/nixos/modules/services/x11/desktop-managers/mate.nix b/nixos/modules/services/x11/desktop-managers/mate.nix
index be5ed185e68d..41046be64cfd 100644
--- a/nixos/modules/services/x11/desktop-managers/mate.nix
+++ b/nixos/modules/services/x11/desktop-managers/mate.nix
@@ -140,7 +140,10 @@ in
       services.upower.enable = config.powerManagement.enable;
       services.libinput.enable = mkDefault true;
 
-      security.pam.services.mate-screensaver.unixAuth = true;
+      security.pam.services.mate-screensaver = {
+        unixAuth = true;
+        ensuresUserAttention = true;
+      };
       security.polkit = {
         enable = true;
         enablePkexecWrapper = mkDefault true;
diff --git a/nixos/modules/services/x11/desktop-managers/xfce.nix b/nixos/modules/services/x11/desktop-managers/xfce.nix
index d448f10cdfa8..ad501cae4a4f 100644
--- a/nixos/modules/services/x11/desktop-managers/xfce.nix
+++ b/nixos/modules/services/x11/desktop-managers/xfce.nix
@@ -246,7 +246,10 @@ in
       xfce4-notifyd
     ]) excludePackages;
 
-    security.pam.services.xfce4-screensaver.unixAuth = cfg.enableScreensaver;
+    security.pam.services.xfce4-screensaver = {
+      unixAuth = cfg.enableScreensaver;
+      ensuresUserAttention = true;
+    };
 
     xdg.portal.enable = mkDefault true;
     xdg.portal.extraPortals = utils.removePackagesByName (
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 7b9f02e3bd4d..726fd2a5dbf8 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1450,6 +1450,7 @@ in
   pairdrop = runTest ./web-apps/pairdrop.nix;
   paisa = runTest ./paisa.nix;
   pam-file-contents = runTest ./pam/pam-file-contents.nix;
+  pam-fprintd = runTest ./pam/pam-fprintd.nix;
   pam-lastlog = runTest ./pam/pam-lastlog.nix;
   pam-oath-login = runTest ./pam/pam-oath-login.nix;
   pam-pgsql = runTest ./pam/pam-pgsql.nix;
diff --git a/nixos/tests/pam/pam-fprintd.nix b/nixos/tests/pam/pam-fprintd.nix
new file mode 100644
index 000000000000..a6b6f93f8454
--- /dev/null
+++ b/nixos/tests/pam/pam-fprintd.nix
@@ -0,0 +1,86 @@
+{
+  name = "pam-fprintd";
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      services.fprintd.enable = true;
+      security.polkit.enable = true;
+
+      users.users.alice = {
+        isNormalUser = true;
+        password = "foobar";
+        extraGroups = [ "wheel" ];
+      };
+
+      # The VM has no fingerprint reader. Use libfprint's virtual one, which
+      # the test controls through this socket.
+      systemd.services.fprintd = {
+        environment.FP_VIRTUAL_DEVICE = "/run/fprintd/reader.sock";
+        serviceConfig.RuntimeDirectory = "fprintd";
+      };
+
+      environment.systemPackages = [ pkgs.socat ];
+
+      specialisation = {
+        disabled.configuration.services.fprintd.enablePam = false;
+        sudo.configuration.security.pam.services.sudo.fprintAuth = true;
+      };
+    };
+
+  testScript = ''
+    def check_fingerprint_pam_services(system, expected):
+        files = machine.succeed(f"grep -l pam_fprintd.so {system}/etc/pam.d/* || true")
+        actual = {file.rsplit("/", 1)[-1] for file in files.split()}
+        assert actual == expected, f"expected {expected}, got {actual}"
+
+    # The connection fails until a program asks for a finger.
+    def touch_reader():
+        machine.wait_until_succeeds(
+            "printf 'SCAN right-index-finger' | socat - UNIX-CONNECT:/run/fprintd/reader.sock", timeout=20
+        )
+
+    # Act like a program that tries to get root without the user noticing.
+    background_sudo = "su - alice -c 'sudo touch /root/pwned'"
+
+    machine.wait_for_unit("multi-user.target")
+
+    with subtest("Only logins and lockers accept fingerprints by default"):
+        machine.succeed(
+            "test -e /run/current-system/etc/pam.d/sudo",
+            "test -e /run/current-system/etc/pam.d/polkit-1",
+        )
+        check_fingerprint_pam_services("/run/current-system", {"login", "vlock"})
+
+    with subtest("enablePam = false disables fingerprints in logins and lockers"):
+        machine.succeed("test -e /run/current-system/specialisation/disabled/etc/pam.d/login")
+        check_fingerprint_pam_services("/run/current-system/specialisation/disabled", set())
+
+    with subtest("Enroll a finger"):
+        machine.succeed("fprintd-enroll alice > /tmp/enroll.log 2>&1 &")
+        for _ in range(5):
+            touch_reader()
+        machine.wait_until_succeeds("grep enroll-completed /tmp/enroll.log", timeout=30)
+
+    with subtest("Log in with a fingerprint"):
+        machine.send_key("alt-f2")
+        machine.wait_for_unit("getty@tty2.service")
+        machine.wait_until_tty_matches("2", "login: ")
+        machine.send_chars("alice\n")
+        machine.wait_until_tty_matches("2", "finger")
+        touch_reader()
+        machine.wait_until_succeeds("pgrep -u alice bash")
+
+    with subtest("sudo in the background does not ask for a fingerprint"):
+        output = machine.fail(f"{background_sudo} 2>&1")
+        assert "a password is required" in output, output
+        assert "finger" not in output, output
+
+    with subtest("sudo accepts a fingerprint after opting in"):
+        machine.succeed("/run/current-system/specialisation/sudo/bin/switch-to-configuration test")
+        check_fingerprint_pam_services("/run/current-system", {"login", "vlock", "sudo"})
+        machine.succeed(f"{background_sudo} > /tmp/sudo.log 2>&1 &")
+        touch_reader()
+        machine.wait_for_file("/root/pwned")
+  '';
+}
