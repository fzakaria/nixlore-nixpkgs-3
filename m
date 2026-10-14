From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/dbus: read dbus files only from the system profile
Date: Wed, 14 Oct 2026 08:51:40 +0000
Message-ID: <573943.patch.4775a5fc6cd8@nixpkgs.nixlore.dev>
In-Reply-To: <573943@nixpkgs.nixlore.dev>
References: <573943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573943/commits/4775a5fc6cd886882a67353be3b04c74f947362e
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dbus currently reads the same files through several paths, the system
profile, every registered package and XDG_DATA_DIRS, causing
annoying "ignoring duplicate name" log spam when using dbus-broker.

To fix this we link the dbus files of registered packages into the system
profile, without their binaries, and only read that. The session bus
finds services through XDG_DATA_DIRS only, which also covers user
profiles.

Co-authored-by: kai <1556588440@qq.com>
---
 .../manual/release-notes/rl-2705.section.md   |   2 +
 nixos/modules/services/system/dbus.nix        |  66 ++++++-----
 nixos/tests/all-tests.nix                     |   2 +
 nixos/tests/dbus-activation.nix               | 111 ++++++++++++++++++
 nixos/tests/dbus-config.nix                   | 107 +++++++++++++++++
 pkgs/by-name/db/dbus-broker/package.nix       |   5 +
 pkgs/by-name/db/dbus/package.nix              |   5 +
 .../ma/makeDBusConf/make-session-conf.xsl     |   5 +-
 8 files changed, 269 insertions(+), 34 deletions(-)
 create mode 100644 nixos/tests/dbus-activation.nix
 create mode 100644 nixos/tests/dbus-config.nix

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 29e99afae922..f04c171edf83 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -137,3 +137,5 @@
 - GARM can be configured declaratively with [services.garm.provision](#opt-services.garm.provision.enable), which applies its admin user, credentials, repositories, pools and scale sets with [garm-reconcile](https://github.com/katexochen/garm-reconcile).
 
 - The new option {option}`boot.loader.limine.installDeviceTree` passes the devicetree blob set by {option}`hardware.deviceTree.name` to Linux, like {option}`boot.loader.systemd-boot.installDeviceTree`.
+
+- The D-Bus message buses no longer log "Ignoring duplicate name" warnings for most services. The buses now only read the system profile, and the packages in {option}`services.dbus.packages` are linked into it without their binaries. The session bus finds session services only through `XDG_DATA_DIRS`. Packages in {option}`environment.systemPackages` work as before. A session service is still found twice when the same package is installed in more than one profile, for example in {option}`environment.systemPackages` and a Home Manager profile.
diff --git a/nixos/modules/services/system/dbus.nix b/nixos/modules/services/system/dbus.nix
index d46f08a2f94f..42b6a0be6bdc 100644
--- a/nixos/modules/services/system/dbus.nix
+++ b/nixos/modules/services/system/dbus.nix
@@ -11,11 +11,26 @@ let
 
   cfg = config.services.dbus;
 
+  dbusPathsToLink = [
+    "/etc/dbus-1/system.d"
+    "/share/dbus-1"
+  ];
+
+  # The D-Bus files of all registered packages, without their binaries.
+  # This gets installed into system.path, which the buses read.
+  registeredPackages = pkgs.buildEnv {
+    name = "dbus-registered-packages";
+    paths = cfg.packages;
+    pathsToLink = dbusPathsToLink;
+  };
+
+  # Only read system.path, so that files from packages that are both
+  # installed and registered are read once.
   configDir = pkgs.makeDBusConf.override {
     inherit (cfg) apparmor;
     dbus = cfg.dbusPackage;
     suidHelper = "${config.security.wrapperDir}/dbus-daemon-launch-helper";
-    serviceDirectories = cfg.packages;
+    serviceDirectories = [ config.system.path ];
   };
 
   inherit (lib)
@@ -85,16 +100,20 @@ in
         type = types.listOf types.path;
         default = [ ];
         description = ''
-          Packages whose D-Bus configuration files should be included in
-          the configuration of the D-Bus system-wide or session-wide
-          message bus.  Specifically, files in the following directories
-          will be included into their respective DBus configuration paths:
-          {file}`«pkg»/etc/dbus-1/system.d`
+          Packages whose D-Bus configuration files should be made available
+          to the D-Bus system-wide and session-wide message bus, without
+          installing their binaries. The files in the following directories
+          of these packages are linked into the system profile:
           {file}`«pkg»/share/dbus-1/system.d`
+          {file}`«pkg»/etc/dbus-1/system.d` (legacy location)
           {file}`«pkg»/share/dbus-1/system-services`
-          {file}`«pkg»/etc/dbus-1/session.d`
           {file}`«pkg»/share/dbus-1/session.d`
           {file}`«pkg»/share/dbus-1/services`
+
+          The buses read these files from the system profile, so packages in
+          {option}`environment.systemPackages` don't need to be listed here.
+          The session bus finds session services through
+          {env}`XDG_DATA_DIRS`, which also covers user profiles.
         '';
       };
 
