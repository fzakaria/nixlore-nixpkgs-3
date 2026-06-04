From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] nixos/activation: run nixos-init activate from the bash script
Date: Thu, 04 Jun 2026 11:17:17 +0000
Message-ID: <527922.patch.3cc7a7794696@nixpkgs.nixlore.dev>
In-Reply-To: <527922@nixpkgs.nixlore.dev>
References: <527922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527922/commits/3cc7a7794696f0cdde61220ff3f80db11b26dd2a
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replace the activation script snippets that are covered by
`nixos-init activate` by calling that, to reduce duplication between
the bash and rust implementations.
The main change is that we switch /run/current-system earlier, which
is noted in the release notes.
We provide a variable that contains the store path of the old generation.
---
 .../development/activation-script.section.md  |  8 ++--
 nixos/modules/config/shells-environment.nix   | 20 +--------
 nixos/modules/services/hardware/udev.nix      | 13 +-----
 .../system/activation/activation-script.nix   | 41 +++++++++----------
 nixos/modules/system/boot/modprobe.nix        |  9 +---
 nixos/modules/system/etc/etc.nix              |  9 +++-
 .../tests/activation/etc-overlay-mutable.nix  | 32 +++++++++++++++
 pkgs/by-name/ni/nixos-init/README.md          | 15 ++++---
 8 files changed, 79 insertions(+), 68 deletions(-)

diff --git a/nixos/doc/manual/development/activation-script.section.md b/nixos/doc/manual/development/activation-script.section.md
index da6b1e4526b5..72c30823ec69 100644
--- a/nixos/doc/manual/development/activation-script.section.md
+++ b/nixos/doc/manual/development/activation-script.section.md
@@ -40,11 +40,13 @@ There are some snippets NixOS enables by default because disabling them would
 most likely break your system. This section lists a few of them and what they
 do:
 
-- `binsh` creates `/bin/sh` which points to the runtime shell
 - `etc` sets up the contents of `/etc`, this includes systemd units and
   excludes `/etc/passwd`, `/etc/group`, and `/etc/shadow` (which are managed by
   the `users` snippet)
-- `modprobe` sets the path to the `modprobe` binary for module auto-loading
 - `users` creates and removes users and groups by managing `/etc/passwd`,
   `/etc/group` and `/etc/shadow`. This also creates home directories
-- `usrbinenv` creates `/usr/bin/env`
+
+Before any snippet runs, `nixos-init` updates `/run/current-system`, creates
+`/bin/sh` and `/usr/bin/env`, and sets the kernel's `modprobe` and firmware
+paths. The `binsh`, `modprobe`, `udevd` and `usrbinenv` snippets are empty and
+only exist so that other snippets can still depend on them.
diff --git a/nixos/modules/config/shells-environment.nix b/nixos/modules/config/shells-environment.nix
index 940ca525e930..62677c7ebbcf 100644
--- a/nixos/modules/config/shells-environment.nix
+++ b/nixos/modules/config/shells-environment.nix
@@ -280,24 +280,8 @@ in
       ''}
     '';
 
-    # /bin/sh is required by e.g. system(). /bin is a symlink to usr/bin to
-    # avoid the unmerged-usr taint.
-    system.activationScripts.binsh = lib.stringAfter [ "stdio" ] (
-      lib.optionalString cfg.createBinSh ''
-        mkdir -p -m 0755 /usr/bin
-        ln -sfn "${cfg.binsh}" /usr/bin/.sh.tmp
-        mv /usr/bin/.sh.tmp /usr/bin/sh # atomically replace /usr/bin/sh
-
-        rm -rf /.bin.tmp # clear stale dir from a previous failed activation
-        ln -sfn usr/bin /.bin.tmp
-        if [ -d /bin ] && [ ! -L /bin ]; then
-          mv --exchange --no-target-directory /.bin.tmp /bin
-          rm -rf /.bin.tmp
-        else
-          mv --no-target-directory /.bin.tmp /bin # atomically replace /bin
-        fi
-      ''
-    );
+    # Handled by nixos-init activate, kept as an empty stub for deps compat.
+    system.activationScripts.binsh = lib.stringAfter [ "stdio" ] "";
 
   };
 
diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
index f9d145507f53..c43380d7983a 100644
--- a/nixos/modules/services/hardware/udev.nix
+++ b/nixos/modules/services/hardware/udev.nix
@@ -519,17 +519,8 @@ in
       (isYes "NET")
     ];
 
-    system.activationScripts.udevd = lib.mkIf config.boot.kernel.enable ''
-      # The deprecated hotplug uevent helper is not used anymore
-      if [ -e /proc/sys/kernel/hotplug ]; then
-        echo "" > /proc/sys/kernel/hotplug
-      fi
-
-      # Allow the kernel to find our firmware.
-      if [ -e /sys/module/firmware_class/parameters/path ]; then
-        echo -n "${config.hardware.firmware}/lib/firmware" > /sys/module/firmware_class/parameters/path
-      fi
-    '';
+    # Handled by nixos-init activate, kept as an empty stub for deps compat.
+    system.activationScripts.udevd = "";
 
     systemd.services.systemd-udevd = {
       restartTriggers = [ config.environment.etc."udev/rules.d".source ];
diff --git a/nixos/modules/system/activation/activation-script.nix b/nixos/modules/system/activation/activation-script.nix
index 0d7d167e933e..95cacaf5abad 100644
--- a/nixos/modules/system/activation/activation-script.nix
+++ b/nixos/modules/system/activation/activation-script.nix
@@ -65,6 +65,24 @@ let
       # Ensure a consistent umask.
       umask 0022
 
+      # Capture the previous system before nixos-init updates
+      # /run/current-system, so snippets that need to compare against
+      # the old generation can use $oldSystemConfig.
+      oldSystemConfig="$(readlink -e /run/current-system || true)"
+      export oldSystemConfig
+
+      ${lib.optionalString (!onlyDry && config.system.etc.overlay.enable) ''
+        # If this activation gets interrupted, the next one must still remount /etc.
+        if [[ -n "$oldSystemConfig" ]] && [[ "$(readlink -f "$oldSystemConfig/etc")" != "$(readlink -f "$systemConfig/etc")" ]]; then
+          mkdir -p /run/nixos
+          touch /run/nixos/etc-pending
+        fi
+      ''}
+
+      ${lib.optionalString (!onlyDry) ''
+        ${config.system.nixos-init.package}/bin/activate "$systemConfig"
+      ''}
+
       ${lib.concatStringsSep "\n" (
         lib.filter (v: v != "") (
           textClosureList withDrySnippets (attrNames (lib.filterAttrs (_: v: v.text != "") withDrySnippets))
@@ -72,12 +90,6 @@ let
       )}
     ''
     + optionalString (!onlyDry) ''
-      # Make this configuration the current configuration.
-      # The readlink is there to ensure that when $systemConfig = /system
-      # (which is a symlink to the store), /run/current-system is still
-      # used as a garbage collection root.
-      ln -sfn "$(readlink -f "$systemConfig")" /run/current-system
-
       exit $_status
     '';
 
@@ -296,21 +308,8 @@ in
       "L+ /nix/var/nix/gcroots/current-system - - - - /run/current-system"
     ];
 
-    system.activationScripts.usrbinenv = lib.optionalString config.environment.createUsrBinEnv (
-      if config.environment.usrbinenv != null then
-        ''
-          mkdir -p /usr/bin
-          chmod 0755 /usr/bin
-          ln -sfn ${config.environment.usrbinenv} /usr/bin/.env.tmp
-          mv /usr/bin/.env.tmp /usr/bin/env # atomically replace /usr/bin/env
-        ''
-      else
-        ''
-          rm -f /usr/bin/env
-          if test -d /usr/bin; then rmdir --ignore-fail-on-non-empty /usr/bin; fi
-          if test -d /usr; then rmdir --ignore-fail-on-non-empty /usr; fi
-        ''
-    );
+    # Handled by nixos-init activate, kept as an empty stub for deps compat.
+    system.activationScripts.usrbinenv = "";
 
     systemd.user = lib.mkIf config.system.activatable {
       services.nixos-activation = {
diff --git a/nixos/modules/system/boot/modprobe.nix b/nixos/modules/system/boot/modprobe.nix
index c8df4aa9cce9..dd66ff78eae2 100644
--- a/nixos/modules/system/boot/modprobe.nix
+++ b/nixos/modules/system/boot/modprobe.nix
@@ -89,13 +89,8 @@ in
 
     environment.systemPackages = [ pkgs.kmod ];
 
-    system.activationScripts.modprobe = ''
-      # Allow the kernel to find our wrapped modprobe (which searches
-      # in the right location in the Nix store for kernel modules).
-      # We need this when the kernel (or some module) auto-loads a
-      # module.
-      echo ${pkgs.kmod}/bin/modprobe > /proc/sys/kernel/modprobe
-    '';
+    # Handled by nixos-init activate, kept as an empty stub for deps compat.
+    system.activationScripts.modprobe = "";
 
   };
 
diff --git a/nixos/modules/system/etc/etc.nix b/nixos/modules/system/etc/etc.nix
index d680e7215c9c..0ac10b402fb4 100644
--- a/nixos/modules/system/etc/etc.nix
+++ b/nixos/modules/system/etc/etc.nix
@@ -284,8 +284,8 @@ in
           # To a large extent this mimics what composefs does. Because
           # it's relatively simple, however, we avoid the composefs dependency.
           # Since this script is not idempotent, it should not run when etc hasn't
-          # changed.
-          if [[ ! $IN_NIXOS_SYSTEMD_STAGE1 ]] && [[ "${config.system.build.etc}/etc" != "$(readlink -f /run/current-system/etc)" ]]; then
+          # changed, unless a previous activation was interrupted before the remount.
+          if [[ ! $IN_NIXOS_SYSTEMD_STAGE1 ]] && [[ -e /run/nixos/etc-pending || "${config.system.build.etc}/etc" != "$(readlink -f "''${oldSystemConfig:-/nonexistent}/etc" 2>/dev/null)" ]]; then
             echo "remounting /etc..."
 
             ${lib.optionalString config.system.etc.overlay.mutable ''
@@ -369,6 +369,11 @@ in
                 rmdir "$mountPoint"
               fi
             done
+
+            # Set by the ERR trap of the activation script.
+            if (( ''${_localstatus:-0} == 0 )); then
+              rm -f /run/nixos/etc-pending
+            fi
           fi
         ''
       else
diff --git a/nixos/tests/activation/etc-overlay-mutable.nix b/nixos/tests/activation/etc-overlay-mutable.nix
index d2673bb6264d..d7439b4e07ad 100644
--- a/nixos/tests/activation/etc-overlay-mutable.nix
+++ b/nixos/tests/activation/etc-overlay-mutable.nix
@@ -11,6 +11,16 @@
       system.etc.overlay.enable = true;
       system.etc.overlay.mutable = true;
 
+      environment.systemPackages = [ pkgs.nixos-enter ];
+
+      system.activationScripts.interrupt = ''
+        if [[ -e /run/interrupt-activation ]]; then
+          rm /run/interrupt-activation
+          kill -KILL $$
+        fi
+      '';
+      system.activationScripts.etc.deps = [ "interrupt" ];
+
       environment.etc = {
         modetest = {
           text = "foo";
@@ -56,6 +66,7 @@
   testScript = # python
     ''
       newergen = machine.succeed("realpath /run/current-system/specialisation/newer-generation/bin/switch-to-configuration").rstrip()
+      newgen_toplevel = machine.succeed("realpath /run/current-system/specialisation/new-generation").rstrip()
 
       with subtest("/run/nixos-etc-metadata/ is mounted"):
         print(machine.succeed("mountpoint /run/nixos-etc-metadata"))
@@ -97,6 +108,15 @@
         assert machine.succeed("head -c 10 /etc/bigfile") == "aaaaaaaaaa"
         machine.succeed("getfattr -h -n trusted.overlay.redirect /run/nixos-etc-metadata/bigfile")
 
+      with subtest("nixos-enter mounts /etc without a previous generation"):
+        toplevel = machine.succeed("realpath /run/current-system").strip()
+        machine.succeed("mkdir -p /target/etc /target/nix/store && touch /target/etc/NIXOS")
+        machine.succeed("mount --rbind /nix/store /target/nix/store")
+        entered_inlinetest = machine.succeed(
+          f"nixos-enter --silent --root /target --system {toplevel} -c 'cat /etc/inlinetest'"
+        )
+        t.assertEqual("inline-content\n", entered_inlinetest)
+
       with subtest("switching to the same generation"):
         machine.succeed("/run/current-system/bin/switch-to-configuration test")
 
@@ -147,6 +167,18 @@
         assert numOfTmpMounts == 0, f"Found {numOfTmpMounts} remaining tmpmounts"
         assert numOfMetaMounts == 1, f"Found {numOfMetaMounts} remaining metamounts"
 
+      with subtest("rerunning an interrupted activation remounts /etc"):
+        machine.succeed("touch /run/interrupt-activation")
+        machine.fail(f"{newgen_toplevel}/activate")
+        t.assertEqual(newgen_toplevel, machine.succeed("readlink /run/current-system").strip())
+        machine.succeed("test -e /etc/newergen")
+        machine.fail("test -e /etc/newgen")
+
+        machine.succeed(f"{newgen_toplevel}/activate")
+        t.assertEqual("newgen", machine.succeed("cat /etc/newgen"))
+        machine.fail("test -e /etc/newergen")
+        machine.fail("test -e /run/nixos/etc-pending")
+
       with subtest("stale opaque markers are cleared by initrd on boot (NixOS/nixpkgs#505475)"):
         # Simulate the bug precondition: an opaque /pam.d in the upperdir.
         # /pam.d is guaranteed to exist as a directory in the metadata layer.
diff --git a/pkgs/by-name/ni/nixos-init/README.md b/pkgs/by-name/ni/nixos-init/README.md
index 96b50f3449ce..f7c8ccb145f9 100644
--- a/pkgs/by-name/ni/nixos-init/README.md
+++ b/pkgs/by-name/ni/nixos-init/README.md
@@ -34,11 +34,8 @@ robust.
 ## Invariants
 
 For now, this does not try to replace all uses of `system.activationScripts`.
-For the first iteration it only tries to offer an alternative to the
-prepare-root in the systemd initrd.
-
-It never intends to improve or replace scripted initrd. Scripted initrd is
-being phased out, supporting it is out of scope.
+It offers an alternative to the prepare-root in the initrd, and performs the
+core steps of the activation script.
 
 ## Components
 
@@ -49,6 +46,10 @@ closure. Currently nixos-init comes in at ~500 KiB.
 
 - `initrd-init`: Initializes the system on boot, setting up the tree for
   systemd to start.
+- `activate`: Activates a system configuration on the running system. It updates
+  `/run/current-system`, the kernel's modprobe and firmware paths,
+  `/usr/bin/env` and `/bin/sh`. The activation script calls it before running
+  any snippets.
 - `find-etc`: Finds the `/etc` paths in `/sysroot` so that the initrd doesn't
   directly depend on the toplevel, reducing the need to rebuild the initrd on
   every generation.
@@ -67,4 +68,6 @@ Current usages of `activationScripts`:
 2. Re-activation of the system via switch-to-configuration.
 3. Installation of a system with `nixos-enter` (chroot).
 
-Currently, `nixos-init` only addresses 1.1. At least 1.2 is also in scope.
+Currently, `nixos-init` fully addresses 1.1. For the others, `activate` handles
+the core steps, while `/etc`, users and groups are still set up by
+`activationScripts`.
