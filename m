From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/tests/gnome3: reorganize
Date: Wed, 16 Oct 2019 00:20:33 +0000
Message-ID: <71212.patch.43d38acdf256@nixpkgs.nixlore.dev>
In-Reply-To: <71212@nixpkgs.nixlore.dev>
References: <71212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71212/commits/43d38acdf2562a75435f5ee8717e7705ef4cfa2d
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix        |  6 +-
 nixos/tests/gnome3-flashback.nix | 97 --------------------------------
 nixos/tests/gnome3-xorg.nix      | 41 --------------
 nixos/tests/gnome3.nix           | 64 ---------------------
 nixos/tests/gnome3/default.nix   | 64 +++++++++++++++++++++
 nixos/tests/gnome3/flashback.nix | 97 ++++++++++++++++++++++++++++++++
 nixos/tests/gnome3/xorg.nix      | 41 ++++++++++++++
 7 files changed, 205 insertions(+), 205 deletions(-)
 delete mode 100644 nixos/tests/gnome3-flashback.nix
 delete mode 100644 nixos/tests/gnome3-xorg.nix
 delete mode 100644 nixos/tests/gnome3.nix
 create mode 100644 nixos/tests/gnome3/default.nix
 create mode 100644 nixos/tests/gnome3/flashback.nix
 create mode 100644 nixos/tests/gnome3/xorg.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 5b04553d6595..01833e392cab 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -103,9 +103,9 @@ in
   glib-networking = handleTest ./glib-networking.nix {};
   glusterfs = handleTest ./glusterfs.nix {};
   gnome-photos = handleTest ./gnome-photos.nix {};
-  gnome3 = handleTest ./gnome3.nix {};
-  gnome3-flashback = pkgs.recurseIntoAttrs (handleTest ./gnome3-flashback.nix {});
-  gnome3-xorg = handleTest ./gnome3-xorg.nix {};
+  gnome3 = handleTest ./gnome3 {};
+  gnome3-flashback = pkgs.recurseIntoAttrs (handleTest ./gnome3/flashback.nix {});
+  gnome3-xorg = handleTest ./gnome3/xorg.nix {};
   gocd-agent = handleTest ./gocd-agent.nix {};
   gocd-server = handleTest ./gocd-server.nix {};
   google-oslogin = handleTest ./google-oslogin {};
