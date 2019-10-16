From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixosTests.gnome3-flashback: init
Date: Wed, 16 Oct 2019 00:20:32 +0000
Message-ID: <71212.patch.9eb3a2650017@nixpkgs.nixlore.dev>
In-Reply-To: <71212@nixpkgs.nixlore.dev>
References: <71212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71212/commits/9eb3a26500173c6d4e115765e689234f583a6675
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are terminal tests identical to the gnome3-xorg
test for various gnome flashback configurations.
---
 nixos/release-combined.nix       |  3 +-
 nixos/tests/all-tests.nix        |  5 +-
 nixos/tests/gnome3-flashback.nix | 97 ++++++++++++++++++++++++++++++++
 3 files changed, 102 insertions(+), 3 deletions(-)
 create mode 100644 nixos/tests/gnome3-flashback.nix

diff --git a/nixos/release-combined.nix b/nixos/release-combined.nix
index 9e2109d88b5f..338110373e32 100644
--- a/nixos/release-combined.nix
+++ b/nixos/release-combined.nix
@@ -69,8 +69,9 @@ in rec {
         (all nixos.tests.firefox)
         (all nixos.tests.firewall)
         (all nixos.tests.fontconfig-default-fonts)
-        (all nixos.tests.gnome3-xorg)
         (all nixos.tests.gnome3)
+        (all nixos.tests.gnome3-flashback.metacity)
+        (all nixos.tests.gnome3-xorg)
         (all nixos.tests.pantheon)
         nixos.tests.installer.zfsroot.x86_64-linux or [] # ZFS is 64bit only
         (except ["aarch64-linux"] nixos.tests.installer.lvm)
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 5e7c8a7f4b5f..5b04553d6595 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -102,9 +102,10 @@ in
   gjs = handleTest ./gjs.nix {};
   glib-networking = handleTest ./glib-networking.nix {};
   glusterfs = handleTest ./glusterfs.nix {};
-  gnome3-xorg = handleTest ./gnome3-xorg.nix {};
-  gnome3 = handleTest ./gnome3.nix {};
   gnome-photos = handleTest ./gnome-photos.nix {};
+  gnome3 = handleTest ./gnome3.nix {};
+  gnome3-flashback = pkgs.recurseIntoAttrs (handleTest ./gnome3-flashback.nix {});
+  gnome3-xorg = handleTest ./gnome3-xorg.nix {};
   gocd-agent = handleTest ./gocd-agent.nix {};
   gocd-server = handleTest ./gocd-server.nix {};
   google-oslogin = handleTest ./google-oslogin {};
diff --git a/nixos/tests/gnome3-flashback.nix b/nixos/tests/gnome3-flashback.nix
new file mode 100644
index 000000000000..586de09fac1f
--- /dev/null
+++ b/nixos/tests/gnome3-flashback.nix
@@ -0,0 +1,97 @@
+# GNOME Flashback Terminal tests for various custom sessions.
+
+{ system ? builtins.currentSystem,
+  config ? {},
+  pkgs ? import ../.. { inherit system config; }
+}:
+
+with import ../lib/testing.nix { inherit system pkgs; };
+with pkgs.lib;
+
+let
+
+  baseConfig = {
+    imports = [ ./common/user-account.nix ];
+
+    services.xserver.enable = true;
+
+    services.xserver.displayManager.gdm.enable = false;
+    services.xserver.displayManager.lightdm.enable = true;
+    services.xserver.displayManager.lightdm.autoLogin.enable = true;
+    services.xserver.displayManager.lightdm.autoLogin.user = "alice";
+    services.xserver.desktopManager.gnome3.enable = true;
+
+    virtualisation.memorySize = 2047;
+  };
+
+  makeFlashbackTest =
+    { wmName
+    , wmLabel ? ""
+    , wmCommand ? ""
+    , useMetacity ? false
+    }:
+    makeTest rec {
+      name = "gnome-flashback-${wmName}";
+
+      meta = with pkgs.stdenv.lib.maintainers; {
+        maintainers = pkgs.gnome3.maintainers;
+      };
+
+      machine = { ... }: {
+        imports = [ baseConfig ];
+
+        services.xserver.desktopManager.default = "gnome-flashback-${wmName}";
+
+        services.xserver.desktopManager.gnome3.flashback = {
+          enableMetacity = useMetacity;
+
+          customSessions = mkIf (!useMetacity) [
+            { inherit wmName wmLabel wmCommand; }
+          ];
+        };
+
+      };
+
+      testScript =
+        ''
+          $machine->waitForX;
+
+          # wait for alice to be logged in
+          $machine->waitForUnit("default.target","alice");
+
+          # Check that logging in has given the user ownership of devices.
+          $machine->succeed("getfacl -p /dev/snd/timer | grep -q alice");
+
+          $machine->succeed("su - alice -c 'DISPLAY=:0.0 gnome-terminal &'");
+          $machine->succeed("xauth merge ~alice/.Xauthority");
+          $machine->waitForWindow(qr/alice.*machine/);
+          $machine->succeed("timeout 900 bash -c 'while read msg; do if [[ \$msg =~ \"GNOME Shell started\" ]]; then break; fi; done < <(journalctl -f)'");
+          $machine->sleep(10);
+          $machine->screenshot("screen");
+      '';
+    };
+
+in
+
+{
+
+  metacity = makeFlashbackTest {
+    useMetacity = true;
+    wmName = "metacity";
+  };
+
+  # TODO: These are currently broken with gnome-session 3.34
+  # See: https://github.com/NixOS/nixpkgs/pull/71212#issuecomment-544303107
+  # i3 = makeFlashbackTest {
+  #   wmName = "i3";
+  #   wmLabel = "i3";
+  #   wmCommand = "${pkgs.i3}/bin/i3";
+  # };
+
+  # xmonad = makeFlashbackTest {
+  #   wmName = "xmonad";
+  #   wmLabel = "XMonad";
+  #   wmCommand = "${pkgs.haskellPackages.xmonad}/bin/xmonad";
+  # };
+
+}
