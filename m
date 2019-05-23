From: "Travis Athougies" <iammisc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/80] More runit changes
Date: Thu, 23 May 2019 20:54:29 +0000
Message-ID: <61972.patch.191ff39cacb8@nixpkgs.nixlore.dev>
In-Reply-To: <61972@nixpkgs.nixlore.dev>
References: <61972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61972/commits/191ff39cacb8f9735651bdde0ce58c18355af48c
X-GitHub-Login: tathougies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/system-path.nix          |   6 +-
 nixos/modules/services/hardware/udev.nix      |  13 ++
 .../modules/services/networking/ssh/sshd.nix  |  46 +++--
 nixos/modules/services/networking/unbound.nix |  35 +++-
 nixos/modules/services/ttys/agetty.nix        |  37 ++++
 .../system/activation/activation-script.nix   |   4 +-
 nixos/modules/system/boot/runit-lib.nix       | 173 ++++++++++++++++++
 nixos/modules/system/boot/runit.nix           |  71 ++++++-
 nixos/modules/system/boot/stage-2-init.sh     |   2 +-
 nixos/modules/system/boot/timesyncd.nix       |   2 +-
 .../libraries/freetype/default.nix            |   4 -
 pkgs/os-specific/bsd/netbsd/default.nix       |   3 +-
 pkgs/tools/system/runit/default.nix           |  24 ++-
 13 files changed, 378 insertions(+), 42 deletions(-)
 create mode 100644 nixos/modules/system/boot/runit-lib.nix

diff --git a/nixos/modules/config/system-path.nix b/nixos/modules/config/system-path.nix
index 196820ff6d19..3d9a3b0f2ec7 100644
--- a/nixos/modules/config/system-path.nix
+++ b/nixos/modules/config/system-path.nix
@@ -19,9 +19,9 @@ let
       pkgs.diffutils
       pkgs.findutils
       pkgs.gawk
-      (if pkgs.stdenv.hostPlatform.isMusl
-       then pkgs.musl-utils
-       else pkgs.glibc) # for ldd, getent
+      pkgs.getent
+      pkgs.getconf
+      pkgs.stdenv.cc.libc # For ld
       pkgs.gnugrep
       pkgs.gnupatch
       pkgs.gnused
diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
index 8d26a109a45a..49fc81f92188 100644
--- a/nixos/modules/services/hardware/udev.nix
+++ b/nixos/modules/services/hardware/udev.nix
@@ -307,6 +307,19 @@ in
 
   config = mkIf (config.services.udev.enable && !config.boot.isContainer) {
 
+    runit.services.udev = {
+      name = "udev";
+      logging = {
+        enable = true;
+      };
+      script = ''
+        ${config.services.udev.package}/bin/udevd
+      '';
+      check = ''
+        exec ${config.services.udev.package}/bin/udevadm settle
+      '';
+    };
+
     services.udev.package = mkIf config.systemd.enable config.systemd.package;
 
     services.udev.extraRules = nixosRules;
diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
index c16fbe8a52fa..3caa0ce32e56 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -54,6 +54,22 @@ let
     ));
   in listToAttrs (map mkAuthKeyFile usersWithKeys);
 
+  prepareKeysScript = ''
+    mkdir -m 0755 -p /etc/ssh
+
+    ${flip concatMapStrings cfg.hostKeys (k: ''
+      if ! [ -f "${k.path}" ]; then
+          ssh-keygen \
+            -t "${k.type}" \
+            ${if k ? bits then "-b ${toString k.bits}" else ""} \
+            ${if k ? rounds then "-a ${toString k.rounds}" else ""} \
+            ${if k ? comment then "-C '${k.comment}'" else ""} \
+            ${if k ? openSSHFormat && k.openSSHFormat then "-o" else ""} \
+            -f "${k.path}" \
+            -N ""
+      fi
+    '')}
+  '';
 in
 
 {
@@ -342,6 +358,21 @@ in
         "ssh/sshd_config".text = cfg.extraConfig;
       };
 