@@ -124,10 +143,7 @@ in
 
       environment.etc."dbus-1".source = configDir;
 
-      environment.pathsToLink = [
-        "/etc/dbus-1"
-        "/share/dbus-1"
-      ];
+      environment.pathsToLink = dbusPathsToLink;
 
       users.users.messagebus = {
         uid = config.ids.uids.messagebus;
@@ -139,9 +155,11 @@ in
 
       users.groups.messagebus.gid = config.ids.gids.messagebus;
 
-      # Install dbus for dbus tools even when using dbus-broker
       environment.systemPackages = [
+        # Install dbus for dbus tools even when using dbus-broker
         cfg.dbusPackage
+        # Expose the D-Bus files of registered packages
+        registeredPackages
       ];
 
       # You still need the dbus reference implementation installed to use dbus-broker
@@ -149,11 +167,6 @@ in
         cfg.dbusPackage
       ];
 
-      services.dbus.packages = [
-        cfg.dbusPackage
-        config.system.path
-      ];
-
       systemd.user.sockets.dbus.wantedBy = [
         "sockets.target"
       ];
@@ -162,8 +175,8 @@ in
       system.checks = lib.mkIf cfg.enableConfigCheck [
         (pkgs.runCommand "check-dbus-config"
           {
-            inherit (cfg) packages;
             inherit configDir;
+            systemPath = config.system.path;
             nativeBuildInputs = [ pkgs.libxml2 ];
           }
           ''
@@ -171,23 +184,14 @@ in
 
             check_path () {
               for path in "$1"/*.conf; do
-                xmllint --noout "$path" \
+                xmllint --noout "$(realpath "$path")" \
                   || (echo "d-bus check failed due to invalid XML" && exit 1)
               done
             }
 
-            check_pkg () {
-              local pkg="$1"
-              check_path "$pkg/etc/dbus-1/system.d"
-              check_path "$pkg/share/dbus-1/system.d"
-              check_path "$pkg/etc/dbus-1/session.d"
-              check_path "$pkg/share/dbus-1/session.d"
-            }
-
-            for pkg in $packages; do
-              check_pkg "$pkg"
-            done
-
+            check_path "$systemPath/etc/dbus-1/system.d"
+            check_path "$systemPath/share/dbus-1/system.d"
+            check_path "$systemPath/share/dbus-1/session.d"
             check_path "$configDir"
 
             touch "$out"
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 7b9f02e3bd4d..163bd2d52170 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -547,6 +547,8 @@ in
   dashy = runTest ./web-apps/dashy.nix;
   davis = runTest ./davis.nix;
   dawarich = runTest ./web-apps/dawarich.nix;
+  dbus-activation = runTest ./dbus-activation.nix;
+  dbus-config = pkgsLinux.callPackage ./dbus-config.nix { inherit evalSystem; };
   dconf = runTest ./dconf.nix;
   ddns-updater = runTest ./ddns-updater.nix;
   deconz = runTest ./deconz.nix;
diff --git a/nixos/tests/dbus-activation.nix b/nixos/tests/dbus-activation.nix
new file mode 100644
index 000000000000..4db6f842f629
--- /dev/null
+++ b/nixos/tests/dbus-activation.nix
@@ -0,0 +1,111 @@
+# D-Bus services added or removed by a switch must take effect without a manual reload.
+{ lib, pkgs, ... }:
+let
+  mkServices =
+    name:
+    let
+      busName = "org.nixos.Test${name}";
+      exec = bus: "${pkgs.dbus.out}/bin/dbus-test-tool echo --${bus} --name=${busName}";
+    in
+    pkgs.runCommand "dbus-activation-test-${name}" { } ''
+      mkdir -p $out/share/dbus-1/services $out/share/dbus-1/system-services $out/etc/dbus-1/system.d
+
+      cat > $out/share/dbus-1/services/${busName}.service <<EOF
+      [D-BUS Service]
+      Name=${busName}
+      Exec=${exec "session"}
+      EOF
+
+      cat > $out/share/dbus-1/system-services/${busName}.service <<EOF
+      [D-BUS Service]
+      Name=${busName}
+      Exec=${exec "system"}
+      User=root
+      EOF
+
+      cat > $out/etc/dbus-1/system.d/${busName}.conf <<EOF
+      <!DOCTYPE busconfig PUBLIC "-//freedesktop//DTD D-BUS Bus Configuration 1.0//EN"
+       "http://www.freedesktop.org/standards/dbus/1.0/busconfig.dtd">
+      <busconfig>
+        <policy user="root">
+          <allow own="${busName}"/>
+        </policy>
+        <policy context="default">
+          <allow send_destination="${busName}"/>
+        </policy>
+      </busconfig>
+      EOF
+    '';
+
+  mkNode = implementation: {
+    services.dbus.implementation = implementation;
+
+    users.users.alice = {
+      isNormalUser = true;
+      linger = true;
+    };
+
+    specialisation.installed.configuration = {
+      environment.systemPackages = [ (mkServices "Installed") ];
+    };
+    specialisation.registered.configuration = {
+      services.dbus.packages = [ (mkServices "Registered") ];
+    };
+  };
+in
+{
+  name = "dbus-activation";
+
+  meta.maintainers = with lib.maintainers; [ rvdp ];
+
+  nodes = {
+    dbus = mkNode "dbus";
+    broker = mkNode "broker";
+  };
+
+  testScript = ''
+    def send(machine, bus, args):
+        cmd = f"timeout 15 dbus-send --{bus} --print-reply {args}"
+        if bus == "session":
+            cmd = (
+                "runuser -u alice -- env XDG_RUNTIME_DIR=/run/user/1000 "
+                "DBUS_SESSION_BUS_ADDRESS=unix:path=/run/user/1000/bus " + cmd
+            )
+        return machine.succeed(cmd)
+
+    def ping(machine, bus, name):
+        send(machine, bus, f"--dest=org.nixos.Test{name} / org.freedesktop.DBus.Peer.Ping")
+
+    # A ping still succeeds after removal, since the activated service keeps running.
+    def activatable(machine, bus, name):
+        names = send(
+            machine,
+            bus,
+            "--dest=org.freedesktop.DBus /org/freedesktop/DBus "
+            "org.freedesktop.DBus.ListActivatableNames",
+        )
+        return f'"org.nixos.Test{name}"' in names
+
+    def check(machine, spec, name):
+        with subtest(f"{machine.name}: services of the {spec} package"):
+            machine.succeed(
+                f"/run/booted-system/specialisation/{spec}/bin/switch-to-configuration test"
+            )
+            for bus in ["system", "session"]:
+                assert activatable(machine, bus, name), f"{name} not activatable on {bus} bus"
+                ping(machine, bus, name)
+            machine.succeed("/run/booted-system/bin/switch-to-configuration test")
+            for bus in ["system", "session"]:
+                assert not activatable(machine, bus, name), (
+                    f"{name} still activatable on {bus} bus after removal"
+                )
+
+    start_all()
+    for machine in [dbus, broker]:
+        machine.wait_for_unit("user@1000.service")
+        # Otherwise the switch starts it with the new config.
+        machine.succeed("systemctl --user -M alice@ start dbus.socket dbus.service")
+        check(machine, "installed", "Installed")
+        check(machine, "registered", "Registered")
+  '';
+}
diff --git a/nixos/tests/dbus-config.nix b/nixos/tests/dbus-config.nix
new file mode 100644
index 000000000000..12f8ce045a90
--- /dev/null
+++ b/nixos/tests/dbus-config.nix
@@ -0,0 +1,107 @@
+{
+  runCommand,
+  evalSystem,
+}:
+let
+  config =
+    (evalSystem (
+      { lib, pkgs, ... }:
+      let
+        mkServices =
+          name:
+          pkgs.runCommand "dbus-test-${name}" { } ''
+            for d in services system-services; do
+              mkdir -p $out/share/dbus-1/$d
+              touch $out/share/dbus-1/$d/org.nixos.test.${name}.service
+            done
+            # Legacy location of system policies.
+            mkdir -p $out/etc/dbus-1/system.d
+            touch $out/etc/dbus-1/system.d/org.nixos.test.${name}.conf
+            mkdir -p $out/bin
+            touch $out/bin/dbus-test-${name}
+          '';
+        registered = mkServices "Registered";
+      in
+      {
+        boot.loader.grub.enable = false;
+        fileSystems."/" = {
+          device = "nodev";
+          fsType = "tmpfs";
+        };
+        system.stateVersion = lib.trivial.release;
+
+        environment.systemPackages = [ (mkServices "Installed") ];
+
+        users.users.alice = {
+          isNormalUser = true;
+          packages = [ (mkServices "User") ];
+        };
+
+        # As if registered by two modules.
+        services.dbus.packages = [
+          registered
+          registered
+        ];
+      }
+    )).config;
+in
+runCommand "dbus-config-test"
+  {
+    etc = config.environment.etc."dbus-1".source;
+    systemPath = config.system.path;
+    userProfile = config.environment.etc."profiles/per-user/alice".source;
+  }
+  ''
+    fail() {
+      echo "$1"
+      exit 1
+    }
+
+    # The system bus only reads the system profile.
+    dirs=$(grep --only-matching --perl-regexp '<servicedir>\K[^<]*' $etc/system.conf)
+    if [[ $dirs != "$systemPath/share/dbus-1/system-services" ]]; then
+      fail "expected only the system profile as servicedir in system.conf, got: $dirs"
+    fi
+    if ! grep --quiet "<includedir>$systemPath/etc/dbus-1/system.d</includedir>" $etc/system.conf; then
+      fail "system.conf does not include etc/dbus-1/system.d of the system profile"
+    fi
+    for name in Registered Installed; do
+      if [[ ! -e $dirs/org.nixos.test.$name.service ]]; then
+        fail "system service of $name missing in $dirs"
+      fi
+      if [[ ! -e $systemPath/etc/dbus-1/system.d/org.nixos.test.$name.conf ]]; then
+        fail "etc/dbus-1/system.d policy of $name missing from the system profile"
+      fi
+    done
+    if [[ -e $dirs/org.nixos.test.User.service ]]; then
+      fail "system service of a user package in $dirs"
+    fi
+
+    # Registered packages don't get their binaries installed.
+    if [[ -e $systemPath/bin/dbus-test-Registered ]]; then
+      fail "binary of the registered package in the system profile"
+    fi
+
+    # The session bus finds services through XDG_DATA_DIRS only.
+    if grep --quiet '<servicedir>' $etc/session.conf; then
+      fail "session.conf lists explicit servicedirs"
+    fi
+    if ! grep --quiet '<standard_session_servicedirs' $etc/session.conf; then
+      fail "session.conf lacks standard_session_servicedirs"
+    fi
+    includes=$(grep --only-matching --perl-regexp '<includedir>\K[^<]*' $etc/session.conf)
+    if [[ $includes != "$systemPath/share/dbus-1/session.d" ]]; then
+      fail "expected only the system profile as includedir in session.conf, got: $includes"
+    fi
+
+    for name in Registered Installed; do
+      if [[ ! -e $systemPath/share/dbus-1/services/org.nixos.test.$name.service ]]; then
+        fail "session service of $name missing from the system profile"
+      fi
+    done
+    if [[ ! -e $userProfile/share/dbus-1/services/org.nixos.test.User.service ]]; then
+      fail "session service missing from the per-user profile"
+    fi
+
+    touch $out
+  ''
diff --git a/pkgs/by-name/db/dbus-broker/package.nix b/pkgs/by-name/db/dbus-broker/package.nix
index 3cadc08f59fb..7ac552b37cc4 100644
--- a/pkgs/by-name/db/dbus-broker/package.nix
+++ b/pkgs/by-name/db/dbus-broker/package.nix
@@ -11,6 +11,7 @@
   linuxHeaders,
   systemdLibs,
   expat,
+  nixosTests,
 }:
 
 let
@@ -184,6 +185,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
+  passthru.tests = {
+    inherit (nixosTests) dbus-config dbus-activation;
+  };
+
   meta = meta // {
     description = "Linux D-Bus Message Broker";
     homepage = "https://github.com/bus1/dbus-broker/wiki";
diff --git a/pkgs/by-name/db/dbus/package.nix b/pkgs/by-name/db/dbus/package.nix
index 6298899d5288..23c834164f62 100644
--- a/pkgs/by-name/db/dbus/package.nix
+++ b/pkgs/by-name/db/dbus/package.nix
@@ -22,6 +22,7 @@
   libsm,
   libice,
   directoryListingUpdater,
+  nixosTests,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -181,6 +182,10 @@ stdenv.mkDerivation (finalAttrs: {
     updateScript = directoryListingUpdater {
       odd-unstable = true;
     };
+
+    tests = {
+      inherit (nixosTests) dbus-config dbus-activation;
+    };
   };
 
   __structuredAttrs = true;
diff --git a/pkgs/by-name/ma/makeDBusConf/make-session-conf.xsl b/pkgs/by-name/ma/makeDBusConf/make-session-conf.xsl
index a744905cdd39..05b7e2b656b0 100644
--- a/pkgs/by-name/ma/makeDBusConf/make-session-conf.xsl
+++ b/pkgs/by-name/ma/makeDBusConf/make-session-conf.xsl
@@ -19,15 +19,14 @@
 
   <xsl:template match="/busconfig">
     <busconfig>
-      <!-- We leave <standard_session_servicedirs/> because it includes XDG dirs and therefore user Nix profile. -->
+      <!-- Services are only found through <standard_session_servicedirs/>, which covers
+           XDG_DATA_DIRS and therefore the system and user Nix profiles. -->
       <xsl:copy-of select="child::node()[name() != 'include' and name() != 'servicedir' and name() != 'includedir']" />
 
       <!-- configure AppArmor -->
       <apparmor mode="{$apparmor}"/>
 
       <xsl:for-each select="str:tokenize($serviceDirectories)">
-        <servicedir><xsl:value-of select="." />/share/dbus-1/services</servicedir>
-        <includedir><xsl:value-of select="." />/etc/dbus-1/session.d</includedir>
         <includedir><xsl:value-of select="." />/share/dbus-1/session.d</includedir>
       </xsl:for-each>
     </busconfig>
