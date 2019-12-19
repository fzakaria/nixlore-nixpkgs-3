From: "Chuck" <chuck@intelligence.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/xidlehook: Init
Date: Thu, 19 Dec 2019 20:26:30 +0000
Message-ID: <76063.patch.dc322c19c18f@nixpkgs.nixlore.dev>
In-Reply-To: <76063@nixpkgs.nixlore.dev>
References: <76063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76063/commits/dc322c19c18f9d185fcb5e999fb68a1320c5cb12
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xautolock has been unmaintained since 2007.
(xss-lock, the other contender, has been unmaintained since 2014.)
xidlehook is the new deal.  It oughta have at least as much support
in NixOS as xautolock has.  In the long run, it might make sense to
deprecate the xautolock module in favor of this one.
---
 nixos/doc/manual/release-notes/rl-2003.xml |  10 ++
 nixos/modules/module-list.nix              |   1 +
 nixos/modules/services/x11/xidlehook.nix   | 110 +++++++++++++++++++++
 nixos/tests/xidlehook.nix                  |  24 +++++
 4 files changed, 145 insertions(+)
 create mode 100644 nixos/modules/services/x11/xidlehook.nix
 create mode 100644 nixos/tests/xidlehook.nix

diff --git a/nixos/doc/manual/release-notes/rl-2003.xml b/nixos/doc/manual/release-notes/rl-2003.xml
index 886b16ef9658..ba0bffe6c796 100644
--- a/nixos/doc/manual/release-notes/rl-2003.xml
+++ b/nixos/doc/manual/release-notes/rl-2003.xml
@@ -70,6 +70,16 @@
   </para>
 
   <itemizedlist>
+   <listitem>
+    <para>
+      <literal>services.xserver.xidlehook</literal>
+      is available as a drop-in replacement for
+      <literal>services.xserver.xautolock</literal>.
+      (<literal>xautolock</literal> users are encouraged to switch --
+      <literal>xautolock</literal> has been unmaintained upstream
+      since 2007.)
+    </para>
+   </listitem>
    <listitem>
     <para>
     The kubernetes kube-proxy now supports a new hostname configuration
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index bb217d873bb5..bff8a633a64b 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -882,6 +882,7 @@
   ./services/x11/xautolock.nix
   ./services/x11/xbanish.nix
   ./services/x11/xfs.nix
+  ./services/x11/xidlehook.nix
   ./services/x11/xserver.nix
   ./system/activation/activation-script.nix
   ./system/activation/top-level.nix