+    runit.services.sshd = {
+      environment.LD_LIBRARY_PATH = nssModulesPath;
+
+      logging = {
+        enable = true;
+        redirectStderr = true;
+      };
+
+      script = ''
+        ${prepareKeysScript}
+
+        exec ${cfgc.package}/bin/sshd -f /etc/ssh/sshd_config
+      '';
+    };
+
     systemd =
       let
         service =
@@ -358,20 +389,7 @@ in
                 # socket activation, it goes to the remote side (#19589).
                 exec >&2
 
-                mkdir -m 0755 -p /etc/ssh
-
-                ${flip concatMapStrings cfg.hostKeys (k: ''
-                  if ! [ -f "${k.path}" ]; then
-                      ssh-keygen \
-                        -t "${k.type}" \
-                        ${if k ? bits then "-b ${toString k.bits}" else ""} \
-                        ${if k ? rounds then "-a ${toString k.rounds}" else ""} \
-                        ${if k ? comment then "-C '${k.comment}'" else ""} \
-                        ${if k ? openSSHFormat && k.openSSHFormat then "-o" else ""} \
-                        -f "${k.path}" \
-                        -N ""
-                  fi
-                '')}
+                ${prepareKeysScript}
               '';
 
             serviceConfig =
diff --git a/nixos/modules/services/networking/unbound.nix b/nixos/modules/services/networking/unbound.nix
index 1a35979ad44c..6c675e7770f0 100644
--- a/nixos/modules/services/networking/unbound.nix
+++ b/nixos/modules/services/networking/unbound.nix
@@ -42,6 +42,17 @@ let
     ${forward}
   '';
 
+  preStartScript =  ''
+    mkdir -m 0755 -p ${stateDir}/dev/
+    cp ${confFile} ${stateDir}/unbound.conf
+    ${optionalString cfg.enableRootTrustAnchor ''
+      ${pkgs.unbound}/bin/unbound-anchor -a ${rootTrustAnchorFile} || echo "Root anchor updated!"
+      chown unbound ${stateDir} ${rootTrustAnchorFile}
+    ''}
+    touch ${stateDir}/dev/random
+    ${pkgs.utillinux}/bin/mount --bind -n /dev/urandom ${stateDir}/dev/random
+  '';
+
 in
 
 {
@@ -108,16 +119,7 @@ in
       wants = [ "nss-lookup.target" ];
       wantedBy = [ "multi-user.target" ];
 
-      preStart = ''
-        mkdir -m 0755 -p ${stateDir}/dev/
-        cp ${confFile} ${stateDir}/unbound.conf
-        ${optionalString cfg.enableRootTrustAnchor ''
-          ${pkgs.unbound}/bin/unbound-anchor -a ${rootTrustAnchorFile} || echo "Root anchor updated!"
-          chown unbound ${stateDir} ${rootTrustAnchorFile}
-        ''}
-        touch ${stateDir}/dev/random
-        ${pkgs.utillinux}/bin/mount --bind -n /dev/urandom ${stateDir}/dev/random
-      '';
+      preStart = preStartScript;
 
       serviceConfig = {
         ExecStart = "${pkgs.unbound}/bin/unbound -d -c ${stateDir}/unbound.conf";
@@ -131,6 +133,19 @@ in
       };
     };
 
+    runit.services.unbound = {
+      logging.enable = true;
+      script = ''
+        ${preStartScript}
+
+        exec ${pkgs.unbound}/bin/unbound -d -c ${stateDir}/unbound.conf
+      '';
+
+      stop = ''
+        ${pkgs.utillinux}/bin/umount ${stateDir}/dev/random
+      '';
+    };
+
     # If networkmanager is enabled, ask it to interface with unbound.
     networking.networkmanager.dns = "unbound";
 
diff --git a/nixos/modules/services/ttys/agetty.nix b/nixos/modules/services/ttys/agetty.nix
index b50de496e975..7b1ddde3a751 100644
--- a/nixos/modules/services/ttys/agetty.nix
+++ b/nixos/modules/services/ttys/agetty.nix
@@ -7,6 +7,18 @@ let
   autologinArg = optionalString (config.services.mingetty.autologinUser != null) "--autologin ${config.services.mingetty.autologinUser}";
   gettyCmd = extraArgs: "@${pkgs.utillinux}/sbin/agetty agetty --login-program ${pkgs.shadow}/bin/login ${autologinArg} ${extraArgs}";
 
