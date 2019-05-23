From: "Travis Athougies" <iammisc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/80] More runit dev work
Date: Thu, 23 May 2019 20:54:28 +0000
Message-ID: <61972.patch.2381d25612ab@nixpkgs.nixlore.dev>
In-Reply-To: <61972@nixpkgs.nixlore.dev>
References: <61972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61972/commits/2381d25612ab6a150c7237a1a1a5ae89914821bb
X-GitHub-Login: tathougies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/power-management.nix     |  8 +++-
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/services/hardware/udev.nix      | 21 ++++++++-
 nixos/modules/services/networking/dhcpcd.nix  |  5 +-
 nixos/modules/system/activation/top-level.nix |  8 ++--
 nixos/modules/system/boot/init.nix            | 27 +++++++++++
 nixos/modules/system/boot/runit.nix           | 47 +++++++++++++++++--
 nixos/modules/system/boot/shutdown.nix        |  2 -
 nixos/modules/system/boot/stage-1-init.sh     |  2 +-
 nixos/modules/system/boot/stage-1.nix         | 22 +++++----
 nixos/modules/system/boot/stage-2-init.sh     |  7 +--
 nixos/modules/system/boot/stage-2.nix         | 12 +++++
 nixos/modules/system/boot/systemd.nix         | 24 ++++++++++
 pkgs/development/libraries/dbus/default.nix   |  8 ++--
 .../development/libraries/libusb1/default.nix |  8 ++--
 pkgs/os-specific/linux/lvm2/default.nix       | 20 ++++----
 16 files changed, 176 insertions(+), 46 deletions(-)
 create mode 100644 nixos/modules/system/boot/init.nix

diff --git a/nixos/modules/config/power-management.nix b/nixos/modules/config/power-management.nix
index 0277f1ad11e9..cf77ba5f4acd 100644
--- a/nixos/modules/config/power-management.nix
+++ b/nixos/modules/config/power-management.nix
@@ -26,6 +26,12 @@ in
           '';
       };
 