diff --git a/nixos/modules/services/x11/xidlehook.nix b/nixos/modules/services/x11/xidlehook.nix
new file mode 100644
index 000000000000..e002a9b860eb
--- /dev/null
+++ b/nixos/modules/services/x11/xidlehook.nix
@@ -0,0 +1,110 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let cfg = config.services.xserver.xidlehook;
+in {
+  options = {
+    services.xserver.xidlehook = {
+      enable = mkEnableOption "xidlehook";
+      timers = mkOption {
+       # This is upstream's example: Dim the screen after 60 seconds, undim if user becomes active
+       example = literalExample ''
+          [
+            {
+              duration = 60;
+              command = '''
+                ''${pkgs.xorg.xrandr}/bin/xrandr --output "$(''${pkgs.xorg.xrandr}/bin/xrandr | ''${pkgs.gawk}/bin/awk '/primary/ { print $1 }')" --brightness .1
+              ''';
+              canceller = '''
+                ''${pkgs.xorg.xrandr}/bin/xrandr --output "$(''${pkgs.xorg.xrandr}/bin/xrandr | ''${pkgs.gawk}/bin/awk '/primary/ { print $1 }')" --brightness 1
+              ''';
+            }
+            # Undim & lock after 10 more seconds
+            {
+              duration = 10;
+              command = '''
+                ''${pkgs.xorg.xrandr}/bin/xrandr --output "$(''${pkgs.xorg.xrandr}/bin/xrandr | ''${pkgs.gawk}/bin/awk '/primary/ { print $1 }')" --brightness 1
+                ''${pkgs.i3lock}/bin/i3lock
+              ''';
+            }
+            # Finally, suspend an hour after it locks
+            {
+              duration = 3600;
+              command = '''
+                ''${pkgs.systemd}/bin/systemctl suspend
+              ''';
+            }
+          ];
+        '';
+        # We use uniq here because conflicting definitions of the list of timers should
+        # be brought to the attention of the user.  Because timer durations are relative
+        # and because one timer's action often includes the previous timer's canceller,
+        # there isn't a good way to automatically merge timer-lists.
+        type = types.uniq (types.listOf (types.submodule {
+          options = {
+            duration = mkOption {
+              description = ''
+                The number of seconds of inactivity which should trigger this timer.
+              '';
+              type = types.int;
+            };
+            command = mkOption {
+              description = ''
+                The shell command invoked when the idle duration is reached.
+              '';
+              type = types.str;
+            };
+            canceller = mkOption {
+              description = ''
+                The shell command invoked when the user becomes active after
+                the timer has gone off, but before the next timer (if any).
+                Optional.
+              '';
+              type = types.str;
+              default = "";
+            };
+          };
+        }));
+      };
+      extraOptions = mkOption {
+        type = types.listOf types.str;
+        default = [ ];
+        example = literalExample ''
+          [ "--socket" "\''${XDG_RUNTIME_DIR}/xidlehook.socket" "--not-when-fullscreen" "--not-when-audio" ]
+        '';
+        description = ''
+          Additional command-line arguments to pass to
+          <command>xidlehook</command>.
+        '';
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    environment.systemPackages = with pkgs; [ xidlehook ];
+    systemd.user.services.xidlehook = {
+      description = "xidlehook service";
+      wantedBy = [ "graphical-session.target" ];
+      partOf = [ "graphical-session.target" ];
+      serviceConfig = {
+        ExecStart = strings.concatStringsSep " "
+          ([ "${pkgs.xidlehook}/bin/xidlehook" ] ++ cfg.extraOptions ++ flatten
+            (map (timer: [
+              "--timer"
+              (toString timer.duration)
+              (escapeShellArg timer.command)
+              (escapeShellArg (timer.canceller or ""))
+            ]) cfg.timers));
+        Restart = "always";
+      };
+    };
+    assertions = (map (timer: {
+      assertion = builtins.substring 0 1 timer.command == "/";
+      message = "Please specify canonical paths for `services.xserver.xidlehook.timers` commands";
+    }) cfg.timers) ++ (map (timer: {
+      assertion = (timer.canceller or "") != "" -> builtins.substring 0 1 timer.canceller == "/";
+      message = "Please specify canonical paths for `services.xserver.xidlehook.timers` cancellers";
+    }) cfg.timers);
+  };
+}
diff --git a/nixos/tests/xidlehook.nix b/nixos/tests/xidlehook.nix
new file mode 100644
index 000000000000..41671b9a5f73
--- /dev/null
+++ b/nixos/tests/xidlehook.nix
@@ -0,0 +1,24 @@
+import ./make-test-python.nix ({ pkgs, lib, ... }:
+
+with lib;
+
+{
+  name = "xidlehook";
+  meta.maintainers = with pkgs.stdenv.lib.maintainers; [ chkno ];
+
+  nodes.machine = {
+    imports = [ ./common/x11.nix ./common/user-account.nix ];
+
+    services.xserver.displayManager.auto.user = "bob";
+    services.xserver.xidlehook.enable = true;
+    services.xserver.xidlehook.time = 1;
+  };
+
+  testScript = ''
+    machine.start()
+    machine.wait_for_x()
+    machine.fail("pgrep xlock")
+    machine.sleep(120)
+    machine.succeed("pgrep xlock")
+  '';
+})