+  runitGettyCmd = extraArgs: "${pkgs.utillinux}/sbin/agetty --login-program ${pkgs.shadow}/bin/login ${autologinArg} ${extraArgs}";
+
+  terminalConfig = {
+    options = {
+      type = mkOption {
+        type = types.string;
+        description = "terminfo terminal type";
+        default = "linux";
+      };
+    };
+  };
+
 in
 
 {
@@ -55,6 +67,14 @@ in
         '';
       };
 
+      manualConsole = mkOption {
+        type = types.attrsOf (types.submodule terminalConfig);
+        default = { };
+        description = ''
+          Consoles to configure manually. Needed by some inits, like runit
+        '';
+      };
+
     };
 
   };
@@ -67,6 +87,23 @@ in
     # nixos.label would not rebuild manual pages
     services.mingetty.greetingLine = mkDefault ''<<< Welcome to NixOS ${config.system.nixos.label} (\m) - \l >>>'';
 
+    runit.services =
+      listToAttrs (mapAttrsToList
+        (name: term:
+           { name = "getty-${name}";
+             value =
+              let speeds = concatStringsSep "," (map toString config.services.mingetty.serialSpeed);
+              in {
+                 logging.enable = false;
+                 script = ''
+                   echo "Run getty ${name}"
+                   ls -l /dev/${name}
+                   ${(runitGettyCmd " ${name} ${speeds} ${term.type}")}
+                 '';
+#                 requires = [ "udev" ];
+              };
+           }) config.services.mingetty.manualConsole);
+
     systemd.services."getty@" =
       { serviceConfig.ExecStart = [
           "" # override upstream default with an empty ExecStart
diff --git a/nixos/modules/system/activation/activation-script.nix b/nixos/modules/system/activation/activation-script.nix
index 9eaa70ff9fc2..0ed7c0f53eb9 100644
--- a/nixos/modules/system/activation/activation-script.nix
+++ b/nixos/modules/system/activation/activation-script.nix
@@ -21,9 +21,7 @@ let
     [ coreutils
       gnugrep
       findutils
-      (if pkgs.stdenv.hostPlatform.isMusl
-       then pkgs.musl-utils
-       else glibc) # needed for getent
+      getent
       shadow
       nettools # needed for hostname
       utillinux # needed for mount and mountpoint
diff --git a/nixos/modules/system/boot/runit-lib.nix b/nixos/modules/system/boot/runit-lib.nix
new file mode 100644
index 000000000000..bd8eff971797
--- /dev/null
+++ b/nixos/modules/system/boot/runit-lib.nix
@@ -0,0 +1,173 @@
+{ pkgs, lib, runit }:
+
+with lib;
+let bin = lib.getBin runit;
+
+    waitForDependencies = timeout: deps: ''
+       ${optionalString (builtins.length deps > 0)
+          "${bin}/bin/sv start -w ${builtins.toString timeout} ${concatStringsSep " " (map (dep: "/etc/sv/${dep}") deps)}"}
+     '';
+
+    makeServiceDir = name: config:
+      pkgs.runCommand name
+        { inherit (config) runScript finishScript;
+
+          checkScript =
+            if builtins.isNull config.check then null
+            else ''
+              #!${pkgs.runtimeShell} -e
+              ${config.check}
+            '';
+
+          passAsFile = [ "runScript" "checkScript" "finishScript" ];
+          preferLocalBuild = true;
+          allowSubstitutes = false;
+        }
+        ''
+          mkdir -p "$out"
+          mv "$runScriptPath" "$out/run"
+          chmod +x "$out/run"
+
+          if [ -n "$checkScriptPath" ]; then
+            mv "$checkScriptPath" "$out/check"
+            chmod +x "$out/check"
+          fi
+
+          if [ -n "$finishScriptPath" ]; then
+            mv "$finishScriptPath" "$out/check"
+            chmod +x "$out/check"
+          fi
+
+          ln -s /var/run/runit/sv.${name} $out/supervise
+        '';
+in {
+
+  checkService = services: name: { requires, ... }:
+    concatMap (reqName: [
+      { assertion = builtins.hasAttr reqName services;
+        message = "The runit service ${name} depends on an unknown service: ${reqName}"; }
+
+      { assertion = !(builtins.hasAttr reqName services) || services."${reqName}".enable;
+        message = "The runit service ${name} depends on ${reqName}, but it is marked as disabled"; }
+    ]) requires;
+
+  makeService = name: config:
+    { name = "sv/${name}";
+      value = { source = makeServiceDir name config; }; };
+
+  serviceConfig = {name, config, ...}: {
+    options = {
+      name = mkOption {
+        type = types.string;
+        description = "Service name";
+        internal = true;
+      };
+
+      enable = mkOption {
+        type = types.bool;
+        default = true;
+        description = "Whether to enable this service";
+      };
+
+      requires = mkOption {
+        default = [];
+        type = types.listOf types.str;
+        description = ''
+          Units that we require to be up before we start
+        '';
+      };
+
+      waitTime = mkOption {
+        default = 1;
+        type = types.int;
+        description = ''
+          How long to wait for the required units to be up before starting
+        '';
+      };
+
+      script = mkOption {
+        type = types.str;
+        default = "";
+        description = "Shell commands executed as the service's main process";
+      };
+
+      stop = mkOption {
+        type = types.nullOr types.str;
+        default = null;
+        description = "Shell commands to run when the service process exits";
+      };
+
+      oneshot = mkOption {
+        type = types.bool;
+        default = false;
+        description = "If true, bring the service down if it completes successfully";
+      };
+
+      check = mkOption {
+        type = types.nullOr types.str;
+        default = null;
+        description = "Runit check command";
+      };
+
+      logging = mkOption {
+        type = types.bool;
+        default = true;
+        description = "Whether to enable logging for this service";
+      };
+
+      environment = mkOption {
+        type = with types; attrsOf (nullOr (either str (either path package)));
+        default = { };
+        description = ''
+          Environment variables for this runit service
+        '';
+      };
+
+      runScript = mkOption {
+        type = types.string;
+        description = ''
+          The contents of runit /etc/sv/<unit-name>/run script
+        '';
+      };
+
+      finishScript = mkOption {
+        type = types.nullOr types.string;
+        default = null;
+        description = ''
+          The contents of runit /etc/sv/<unit-name>/finish script, or null if not needed
+        '';
+      };
+    };
+
+    config = {
+      name = mkDefault name;
+      runScript = mkDefault ''
+        #!${pkgs.runtimeShell} -e
+        ${waitForDependencies config.waitTime config.requires}
+        echo "[ init ] starting ${config.name}"
+        ${pkgs.coreutils}/bin/env -c "/etc/sv/${config.name}" \
+           ${lib.concatStringsSep "\n"
+              (lib.mapAttrsToList (name: val: "${name}=\"${val}\"") config.environment)}
+           ${pkgs.writeScript "runit-service" config.script}
+      '';
+
+      finishScript = mkIf (config.stop != null || config.oneshot) ''
+        #!${pkgs.runtimeShell} -e
+
+        ${lib.optionalString (config.stop != null) "${pkgs.writeScript "runit-stop" config.stop} $1 $2"}
+
+        ${lib.optionalString config.oneshot ''
+             if [ $1 -eq 0 ]; then
+               sv exit ${name}
+               ${pkgs.coreutils}/bin/sleep 30
+               echo "${name} still running..."
+             else
+               echo "${name} failed. Waiting 3 seconds to restart"
+               ${pkgs.coreutils}/bin/sleep 3
+               exit 0
+             fi
+          ''}
+      '';
+    };
+  };
+}
diff --git a/nixos/modules/system/boot/runit.nix b/nixos/modules/system/boot/runit.nix
index dd4f910885d0..afcb696880ab 100644
--- a/nixos/modules/system/boot/runit.nix
+++ b/nixos/modules/system/boot/runit.nix
@@ -1,8 +1,15 @@
 { config, pkgs, stdenv, lib, ... }:
 
 with lib;
+with import ./runit-lib.nix { inherit pkgs lib; runit = config.runit.package; };
+
 {
 
+  # TODO
+  #   - Logging
+  #   - Networknig
+  #   - SSH
+
   options = {
     runit.enable = mkOption {
       type = types.bool;
@@ -15,6 +22,12 @@ with lib;
       default = pkgs.runit;
       description = "Runit package.";
     };
+
+    runit.services = mkOption {
+      default = {};
+      type = types.attrsOf ( types.submodule serviceConfig );
+      description = "Definition of runit services";
+    };
   };
 
   config =
@@ -22,7 +35,48 @@ with lib;
         poweroff = pkgs.writeScript "runit-poweroff" ''
           ${lib.getBin runit}/bin/runit-init 0
         '';
+
+        runit1 = pkgs.writeScript "runit1" ''
+          #!${pkgs.runtimeShell} -e
+          echo "Runit1"
+        '';
+
+        runit2 = pkgs.writeScript "runit2" ''
+          #!${pkgs.runtimeShell} -e
+          echo "Running runsvdir"
+          ${pkgs.coreutils}/bin/ls -l /etc/sv
+          exec runsvdir -P /etc/sv/
+        '';
+
+        runit3 = pkgs.writeScript "runit3" ''
+          #!${pkgs.runtimeShell} -e
+          echo 'Shutting down'
+
+          sv force-stop /etc/sv/*
+          sv exit /etc/sv/*
+
+          echo 'Sending SIGTERM to all processes...'
+          ${pkgs.procps}/bin/pkill --inverse -s0,1 -TERM
+          sleep 1 # TODO allow configure
+          echo 'Sending SIGKILL to all processes...'
+          ${pkgs.procps}/bin/pkill --inverse -s0,1 -KILL
+
+          ${pkgs.utillinux}/bin/swapoff -a
+          ${pkgs.utillinux}/bin/umount -r -a -t nosysfs,noproc,nodevtmpfs,notmpfs
+
+          echo 'Remount root read only...'
+          ${pkgs.utillinux}/bin/mount -o remount,ro /
+
+          echo 'Syncing file systems'
+          sync
+        '';
     in mkIf config.runit.enable {
+      assertions = concatLists (mapAttrsToList (checkService config.runit.services) config.runit.services);
+
+      warnings =
+        lib.optional config.networking.useDHCP
+          "runit does not support automatic network interface detection. Please list your network interfaces manually";
+
       environment.systemPackages = [ config.runit.package ];
 
       boot.kernel.sysctl."kernel.poweroff_cmd" = "${poweroff}";
@@ -54,12 +108,25 @@ with lib;
          })
       ];
 
-      system.init.extraSystemBuilderCmds = "";
+      system.init.extraSystemBuilderCmds = ''
+         mkdir -p $out/var/run/runit
+      '';
 
       boot.startInitCommands = ''
         echo "starting runit..."
-        PATH="$PATH:/run/current-system/sw/bin/" runit-init
+        ${pkgs.coreutils}/bin/mkdir -p $out/var/run/runit
+        ${pkgs.utillinux}/bin/mount -t tmpfs -o size=16m tmpfs /var/run/runit
+
+        PATH="$PATH:/run/current-system/sw/bin/" exec runit-init
       '';
+
+      environment.etc =
+        listToAttrs (mapAttrsToList makeService config.runit.services) //
+        { "runit/.keep" = { text = ""; };
+          "runit/1" = { source = runit1; };
+          "runit/2" = { source = runit2; };
+          "runit/3" = { source = runit3; };
+        };
     };
 
 }
diff --git a/nixos/modules/system/boot/stage-2-init.sh b/nixos/modules/system/boot/stage-2-init.sh
index f61630d1d66c..bd3dd8c54e41 100644
--- a/nixos/modules/system/boot/stage-2-init.sh
+++ b/nixos/modules/system/boot/stage-2-init.sh
@@ -164,4 +164,4 @@ ln -sfn /run/booted-system /nix/var/nix/gcroots/booted-system
 exec 1>&$logOutFd 2>&$logErrFd
 exec {logOutFd}>&- {logErrFd}>&-
 
-PATH=@fsPackagesPath@ @shell@ @startInitCommands@
+PATH=@fsPackagesPath@ exec @shell@ @startInitCommands@
diff --git a/nixos/modules/system/boot/timesyncd.nix b/nixos/modules/system/boot/timesyncd.nix
index 8d8bfe5900a9..f332c6d8fd12 100644
--- a/nixos/modules/system/boot/timesyncd.nix
+++ b/nixos/modules/system/boot/timesyncd.nix
@@ -8,7 +8,7 @@ with lib;
 
     services.timesyncd = {
       enable = mkOption {
-        default = !config.boot.isContainer;
+        default = !config.boot.isContainer && config.systemd.enable;
         type = types.bool;
         description = ''
           Enables the systemd NTP client daemon.
diff --git a/pkgs/development/libraries/freetype/default.nix b/pkgs/development/libraries/freetype/default.nix
index c0ad0ac0a236..b84beaecfcbe 100644
--- a/pkgs/development/libraries/freetype/default.nix
+++ b/pkgs/development/libraries/freetype/default.nix
@@ -2,7 +2,6 @@
 , buildPackages
 , pkgconfig, which, makeWrapper
 , zlib, bzip2, libpng, gnumake, glib
-, buildPackages
 
 , # FreeType supports LCD filtering (colloquially referred to as sub-pixel rendering).
   # LCD filtering is also known as ClearType and covered by several Microsoft patents.
@@ -53,9 +52,6 @@ in stdenv.mkDerivation rec {
 
   configureFlags = [ "--disable-static" "--bindir=$(dev)/bin" ];
 
-  # native compiler to generate building tool
-  CC_BUILD = "${buildPackages.stdenv.cc}/bin/cc";
-
   # The asm for armel is written with the 'asm' keyword.
   CFLAGS = optionalString stdenv.isAarch32 "-std=gnu99";
   CC_BUILD = "${buildPackages.stdenv.cc}/bin/cc";
diff --git a/pkgs/os-specific/bsd/netbsd/default.nix b/pkgs/os-specific/bsd/netbsd/default.nix
index c53b7e50b9f3..ab7b51d28544 100644
--- a/pkgs/os-specific/bsd/netbsd/default.nix
+++ b/pkgs/os-specific/bsd/netbsd/default.nix
@@ -309,12 +309,13 @@ let
     ];
 
     # override defaults to prevent infinite recursion
-    nativeBuildInputs = [ nbBuildPackages.makeMinimal ];
+    nativeBuildInputs = [ nbBuildPackages.makeMinimal zlib ];
     buildInputs = [ zlib ];
 
     # temporarily use gnuinstall for bootstrapping
     # bsdinstall will be built later
     makeFlags = [ "INSTALL=${buildPackages.coreutils}/bin/install" ];
+    configureFlags = [ "--cache-file=config.cache" ];
     installFlags = [];
     RENAME = "-D";
 
diff --git a/pkgs/tools/system/runit/default.nix b/pkgs/tools/system/runit/default.nix
index 4d5de56fbf0d..1f4d34858cc0 100644
--- a/pkgs/tools/system/runit/default.nix
+++ b/pkgs/tools/system/runit/default.nix
@@ -1,10 +1,26 @@
-{ stdenv, fetchurl
+{ stdenv, fetchurl, lib
 
 # Build runit-init as a static binary
 , static ? false
 }:
 
-stdenv.mkDerivation rec {
+let commands = [
+      "chpst"
+      "runit"
+      "runit-init"
+      "runsv"
+      "runsvstat"
+      "runsvctrl"
+      "runsvchdir"
+      "runsvdir"
+      "sv"
+      "svlogd"
+      "utmpset"
+
+      "svwaitup"
+      "svwaitdown"
+    ];
+in stdenv.mkDerivation rec {
   name = "runit-${version}";
   version = "2.1.2";
 
@@ -40,11 +56,13 @@ stdenv.mkDerivation rec {
     # Both of these are originally hard-coded to gcc
     echo ${stdenv.cc.targetPrefix}cc > conf-cc
     echo ${stdenv.cc.targetPrefix}cc > conf-ld
+
+    makeFlagsArray+=("IT=${lib.concatStringsSep " " commands}")
   '';
 
   installPhase = ''
     mkdir -p $out/bin
-    cp -t $out/bin $(< ../package/commands)
+    cp -t $out/bin ${lib.concatStringsSep " " commands}
 
     mkdir -p $man/share/man
     cp -r ../man $man/share/man/man8