+      initResumeCommands = mkOption {
+        type = types.lines;
+        description = "Commands executed by the init system after the system resumes from suspend-to-RAM";
+        internal = true;
+      };
+
       resumeCommands = mkOption {
         type = types.lines;
         default = "";
@@ -94,7 +100,7 @@ in
         after = [ "suspend.target" "hibernate.target" "hybrid-sleep.target" ];
         script =
           ''
-            ${config.systemd.package}/bin/systemctl try-restart post-resume.target
+            ${cfg.initResumeCommands}
             ${cfg.resumeCommands}
             ${cfg.powerUpCommands}
           '';
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index cb4d23dca0cd..1f0643ab8bdd 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -767,6 +767,7 @@
   ./system/boot/coredump.nix
   ./system/boot/emergency-mode.nix
   ./system/boot/grow-partition.nix
+  ./system/boot/init.nix
   ./system/boot/initrd-network.nix
   ./system/boot/initrd-ssh.nix
   ./system/boot/kernel.nix
diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
index f768c3d828df..8d26a109a45a 100644
--- a/nixos/modules/services/hardware/udev.nix
+++ b/nixos/modules/services/hardware/udev.nix
@@ -7,6 +7,7 @@ let
   cfg = config.services.udev;
 
   udev = cfg.package;
+  nativeUdev = cfg.package.nativeDrv;
 
   extraUdevRules = pkgs.writeTextFile {
     name = "extra-udev-rules";
@@ -181,16 +182,34 @@ in
     services.udev = {
 
       package = mkOption {
-        type = types.nullOr types.package;
+        type = types.package;
         description = "Default udev package to use";
       };
 
+      udevd = mkOption {
+        type = types.string;
+        internal = true;
+        description = "Name of udevd executable provided by system";
+      };
+
+      udevdPath = mkOption {
+        type = types.string;
+        internal = true;
+        description = "Path to udev binary in the nix store";
+      };
+
       enable = mkOption {
         type = types.bool;
         default = true;
         description = "Whether or not to enable udev";
       };
 
+      builtinUdevRulesCommands = mkOption {
+        type = types.lines;
+        description = "Commands to copy the builtin udev rules from the derivation to the initial ramdisk";
+        internal = true;
+      };
+
       packages = mkOption {
         type = types.listOf types.path;
         default = [];
diff --git a/nixos/modules/services/networking/dhcpcd.nix b/nixos/modules/services/networking/dhcpcd.nix
index efdbca5d52e8..9909e4de62db 100644
--- a/nixos/modules/services/networking/dhcpcd.nix
+++ b/nixos/modules/services/networking/dhcpcd.nix
@@ -71,7 +71,10 @@ let
           # anything ever again ("couldn't resolve ..., giving up on
           # it"), so we silently lose time synchronisation. This also
           # applies to openntpd.
-          ${config.systemd.package}/bin/systemctl try-reload-or-restart ntpd.service openntpd.service || true
+          # TODO: polymorphic init systems
+          ${lib.optionalString config.systemd.enable ''
+            ${config.systemd.package}/bin/systemctl try-reload-or-restart ntpd.service openntpd.service || true
+            ''}
       fi
 
       ${cfg.runHook}
diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
index c431e6e09507..0c84de36fabd 100644
--- a/nixos/modules/system/activation/top-level.nix
+++ b/nixos/modules/system/activation/top-level.nix
@@ -69,10 +69,8 @@ let
 
       ln -s ${config.system.build.etc}/etc $out/etc
       ln -s ${config.system.path} $out/sw
-      ln -s "$systemd" $out/systemd
 
       echo -n "$configurationName" > $out/configuration-name
-      echo -n "systemd ${toString config.systemd.package.interfaceVersion}" > $out/init-interface-version
       echo -n "$nixosLabel" > $out/nixos-version
       echo -n "${pkgs.stdenv.hostPlatform.system}" > $out/system
 
@@ -90,6 +88,7 @@ let
 
       echo -n "${toString config.system.extraDependencies}" > $out/extra-dependencies
 
+      ${config.system.init.extraSystemBuilderCmds}
       ${config.system.extraSystemBuilderCmds}
     '';
 
@@ -98,7 +97,7 @@ let
   # kernel, systemd units, init scripts, etc.) as well as a script
   # `switch-to-configuration' that activates the configuration and
   # makes it bootable.
-  baseSystem = pkgs.stdenvNoCC.mkDerivation {
+  baseSystem = pkgs.stdenvNoCC.mkDerivation ({
     name = let hn = config.networking.hostName;
                nn = if (hn != "") then hn else "unnamed";
         in "nixos-system-${nn}-${config.system.nixos.label}";
@@ -107,7 +106,6 @@ let
     buildCommand = systemBuilder;
 
     inherit (pkgs) utillinux coreutils;
-    systemd = config.systemd.package;
     shell = "${pkgs.bash}/bin/sh";
     su = "${pkgs.shadow.su}/bin/su";
 
@@ -124,7 +122,7 @@ let
     # Needed by switch-to-configuration.
 
     perl = "${pkgs.perl}/bin/perl " + (concatMapStringsSep " " (lib: "-I${lib}/${pkgs.perl.libPrefix}") (with pkgs.perlPackages; [ FileSlurp NetDBus XMLParser XMLTwig ]));
-  };
+  } // config.system.init.extraBaseSystemAttrs);
 
   # Handle assertions and warnings
 
diff --git a/nixos/modules/system/boot/init.nix b/nixos/modules/system/boot/init.nix
new file mode 100644
index 000000000000..3e06e07c6174
--- /dev/null
+++ b/nixos/modules/system/boot/init.nix
@@ -0,0 +1,27 @@
+{ config, lib, ... }:
+
+{
+  options = with lib; {
+    system.init = {
+      extraBaseSystemAttrs = mkOption {
+        type = types.attrsOf types.path;
+        default = {};
+        internal = true;
+        description = ''
+          Extra environment variables to pass to baseSystem builder
+        '';
+      };
+
+      extraSystemBuilderCmds = mkOption {
+        type = types.lines;
+        internal = true;
+        description = ''
+          A set of commands to be run before the other
+          extraSystemBuilderCmds, meant to initialize the init system
+        '';
+      };
+    };
+  };
+
+  config = { };
+}
diff --git a/nixos/modules/system/boot/runit.nix b/nixos/modules/system/boot/runit.nix
index e86fc7c60fad..dd4f910885d0 100644
--- a/nixos/modules/system/boot/runit.nix
+++ b/nixos/modules/system/boot/runit.nix
@@ -17,8 +17,49 @@ with lib;
     };
   };
 
-  config = mkIf config.runit.enable {
-    environment.systemPackages = [ config.runit.package ];
-  };
+  config =
+    let runit = config.runit.package;
+        poweroff = pkgs.writeScript "runit-poweroff" ''
+          ${lib.getBin runit}/bin/runit-init 0
+        '';
+    in mkIf config.runit.enable {
+      environment.systemPackages = [ config.runit.package ];
+
+      boot.kernel.sysctl."kernel.poweroff_cmd" = "${poweroff}";
+
+      services.udev.package = pkgs.eudev;
+      services.udev.udevd = "udevd";
+      services.udev.udevdPath = "${config.services.udev.package}/bin/udevd";
+      services.udev.builtinUdevRulesCommands = ''
+        cp -v ${config.services.udev.package}/var/lib/udev/rules.d/60-cdrom_id.rules $out/
+        cp -v ${config.services.udev.package}/var/lib/udev/rules.d/60-persistent-storage.rules $out/
+        cp -v ${config.services.udev.package}/var/lib/udev/rules.d/80-drivers.rules $out/
+      '';
+
+      nixpkgs.overlays = [
+        (self: super: {
+           udev = super.eudev;
+
+           procps = super.procps.override { withSystemd = false; };
+
+           utillinux = super.utillinux.override { systemd = null; };
+
+           lvm2 = super.lvm2.override { enable_systemd = false; systemd = null;
+                                        udev = config.services.udev.package; };
+
+           dbus = super.dbus.override { systemdSupport = false; };
+
+           libusb1 = super.libusb1.override { systemdSupport = false; systemd = null; };
+
+         })
+      ];
+
+      system.init.extraSystemBuilderCmds = "";
+
+      boot.startInitCommands = ''
+        echo "starting runit..."
+        PATH="$PATH:/run/current-system/sw/bin/" runit-init
+      '';
+    };
 
 }
diff --git a/nixos/modules/system/boot/shutdown.nix b/nixos/modules/system/boot/shutdown.nix
index 11041066e07c..e31a61c1294e 100644
--- a/nixos/modules/system/boot/shutdown.nix
+++ b/nixos/modules/system/boot/shutdown.nix
@@ -22,6 +22,4 @@ with lib;
       };
     };
 