diff --git a/nixos/tests/gnome3-flashback.nix b/nixos/tests/gnome3-flashback.nix
deleted file mode 100644
index 586de09fac1f..000000000000
--- a/nixos/tests/gnome3-flashback.nix
+++ /dev/null
@@ -1,97 +0,0 @@
-# GNOME Flashback Terminal tests for various custom sessions.
-
-{ system ? builtins.currentSystem,
-  config ? {},
-  pkgs ? import ../.. { inherit system config; }
-}:
-
-with import ../lib/testing.nix { inherit system pkgs; };
-with pkgs.lib;
-
-let
-
-  baseConfig = {
-    imports = [ ./common/user-account.nix ];
-
-    services.xserver.enable = true;
-
-    services.xserver.displayManager.gdm.enable = false;
-    services.xserver.displayManager.lightdm.enable = true;
-    services.xserver.displayManager.lightdm.autoLogin.enable = true;
-    services.xserver.displayManager.lightdm.autoLogin.user = "alice";
-    services.xserver.desktopManager.gnome3.enable = true;
-
-    virtualisation.memorySize = 2047;
-  };
-
-  makeFlashbackTest =
-    { wmName
-    , wmLabel ? ""
-    , wmCommand ? ""
-    , useMetacity ? false
-    }:
-    makeTest rec {
-      name = "gnome-flashback-${wmName}";
-
-      meta = with pkgs.stdenv.lib.maintainers; {
-        maintainers = pkgs.gnome3.maintainers;
-      };
-
-      machine = { ... }: {
-        imports = [ baseConfig ];
-
-        services.xserver.desktopManager.default = "gnome-flashback-${wmName}";
-
-        services.xserver.desktopManager.gnome3.flashback = {
-          enableMetacity = useMetacity;
-
-          customSessions = mkIf (!useMetacity) [
-            { inherit wmName wmLabel wmCommand; }
-          ];
-        };
-
-      };
-
-      testScript =
-        ''
-          $machine->waitForX;
-
-          # wait for alice to be logged in
-          $machine->waitForUnit("default.target","alice");
-
-          # Check that logging in has given the user ownership of devices.
-          $machine->succeed("getfacl -p /dev/snd/timer | grep -q alice");
-
-          $machine->succeed("su - alice -c 'DISPLAY=:0.0 gnome-terminal &'");
-          $machine->succeed("xauth merge ~alice/.Xauthority");
-          $machine->waitForWindow(qr/alice.*machine/);
-          $machine->succeed("timeout 900 bash -c 'while read msg; do if [[ \$msg =~ \"GNOME Shell started\" ]]; then break; fi; done < <(journalctl -f)'");
-          $machine->sleep(10);
-          $machine->screenshot("screen");
-      '';
-    };
-
-in
-
-{
-
-  metacity = makeFlashbackTest {
-    useMetacity = true;
-    wmName = "metacity";
-  };
-
-  # TODO: These are currently broken with gnome-session 3.34
-  # See: https://github.com/NixOS/nixpkgs/pull/71212#issuecomment-544303107
-  # i3 = makeFlashbackTest {
-  #   wmName = "i3";
-  #   wmLabel = "i3";
-  #   wmCommand = "${pkgs.i3}/bin/i3";
-  # };
-
-  # xmonad = makeFlashbackTest {
-  #   wmName = "xmonad";
-  #   wmLabel = "XMonad";
-  #   wmCommand = "${pkgs.haskellPackages.xmonad}/bin/xmonad";
-  # };
-
-}
diff --git a/nixos/tests/gnome3-xorg.nix b/nixos/tests/gnome3-xorg.nix
deleted file mode 100644
index eb4c376319be..000000000000
--- a/nixos/tests/gnome3-xorg.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-import ./make-test.nix ({ pkgs, ...} : {
-  name = "gnome3-xorg";
-  meta = with pkgs.stdenv.lib.maintainers; {
-    maintainers = pkgs.gnome3.maintainers;
-  };
-
-  machine =
-    { ... }:
-
-    { imports = [ ./common/user-account.nix ];
-
-      services.xserver.enable = true;
-
-      services.xserver.displayManager.gdm.enable = false;
-      services.xserver.displayManager.lightdm.enable = true;
-      services.xserver.displayManager.lightdm.autoLogin.enable = true;
-      services.xserver.displayManager.lightdm.autoLogin.user = "alice";
-      services.xserver.desktopManager.gnome3.enable = true;
-      services.xserver.desktopManager.default = "gnome-xorg";
-
-      virtualisation.memorySize = 1024;
-    };
-
-  testScript =
-    ''
-      $machine->waitForX;
-
-      # wait for alice to be logged in
-      $machine->waitForUnit("default.target","alice");
-
-      # Check that logging in has given the user ownership of devices.
-      $machine->succeed("getfacl -p /dev/snd/timer | grep -q alice");
-
-      $machine->succeed("su - alice -c 'DISPLAY=:0.0 gnome-terminal &'");
-      $machine->succeed("xauth merge ~alice/.Xauthority");
-      $machine->waitForWindow(qr/alice.*machine/);
-      $machine->succeed("timeout 900 bash -c 'while read msg; do if [[ \$msg =~ \"GNOME Shell started\" ]]; then break; fi; done < <(journalctl -f)'");
-      $machine->sleep(10);
-      $machine->screenshot("screen");
-    '';
-})
diff --git a/nixos/tests/gnome3.nix b/nixos/tests/gnome3.nix
deleted file mode 100644
index ab363efb6a19..000000000000
--- a/nixos/tests/gnome3.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-import ./make-test.nix ({ pkgs, ...} : {
-  name = "gnome3";
-  meta = with pkgs.stdenv.lib.maintainers; {
-    maintainers = pkgs.gnome3.maintainers;
-  };
-
-  machine =
-    { ... }:
-
-    { imports = [ ./common/user-account.nix ];
-
-      services.xserver.enable = true;
-
-      services.xserver.displayManager.gdm = {
-        enable = true;
-        autoLogin = {
-          enable = true;
-          user = "alice";
-        };
-      };
-
-      services.xserver.desktopManager.gnome3.enable = true;
-
-      virtualisation.memorySize = 1024;
-    };
-
-  testScript = let
-    # Keep line widths somewhat managable
-    bus = "DBUS_SESSION_BUS_ADDRESS=unix:path=/run/user/1000/bus";
-    gdbus = "${bus} gdbus";
-    # Call javascript in gnome shell, returns a tuple (success, output), where
-    # `success` is true if the dbus call was successful and output is what the
-    # javascript evaluates to.
-    eval = "call --session -d org.gnome.Shell -o /org/gnome/Shell -m org.gnome.Shell.Eval";
-    # False when startup is done
-    startingUp = "${gdbus} ${eval} Main.layoutManager._startingUp";
-    # Hopefully gnome-terminal's wm class
-    wmClass = "${gdbus} ${eval} global.display.focus_window.wm_class";
-  in ''
-      # wait for gdm to start
-      $machine->waitForUnit("display-manager.service");
-
-      # wait for alice to be logged in
-      $machine->waitForUnit("default.target","alice");
-
-      # Check that logging in has given the user ownership of devices.
-      $machine->succeed("getfacl -p /dev/snd/timer | grep -q alice");
-
-      # Wait for the wayland server
-      $machine->waitForFile("/run/user/1000/wayland-0");
-
-      # Wait for gnome shell, correct output should be "(true, 'false')"
-      $machine->waitUntilSucceeds("su - alice -c '${startingUp} | grep -q true,..false'");
-
-      # open a terminal
-      $machine->succeed("su - alice -c '${bus} gnome-terminal'");
-      # and check it's there
-      $machine->waitUntilSucceeds("su - alice -c '${wmClass} | grep -q gnome-terminal-server'");
-
-      # wait to get a nice screenshot
-      $machine->sleep(20);
-      $machine->screenshot("screen");
-    '';
-})
diff --git a/nixos/tests/gnome3/default.nix b/nixos/tests/gnome3/default.nix
new file mode 100644
index 000000000000..afccf2d0a170
--- /dev/null
+++ b/nixos/tests/gnome3/default.nix
@@ -0,0 +1,64 @@
+import ../make-test.nix ({ pkgs, ...} : {
+  name = "gnome3";
+  meta = with pkgs.stdenv.lib.maintainers; {
+    maintainers = pkgs.gnome3.maintainers;
+  };
+
+  machine =
+    { ... }:
+
+    { imports = [ ../common/user-account.nix ];
+
+      services.xserver.enable = true;
+
+      services.xserver.displayManager.gdm = {
+        enable = true;
+        autoLogin = {
+          enable = true;
+          user = "alice";
+        };
+      };
+
+      services.xserver.desktopManager.gnome3.enable = true;
+
+      virtualisation.memorySize = 1024;
+    };
+
+  testScript = let
+    # Keep line widths somewhat managable
+    bus = "DBUS_SESSION_BUS_ADDRESS=unix:path=/run/user/1000/bus";
+    gdbus = "${bus} gdbus";
+    # Call javascript in gnome shell, returns a tuple (success, output), where
+    # `success` is true if the dbus call was successful and output is what the
+    # javascript evaluates to.
+    eval = "call --session -d org.gnome.Shell -o /org/gnome/Shell -m org.gnome.Shell.Eval";
+    # False when startup is done
+    startingUp = "${gdbus} ${eval} Main.layoutManager._startingUp";
+    # Hopefully gnome-terminal's wm class
+    wmClass = "${gdbus} ${eval} global.display.focus_window.wm_class";
+  in ''
+      # wait for gdm to start
+      $machine->waitForUnit("display-manager.service");
+
+      # wait for alice to be logged in
+      $machine->waitForUnit("default.target","alice");
+
+      # Check that logging in has given the user ownership of devices.
+      $machine->succeed("getfacl -p /dev/snd/timer | grep -q alice");
+
+      # Wait for the wayland server
+      $machine->waitForFile("/run/user/1000/wayland-0");
+
+      # Wait for gnome shell, correct output should be "(true, 'false')"
+      $machine->waitUntilSucceeds("su - alice -c '${startingUp} | grep -q true,..false'");
+
+      # open a terminal
+      $machine->succeed("su - alice -c '${bus} gnome-terminal'");
+      # and check it's there
+      $machine->waitUntilSucceeds("su - alice -c '${wmClass} | grep -q gnome-terminal-server'");
+
+      # wait to get a nice screenshot
+      $machine->sleep(20);
+      $machine->screenshot("screen");
+    '';
+})
diff --git a/nixos/tests/gnome3/flashback.nix b/nixos/tests/gnome3/flashback.nix
new file mode 100644
index 000000000000..4694dde96ebb
--- /dev/null
+++ b/nixos/tests/gnome3/flashback.nix
@@ -0,0 +1,97 @@
+# GNOME Flashback Terminal tests for various custom sessions.
+
+{ system ? builtins.currentSystem,
+  config ? {},
+  pkgs ? import ../../.. { inherit system config; }
+}:
+
+with import ../../lib/testing.nix { inherit system pkgs; };
+with pkgs.lib;
+
+let
+
+  baseConfig = {
+    imports = [ ../common/user-account.nix ];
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
diff --git a/nixos/tests/gnome3/xorg.nix b/nixos/tests/gnome3/xorg.nix
new file mode 100644
index 000000000000..e3736144cd4b
--- /dev/null
+++ b/nixos/tests/gnome3/xorg.nix
@@ -0,0 +1,41 @@
+import ../make-test.nix ({ pkgs, ...} : {
+  name = "gnome3-xorg";
+  meta = with pkgs.stdenv.lib.maintainers; {
+    maintainers = pkgs.gnome3.maintainers;
+  };
+
+  machine =
+    { ... }:
+
+    { imports = [ ../common/user-account.nix ];
+
+      services.xserver.enable = true;
+
+      services.xserver.displayManager.gdm.enable = false;
+      services.xserver.displayManager.lightdm.enable = true;
+      services.xserver.displayManager.lightdm.autoLogin.enable = true;
+      services.xserver.displayManager.lightdm.autoLogin.user = "alice";
+      services.xserver.desktopManager.gnome3.enable = true;
+      services.xserver.desktopManager.default = "gnome-xorg";
+
+      virtualisation.memorySize = 1024;
+    };
+
+  testScript =
+    ''
+      $machine->waitForX;
+
+      # wait for alice to be logged in
+      $machine->waitForUnit("default.target","alice");
+
+      # Check that logging in has given the user ownership of devices.
+      $machine->succeed("getfacl -p /dev/snd/timer | grep -q alice");
+
+      $machine->succeed("su - alice -c 'DISPLAY=:0.0 gnome-terminal &'");
+      $machine->succeed("xauth merge ~alice/.Xauthority");
+      $machine->waitForWindow(qr/alice.*machine/);
+      $machine->succeed("timeout 900 bash -c 'while read msg; do if [[ \$msg =~ \"GNOME Shell started\" ]]; then break; fi; done < <(journalctl -f)'");
+      $machine->sleep(10);
+      $machine->screenshot("screen");
+    '';
+})