-  boot.kernel.sysctl."kernel.poweroff_cmd" = "${config.systemd.package}/sbin/poweroff";
-
 }
diff --git a/nixos/modules/system/boot/stage-1-init.sh b/nixos/modules/system/boot/stage-1-init.sh
index 06c35ec646f1..361a3b9371cc 100644
--- a/nixos/modules/system/boot/stage-1-init.sh
+++ b/nixos/modules/system/boot/stage-1-init.sh
@@ -207,7 +207,7 @@ echo "running udev..."
 mkdir -p /etc/udev
 ln -sfn @udevRules@ /etc/udev/rules.d
 mkdir -p /dev/.mdadm
-systemd-udevd --daemon
+@udevd@ --daemon
 udevadm trigger --action=add
 udevadm settle
 
diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
index e7167999a6f8..19df51e8ef2f 100644
--- a/nixos/modules/system/boot/stage-1.nix
+++ b/nixos/modules/system/boot/stage-1.nix
@@ -9,7 +9,8 @@ with lib;
 
 let
 
-  udev = config.systemd.package;
+  udev = config.services.udev.package;
+  udevEnabled = config.services.udev.enable;
 
   modulesTree = config.system.modulesTree;
   firmware = config.hardware.firmware;
@@ -116,12 +117,14 @@ let
       copy_bin_and_libs ${pkgs.mdadm}/sbin/mdadm
       copy_bin_and_libs ${pkgs.mdadm}/sbin/mdmon
 
-      # Copy udev.
-      copy_bin_and_libs ${udev}/lib/systemd/systemd-udevd
-      copy_bin_and_libs ${udev}/bin/udevadm
-      for BIN in ${udev}/lib/udev/*_id; do
-        copy_bin_and_libs $BIN
-      done
+      ${lib.optionalString udevEnabled ''
+        # Copy udev.
+        copy_bin_and_libs ${config.services.udev.udevdPath}
+        copy_bin_and_libs ${udev}/bin/udevadm
+        for BIN in ${udev}/lib/udev/*_id; do
+          copy_bin_and_libs $BIN
+        done
+       ''}
 
       # Copy modprobe.
       copy_bin_and_libs ${pkgs.kmod}/bin/kmod
@@ -203,9 +206,7 @@ let
 
       echo 'ENV{LD_LIBRARY_PATH}="${extraUtils}/lib"' > $out/00-env.rules
 
-      cp -v ${udev}/lib/udev/rules.d/60-cdrom_id.rules $out/
-      cp -v ${udev}/lib/udev/rules.d/60-persistent-storage.rules $out/
-      cp -v ${udev}/lib/udev/rules.d/80-drivers.rules $out/
+      ${config.services.udev.builtinUdevRulesCommands}
       cp -v ${pkgs.lvm2}/lib/udev/rules.d/*.rules $out/
       ${config.boot.initrd.extraUdevRulesCommands}
 
@@ -261,6 +262,7 @@ let
     inherit (config.boot) resumeDevice;
 
     inherit (config.system.build) earlyMountScript;
+    inherit (config.services.udev) udevd;
 
     inherit (config.boot.initrd) checkJournalingFS
       preLVMCommands preDeviceCommands postDeviceCommands postMountCommands preFailCommands kernelModules;
diff --git a/nixos/modules/system/boot/stage-2-init.sh b/nixos/modules/system/boot/stage-2-init.sh
index 03daafa1ce4f..f61630d1d66c 100644
--- a/nixos/modules/system/boot/stage-2-init.sh
+++ b/nixos/modules/system/boot/stage-2-init.sh
@@ -164,9 +164,4 @@ ln -sfn /run/booted-system /nix/var/nix/gcroots/booted-system
 exec 1>&$logOutFd 2>&$logErrFd
 exec {logOutFd}>&- {logErrFd}>&-
 
-
-# Start systemd.
-echo "starting systemd..."
-PATH=/run/current-system/systemd/lib/systemd:@fsPackagesPath@ \
-    LOCALE_ARCHIVE=/run/current-system/sw/lib/locale/locale-archive \
-    exec systemd
+PATH=@fsPackagesPath@ @shell@ @startInitCommands@
diff --git a/nixos/modules/system/boot/stage-2.nix b/nixos/modules/system/boot/stage-2.nix
index acd9992753e4..b13d8983a43d 100644
--- a/nixos/modules/system/boot/stage-2.nix
+++ b/nixos/modules/system/boot/stage-2.nix
@@ -23,6 +23,11 @@ let
         ${config.boot.postBootCommands}
         ${config.powerManagement.powerUpCommands}
       '';
+
+    startInitCommands = pkgs.writeText "start-init"
+      ''
+        ${config.boot.startInitCommands}
+      '';
   };
 
 in
@@ -31,6 +36,13 @@ in
   options = {
 
     boot = {
+      startInitCommands = mkOption {
+        type = types.lines;
+        description = ''
+          Shell commands to launch the init program (usually systemd)
+        '';
+        internal = true;
+      };
 
       postBootCommands = mkOption {
         default = "";
diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 0a60f33b2cb4..3878f3140843 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -907,6 +907,30 @@ in
     systemd.services.systemd-remount-fs.unitConfig.ConditionVirtualization = "!container";
     systemd.services.systemd-random-seed.unitConfig.ConditionVirtualization = "!container";
 
+    boot.kernel.sysctl."kernel.poweroff_cmd" = "${config.systemd.package}/sbin/poweroff";
+
+    powerManagement.initResumeCommands = "${config.systemd.package}/bin/systemctl try-restart post-resume.target";
+
+    system.init.extraBaseSystemAttrs = { systemd = "${cfg.package}"; };
+    system.init.extraSystemBuilderCmds = ''
+      ln -s "$systemd" $out/systemd
+      echo -n "systemd ${toString cfg.package.interfaceVersion}" > $out/init-interface-version
+    '';
+    services.udev.udevd = "systemd-udevd";
+    services.udev.udevdPath = "${config.services.udev.package}/lib/systemd/systemd-udevd";
+    services.udev.builtinUdevRulesCommands = ''
+      cp -v ${config.services.udev.package}/lib/udev/rules.d/60-cdrom_id.rules $out/
+      cp -v ${config.services.udev.package}/lib/udev/rules.d/60-persistent-storage.rules $out/
+      cp -v ${config.services.udev.package}/lib/udev/rules.d/80-drivers.rules $out/
+    '';
+
+    boot.startInitCommands = ''
+      # Start systemd.
+      echo "starting systemd..."
+      PATH="/run/current-system/systemd/lib/systemd:$PATH" \
+          LOCALE_ARCHIVE=/run/current-system/sw/lib/locale/locale-archive \
+          exec systemd
+    '';
   };
 
   # FIXME: Remove these eventually.
diff --git a/pkgs/development/libraries/dbus/default.nix b/pkgs/development/libraries/dbus/default.nix
index d771fed6feaa..78fb237b496a 100644
--- a/pkgs/development/libraries/dbus/default.nix
+++ b/pkgs/development/libraries/dbus/default.nix
@@ -48,14 +48,12 @@ self = stdenv.mkDerivation {
       "--with-session-socket-dir=/tmp"
       "--with-system-pid-file=/run/dbus/pid"
       "--with-system-socket=/run/dbus/system_bus_socket"
+      "--with-systemdsystemunitdir=$(out)/etc/systemd/system"
+      "--with-systemduserunitdir=$(out)/etc/systemd/user"
       "--enable-user-session"
       "--datadir=/etc"
       "--libexecdir=$(out)/libexec"
-    ] ++ lib.optional (!x11Support) "--without-x"
-      ++ lib.optionals systemdSupport [
-           "--with-systemdsystemunitdir=$(out)/etc/systemd/system"
-           "--with-systemduserunitdir=$(out)/etc/systemd/user"
-         ];
+    ] ++ lib.optional (!x11Support) "--without-x";
 
     # Enable X11 autolaunch support in libdbus. This doesn't actually depend on X11
     # (it just execs dbus-launch in dbus.tools), contrary to what the configure script demands.
diff --git a/pkgs/development/libraries/libusb1/default.nix b/pkgs/development/libraries/libusb1/default.nix
index ac5c38a34f11..eedd4b138bb3 100644
--- a/pkgs/development/libraries/libusb1/default.nix
+++ b/pkgs/development/libraries/libusb1/default.nix
@@ -1,4 +1,5 @@
-{ stdenv, fetchurl, pkgconfig, systemd ? null, libobjc, IOKit }:
+{ stdenv, lib, fetchurl, pkgconfig, systemd ? null, udev ? null, libobjc, IOKit
+, systemdSupport ? stdenv.isLinux }:
 
 stdenv.mkDerivation rec {
   name = "libusb-1.0.22";
@@ -12,13 +13,14 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ pkgconfig ];
   propagatedBuildInputs =
-    stdenv.lib.optional stdenv.isLinux systemd ++
+    stdenv.lib.optional systemdSupport systemd ++
+    lib.optional (!(isNull udev)) udev ++
     stdenv.lib.optionals stdenv.isDarwin [ libobjc IOKit ];
 
   NIX_LDFLAGS = stdenv.lib.optionalString stdenv.isLinux "-lgcc_s";
 
   preFixup = stdenv.lib.optionalString stdenv.isLinux ''
-    sed 's,-ludev,-L${systemd.lib}/lib -ludev,' -i $out/lib/libusb-1.0.la
+    sed 's,-ludev,-L${lib.getLib udev}/lib -ludev,' -i $out/lib/libusb-1.0.la
   '';
 
   meta = with stdenv.lib; {
diff --git a/pkgs/os-specific/linux/lvm2/default.nix b/pkgs/os-specific/linux/lvm2/default.nix
index 096eefe8a68f..4b428acdd8e5 100644
--- a/pkgs/os-specific/linux/lvm2/default.nix
+++ b/pkgs/os-specific/linux/lvm2/default.nix
@@ -1,5 +1,5 @@
-{ stdenv, fetchurl, fetchpatch, pkgconfig, systemd, udev, utillinux, libuuid
-, thin-provisioning-tools, enable_dmeventd ? false }:
+{ lib, stdenv, fetchurl, fetchpatch, pkgconfig, systemd, udev, utillinux, libuuid
+, thin-provisioning-tools, enable_dmeventd ? false, enable_systemd ? true }:
 
 let
   version = "2.02.177";
@@ -31,8 +31,10 @@ stdenv.mkDerivation {
 
   preConfigure =
     ''
-      substituteInPlace scripts/lvm2_activation_generator_systemd_red_hat.c \
-        --replace /usr/bin/udevadm ${systemd}/bin/udevadm
+      ${lib.optionalString enable_systemd ''
+         substituteInPlace scripts/lvm2_activation_generator_systemd_red_hat.c \
+            --replace /usr/bin/udevadm ${systemd}/bin/udevadm
+        ''}
 
       sed -i /DEFAULT_SYS_DIR/d Makefile.in
       sed -i /DEFAULT_PROFILE_DIR/d conf/Makefile.in
@@ -72,10 +74,12 @@ stdenv.mkDerivation {
       substituteInPlace $out/lib/udev/rules.d/13-dm-disk.rules \
         --replace $out/sbin/blkid ${utillinux}/sbin/blkid
 
-      # Systemd stuff
-      mkdir -p $out/etc/systemd/system $out/lib/systemd/system-generators
-      cp scripts/blk_availability_systemd_red_hat.service $out/etc/systemd/system
-      cp scripts/lvm2_activation_generator_systemd_red_hat $out/lib/systemd/system-generators
+      ${lib.optionalString enable_systemd ''
+        # Systemd stuff
+        mkdir -p $out/etc/systemd/system $out/lib/systemd/system-generators
+        cp scripts/blk_availability_systemd_red_hat.service $out/etc/systemd/system
+        cp scripts/lvm2_activation_generator_systemd_red_hat $out/lib/systemd/system-generators
+       ''}
     '';
 
   meta = with stdenv.lib; {
