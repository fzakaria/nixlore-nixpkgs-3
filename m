From: "Travis Athougies" <travis@athougies.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/80] Runit support
Date: Thu, 23 May 2019 20:54:45 +0000
Message-ID: <61972.patch.cc66f322ccf8@nixpkgs.nixlore.dev>
In-Reply-To: <61972@nixpkgs.nixlore.dev>
References: <61972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61972/commits/cc66f322ccf856c52412f2597148d611597b2d69
X-GitHub-Login: tathougies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/networking.nix           |   4 +-
 nixos/modules/config/update-users-groups.pl   |   4 +-
 nixos/modules/misc/ids.nix                    |   2 +
 nixos/modules/services/misc/nix-daemon.nix    |  21 ++
 .../services/networking/avahi-daemon.nix      |  14 +
 nixos/modules/services/networking/dhcpcd.nix  |  19 +-
 .../modules/services/networking/openntpd.nix  |  13 +
 .../modules/services/networking/ssh/sshd.nix  |   6 +-
 nixos/modules/services/networking/unbound.nix |  68 ++++-
 nixos/modules/services/system/dbus.nix        |  13 +-
 nixos/modules/services/ttys/agetty.nix        |   1 -
 .../services/web-servers/lighttpd/default.nix |  24 +-
 .../switch-to-configuration-runit.pl          | 192 +++++++++++++
 nixos/modules/system/activation/top-level.nix |   7 +-
 nixos/modules/system/boot/kernel.nix          |   3 +-
 nixos/modules/system/boot/runit-lib.nix       | 262 ++++++++++++++++--
 nixos/modules/system/boot/runit.nix           |  87 ++++--
 nixos/modules/tasks/network-interfaces.nix    |  33 ++-
 18 files changed, 692 insertions(+), 81 deletions(-)
 create mode 100644 nixos/modules/system/activation/switch-to-configuration-runit.pl

diff --git a/nixos/modules/config/networking.nix b/nixos/modules/config/networking.nix
index c4dab8c34e3f..cd05caf59e17 100644
--- a/nixos/modules/config/networking.nix
+++ b/nixos/modules/config/networking.nix
@@ -15,7 +15,7 @@ let
 
   resolvconfOptions = cfg.resolvconfOptions
     ++ optional cfg.dnsSingleRequest "single-request"
-    ++ optional cfg.dnsExtensionMechanism "edns0";
+    ++ optional ((!pkgs.stdenv.targetPlatform.isMusl) && cfg.dnsExtensionMechanism) "edns0";
 in
 
 {
@@ -79,6 +79,8 @@ in
         that option set, <code>glibc</code> supports use of the extension mechanisms for
         DNS (EDNS) specified in RFC 2671. The most popular user of that feature is DNSSEC,
         which does not work without it.
+
+        Glibc only
       '';
     };
 
diff --git a/nixos/modules/config/update-users-groups.pl b/nixos/modules/config/update-users-groups.pl
index ef5e6346f02e..21d334524cb4 100644
--- a/nixos/modules/config/update-users-groups.pl
+++ b/nixos/modules/config/update-users-groups.pl
@@ -177,7 +177,7 @@ my @lines = map { join(":", $_->{name}, $_->{password}, $_->{gid}, $_->{members}
     (sort { $a->{gid} <=> $b->{gid} } values(%groupsOut));
 updateFile($gidMapFile, encode_json($gidMap));
 updateFile("/etc/group", \@lines);
-system("nscd --invalidate group");
+system("nscd --invalidate group || exit 0");
 
 # Generate a new /etc/passwd containing the declared users.
 my %usersOut;
@@ -253,7 +253,7 @@ foreach my $name (keys %usersCur) {
     (sort { $a->{uid} <=> $b->{uid} } (values %usersOut));
 updateFile($uidMapFile, encode_json($uidMap));
 updateFile("/etc/passwd", \@lines);
-system("nscd --invalidate passwd");
+system("nscd --invalidate passwd || exit 0");
 
 
 # Rewrite /etc/shadow to add new accounts or remove dead ones.
diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index 0b4ed6d3b628..4b015d4ca755 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -331,6 +331,7 @@
       zeronet = 304;
       lirc = 305;
       lidarr = 306;
+      kite = 307;
 
       # When adding a uid, make sure it doesn't match an existing gid. And don't use uids above 399!
 
@@ -622,6 +623,7 @@
       zeronet = 304;
       lirc = 305;
       lidarr = 306;
+      kite = 307;
 
       # When adding a gid, make sure it doesn't match an existing
       # uid. Users and groups with the same name should have equal
diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
index 5e171c08d893..137a82d9ff3b 100644
--- a/nixos/modules/services/misc/nix-daemon.nix
+++ b/nixos/modules/services/misc/nix-daemon.nix
@@ -396,6 +396,27 @@ in
 
     systemd.packages = [ nix ];
 
+    runit.services.nix-daemon = {
+      path = [ nix pkgs.utillinux config.programs.ssh.package ]
+        ++ optionals cfg.distributedBuilds [ pkgs.gzip ]
+        ++ optionals (!isNix20) [ pkgs.openssl.bin ];
+
+      environment = cfg.envVars
+        // { CURL_CA_BUNDLE = "/etc/ssl/certs/ca-certificates.crt"; }
+        // config.networking.proxy.envVars;
+
+      nice = cfg.daemonNiceLevel;
+      ioPriority = cfg.daemonIONiceLevel;
+      limits.nofiles = 4096;
+
+      script = ''
+        nix-daemon --daemon
+      '';
+
+      logging.enable = true;
+      logging.redirectStderr = true;
+    };
+
     systemd.sockets.nix-daemon.wantedBy = [ "sockets.target" ];
 
     systemd.services.nix-daemon =
diff --git a/nixos/modules/services/networking/avahi-daemon.nix b/nixos/modules/services/networking/avahi-daemon.nix
index 488d9877b5e0..9f38664bde9e 100644
--- a/nixos/modules/services/networking/avahi-daemon.nix
+++ b/nixos/modules/services/networking/avahi-daemon.nix
@@ -212,6 +212,20 @@ in
 
     environment.systemPackages = [ pkgs.avahi ];
 
+    runit.services.avahi-daemon = {
+      requires = [ "dbus" ]; #"network" "dbus" ];
+      logging.enable = true;
+      logging.redirectStderr = true;
+
+      environment.LD_LIBRARY_PATH=config.system.nssModules.path;
+
+      script = ''
+        mkdir -p /var/run/avahi-daemon
+
+        exec ${pkgs.avahi}/sbin/avahi-daemon -f "${avahiDaemonConf}"
+      '';
+    };
+
     systemd.sockets.avahi-daemon =
       { description = "Avahi mDNS/DNS-SD Stack Activation Socket";
         listenStreams = [ "/var/run/avahi-daemon/socket" ];
diff --git a/nixos/modules/services/networking/dhcpcd.nix b/nixos/modules/services/networking/dhcpcd.nix
index 9909e4de62db..3e550f891a41 100644
--- a/nixos/modules/services/networking/dhcpcd.nix
+++ b/nixos/modules/services/networking/dhcpcd.nix
@@ -71,10 +71,14 @@ let
           # anything ever again ("couldn't resolve ..., giving up on
           # it"), so we silently lose time synchronisation. This also
           # applies to openntpd.
-          # TODO: polymorphic init systems
+
           ${lib.optionalString config.systemd.enable ''
             ${config.systemd.package}/bin/systemctl try-reload-or-restart ntpd.service openntpd.service || true
             ''}
+          ${lib.optionalString config.runit.enable ''
+            ${config.runit.package}/bin/sv restart /etc/sv/ntpd || true
+            ${config.runit.package}/bin/sv restart /etc/sv/openntpd || true
+            ''}
       fi
 
       ${cfg.runHook}
@@ -156,6 +160,19 @@ in
 
   config = mkIf enableDHCP {
 
+    runit.services.dhcpcd = {
+      requires = [ "network" ]; # Start this when network stack is started
+
+      path = [ dhcpcd pkgs.nettools pkgs.openresolv ];
+
+      logging.enable = true;
+      logging.redirectStderr = true;
+
+      script = ''
+        ${dhcpcd}/sbin/dhcpcd -B -w --quiet ${optionalString cfg.persistent "--persistent"} --config ${dhcpcdConf}
+      '';
+    };
+
     systemd.services.dhcpcd = let
       cfgN = config.networking;
       hasDefaultGatewaySet = (cfgN.defaultGateway != null && cfgN.defaultGateway.address != "")
diff --git a/nixos/modules/services/networking/openntpd.nix b/nixos/modules/services/networking/openntpd.nix
index 57638ebc9c01..d6300baef9d4 100644
--- a/nixos/modules/services/networking/openntpd.nix
+++ b/nixos/modules/services/networking/openntpd.nix
@@ -66,6 +66,19 @@ in
       home = "/var/empty";
     };
 
+    runit.services.openntpd = {
+      requires = [ "network-online" ];
+
+      logging = {
+        enable = true;
+        redirectStderr = true;
+      };
+
+      script = ''
+        ${package}/sbin/ntpd -p ${pidFile} ${cfg.extraOptions} -d
+      '';
+    };
+
     systemd.services.openntpd = {
       description = "OpenNTP Server";
       wantedBy = [ "multi-user.target" ];
diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
index 3caa0ce32e56..e0aeb79d65b4 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -366,10 +366,14 @@ in
         redirectStderr = true;
       };
 
+      requires = [ "network-online" ];
+
+      path = [ cfgc.package pkgs.gawk pkgs.coreutils ];
+
       script = ''
         ${prepareKeysScript}
 
-        exec ${cfgc.package}/bin/sshd -f /etc/ssh/sshd_config
+        exec ${cfgc.package}/bin/sshd -f /etc/ssh/sshd_config -D
       '';
     };
 
diff --git a/nixos/modules/services/networking/unbound.nix b/nixos/modules/services/networking/unbound.nix
index 6c675e7770f0..50c614b0719b 100644
--- a/nixos/modules/services/networking/unbound.nix
+++ b/nixos/modules/services/networking/unbound.nix
@@ -22,12 +22,30 @@ let
       forward-zone:
         name: .
     '' +
-    concatMapStringsSep "\n" (x: "    forward-addr: ${x}") cfg.forwardAddresses;
+    optionalString cfg.forwardTlsUpstream
+    "  forward-tls-upstream: yes\n" +
+    concatMapStringsSep "\n" (x: "  forward-addr: ${x}") cfg.forwardAddresses;
 
   rootTrustAnchorFile = "${stateDir}/root.key";
 
   trustAnchor = optionalString cfg.enableRootTrustAnchor
     "auto-trust-anchor-file: ${rootTrustAnchorFile}";
+  tlsCertBundle = optionalString cfg.forwardTlsUpstream
+    "tls-cert-bundle: ${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt";
+
+  remoteControlConfig = with cfg.remoteControl; ''
+    remote-control:
+      control-enable: yes
+      control-interface: ${interface}
+      control-port: ${builtins.toString port}
+      server-key-file: "${stateDir}/unbound_server.key"
+      server-cert-file: "${stateDir}/unbound_server.pem"
+      control-key-file: "${stateDir}/unbound_control.key"
+      control-cert-file: "${stateDir}/unbound_control.pem"
+  '';
+
+  rootHints = optionalString (cfg.rootHints != null)
+    "root-hints: \"${stateDir}/root.hints\"";
 
   confFile = pkgs.writeText "unbound.conf" ''
     server:
@@ -38,6 +56,9 @@ let
       ${interfaces}
       ${access}
       ${trustAnchor}
+      ${tlsCertBundle}
+      ${rootHints}
+    ${optionalString cfg.remoteControl.enable remoteControlConfig}
     ${cfg.extraConfig}
     ${forward}
   '';
@@ -45,10 +66,17 @@ let
   preStartScript =  ''
     mkdir -m 0755 -p ${stateDir}/dev/
     cp ${confFile} ${stateDir}/unbound.conf
+    ${optionalString (cfg.rootHints != null) ''
+      cp ${cfg.rootHints} ${stateDir}/root.hints
+    ''}
     ${optionalString cfg.enableRootTrustAnchor ''
       ${pkgs.unbound}/bin/unbound-anchor -a ${rootTrustAnchorFile} || echo "Root anchor updated!"
       chown unbound ${stateDir} ${rootTrustAnchorFile}
     ''}
+    ${optionalString cfg.remoteControl.enable ''
+      ${pkgs.unbound}/bin/unbound-control-setup -d ${stateDir} || echo "Unbound remote control certificates generated!"
+      chown unbound ${stateDir}/unbound_server.key ${stateDir}/unbound_server.pem ${stateDir}/unbound_control.key ${stateDir}/unbound_control.pem
+    ''}
     touch ${stateDir}/dev/random
     ${pkgs.utillinux}/bin/mount --bind -n /dev/urandom ${stateDir}/dev/random
   '';
@@ -82,12 +110,43 @@ in
         description = "What servers to forward queries to.";
       };
 
+      forwardTlsUpstream = mkOption {
+        default = false;
+        type = types.bool;
+        description = "Whether to forward NSSEC upstream";
+      };
+
       enableRootTrustAnchor = mkOption {
         default = true;
         type = types.bool;
         description = "Use and update root trust anchor for DNSSEC validation.";
       };
 
+      rootHints = mkOption {
+        type = types.nullOr types.path;
+        description = "Root hints file to replace default";
+      };
+
+      remoteControl = {
+        enable = mkOption {
+          type = types.bool;
+          default = false;
+          description = "Whether to enable the remote control feature";
+        };
+
+        interface = mkOption {
+          type = types.string;
+          default = "127.0.0.1";
+          description = "Interface to listen on for remote control requests. You probably do not want this exposed to the internet";
+        };
+
+        port = mkOption {
+          type = types.int;
+          default = 8953;
+          description = "Port to listen on for remote control";
+        };
+      };
+
       extraConfig = mkOption {
         default = "";
         type = types.lines;
@@ -121,6 +180,8 @@ in
 
       preStart = preStartScript;
 
+      path = [ pkgs.openssl_1_1 ];
+
       serviceConfig = {
         ExecStart = "${pkgs.unbound}/bin/unbound -d -c ${stateDir}/unbound.conf";
         ExecStopPost="${pkgs.utillinux}/bin/umount ${stateDir}/dev/random";
@@ -135,10 +196,13 @@ in
 
     runit.services.unbound = {
       logging.enable = true;
+      logging.redirectStderr = true;
+      requires = [ "network" ];
+      path = [ pkgs.openssl_1_1 ];
       script = ''
         ${preStartScript}
 
-        exec ${pkgs.unbound}/bin/unbound -d -c ${stateDir}/unbound.conf
+        exec ${pkgs.unbound}/bin/unbound -dd -c ${stateDir}/unbound.conf
       '';
 
       stop = ''
diff --git a/nixos/modules/services/system/dbus.nix b/nixos/modules/services/system/dbus.nix
index 202ed4091efd..f838c50c9bfd 100644
--- a/nixos/modules/services/system/dbus.nix
+++ b/nixos/modules/services/system/dbus.nix
@@ -46,7 +46,7 @@ in
       };
 
       package = mkOption {
-        type = types.bool;
+        type = types.package;
         default = pkgs.dbus;
         defaultText = "pkgs.dbus";
         description = ''
@@ -121,6 +121,17 @@ in
       config.system.path
     ];
 
+    runit.services.dbus = {
+      environment.LD_LIBRARY_PATH = config.system.nssModules.path;
+
+      oomScoreAdj = -900;
+
+      script = ''
+        mkdir -p /run/dbus/
+        ${getBin cfg.package}/bin/dbus-daemon --system --nofork --nopidfile
+      '';
+    };
+
     systemd.services.dbus = {
       # Don't restart dbus-daemon. Bad things tend to happen if we do.
       reloadIfChanged = true;
diff --git a/nixos/modules/services/ttys/agetty.nix b/nixos/modules/services/ttys/agetty.nix
index 7b1ddde3a751..55d086086d36 100644
--- a/nixos/modules/services/ttys/agetty.nix
+++ b/nixos/modules/services/ttys/agetty.nix
@@ -97,7 +97,6 @@ in
                  logging.enable = false;
                  script = ''
                    echo "Run getty ${name}"
-                   ls -l /dev/${name}
                    ${(runitGettyCmd " ${name} ${speeds} ${term.type}")}
                  '';
 #                 requires = [ "udev" ];
diff --git a/nixos/modules/services/web-servers/lighttpd/default.nix b/nixos/modules/services/web-servers/lighttpd/default.nix
index 7a3df26e47a6..26cd03b0f64b 100644
--- a/nixos/modules/services/web-servers/lighttpd/default.nix
+++ b/nixos/modules/services/web-servers/lighttpd/default.nix
@@ -92,9 +92,11 @@ let
           ${modulesIncludeString}
       )
 
-      # Logging (logs end up in systemd journal)
-      accesslog.use-syslog = "enable"
-      server.errorlog-use-syslog = "enable"
+      ${lib.optionalString (!cfg.enableStdoutLog) ''
+         # Logging (logs end up in systemd journal)
+         accesslog.use-syslog = "enable"
+         server.errorlog-use-syslog = "enable"
+        ''}
 
       ${lib.optionalString cfg.enableUpstreamMimeTypes ''
       include "${pkgs.lighttpd}/share/lighttpd/doc/config/conf.d/mime.conf"
@@ -132,6 +134,14 @@ in
         '';
       };
 
+      enableStdoutLog = mkOption {
+         default = config.runit.enable;
+         type = types.bool;
+         description = ''
+           Whether to enable logging via stdout / stderr (instead of syslog)
+         '';
+      };
+
       port = mkOption {
         default = 80;
         type = types.int;
@@ -245,6 +255,14 @@ in
       serviceConfig.KillSignal = "SIGINT";
     };
 
+    runit.services.lighttpd = {
+      requires = [ "network" ];
+      logging = { enable = true; redirectStderr = true; };
+      script = ''
+        ${pkgs.lighttpd}/sbin/lighttpd -D -f ${configFile}
+      '';
+    };
+
     users.users.lighttpd = {
       group = "lighttpd";
       description = "lighttpd web server privilege separation user";
diff --git a/nixos/modules/system/activation/switch-to-configuration-runit.pl b/nixos/modules/system/activation/switch-to-configuration-runit.pl
new file mode 100644
index 000000000000..8d5d0281bc9b
--- /dev/null
+++ b/nixos/modules/system/activation/switch-to-configuration-runit.pl
@@ -0,0 +1,192 @@
+#! @perl@
+
+use strict;
+use warnings;
+use Hash::Diff qw( left_diff );
+use Hash::Merge qw( merge );
+use File::Basename;
+use File::Slurp;
+use File::Path qw( make_path );
+use Net::DBus;
+use Sys::Syslog qw(:standard :macros);
+use Cwd 'abs_path';
+use Data::Dumper;
+
+my $out = "@out@";
+my $action = shift @ARGV;
+
+if ( "@localeArchive@" ne "" ) {
+    $ENV{LOCALE_ARCHIVE} = "@localeArchive@";
+}
+
+if ( !defined $action || ($action ne "switch" && $action ne "boot" && $action ne "test" && $action ne "dry-activate") ) {
+    print STDERR <<EOF;
+Usage: $0 [switch|boot|test]
+
+switch:       make the configuration the boot default and activate now
+boot:         make the configuration the boot default
+test:         activate the configuration, but don\'t make it the boot default
+dry-activate: show what would be done if this configuration were activated
+EOF
+    exit 1;
+}
+
+# This is a NixOS installation if it has /etc/NIXOS or a proper
+# /etc/os-release.
+die "This is not a NixOS installation!\n" unless
+    -f "/etc/NIXOS" || (read_file("/etc/os-release", err_mode => 'quiet') // "") =~ /ID=nixos/s;
+
+openlog("nixos", "", LOG_USER);
+
+# Install or update the bootloader.
+if ($action eq "switch" || $action eq "boot") {
+    system("@installBootLoader@ $out") == 0 or exit 1;
+}
+
+# Just in case the new configuration hangs the system, do a sync now.
+system("@coreutils@/bin/sync", "-f", "/nix/store") unless ($ENV{"NIXOS_NO_SYNC"} // "") eq "1";
+
+exit 0 if $action eq "boot";
+
+# Check if we can activate the new configuration.
+my $oldVersion = read_file("/run/current-system/init-interface-version", err_mode => 'quiet') // "";
+my $newVersion = read_file("$out/init-interface-version");
+
+if ($newVersion ne $oldVersion) {
+    print STDERR <<EOF;
+Warning: the new NixOS configuration has an ‘init’ that is
+incompatible with the current configuration.  The new configuration
+won\'t take effect until you reboot the system.
+EOF
+    exit 100 unless $action eq "dry-activate";
+}
+
+# Ignore SIGHUP so that we're not killed if we're running on (say)
+# virtual console 1 and we restart the "tty1" unit.
+$SIG{PIPE} = "IGNORE";
+
+sub resolve_link {
+    my $path = shift @_;
+
+    while ( my $next = readlink $path ) {
+        $path = $next;
+    }
+
+    return $path;
+}
+
+my %currentUnits = map { $_ => resolve_link "/run/current-services/$_" } (read_dir("/run/current-services"));
+my %nextUnits = map { $_ => resolve_link "$out/etc/sv/$_" } (read_dir("@out@/etc/sv"));
+
+my %removedUnits = %{ left_diff( \%currentUnits, \%nextUnits ) };
+my %newUnits = %{ left_diff( \%nextUnits, \%currentUnits ) };
+
+my (%unitsToStop, %unitsToStart, %unitsToDelete, %runningUnits, %stoppedUnits, %changedUnits);
+
+my $unit;
+
+# All units that are in both removedUnits and newUnits are actually changed
+foreach $unit (keys %newUnits) {
+    if ( exists $removedUnits{$unit} ) {
+        $changedUnits{$unit} = $newUnits{$unit};
+        delete $removedUnits{$unit};
+        delete $newUnits{$unit};
+    }
+}
+
+# Check which services are running
+
+foreach $unit (keys %currentUnits)
+{
+    my $status = `sv status /run/current-services/$unit`;
+
+    if ( $status =~ /^run:/ ) {
+        $runningUnits{$unit} = 1;
+    } else {
+        $stoppedUnits{$unit} = 1;
+    }
+}
+
+# We need to stop all units that are running and that are being
+# removed or are being changed
+foreach $unit ( keys %runningUnits )
+{
+    if ( exists $removedUnits{$unit} ||
+         exists $changedUnits{$unit} ) {
+        $unitsToStop{$unit} = 1;
+    }
+}
+
+# We need to start all units that are new or all units that are
+# changed and that were running before
+foreach $unit ( keys %newUnits ) {
+    $unitsToStart{$unit} = 1;
+}
+foreach $unit ( keys %changedUnits ) {
+    if ( exists $runningUnits{$unit} ) {
+        $unitsToStart{$unit} = 1;
+    }
+}
+
+# We need to link all units that are changed
+
+# We need to delete all units that were removed
+my (@old_topo_sort, @new_topo_sort);
+
+if ( -e "/etc/runit-sv-sorted" ) {
+    @old_topo_sort = read_file("/etc/runit-sv-sorted", err_mode => 'quiet', chomp => 1);
+} else {
+    @old_topo_sort = keys %{ merge( \%currentUnits, \%newUnits ) };
+}
+
+@new_topo_sort = read_file("$out/etc/runit-sv-sorted", err_mode => 'quiet', chomp => 1);
+
+my @orderedUnitsToStop = grep {exists $unitsToStop{$_}} (reverse @old_topo_sort);
+my @orderedUnitsToStart = grep {exists $unitsToStart{$_}} @new_topo_sort;
+my @orderedUnitsToLink = grep {exists $changedUnits{$_} || exists $newUnits{$_}} @new_topo_sort;
+
+# If the action is just to dry-activate, then print out what we would do
+
+my $totalActions = scalar @orderedUnitsToStop + scalar @orderedUnitsToStart + scalar @orderedUnitsToLink;
+
+if ( $totalActions == 0 ) {
+    print "No changes\n";
+} else {
+    foreach $unit (@orderedUnitsToStop) {
+        print "Stop $unit\n";
+
+        if ( $action ne "dry-activate" ) {
+            system("sv stop /run/current-services/$unit") == 0 or exit 1;
+        }
+    }
+
+    foreach $unit (@orderedUnitsToLink) {
+        my $target = $changedUnits{$unit} // $newUnits{$unit};
+        print "Link $target to /run/current-services/$unit\n";
+
+        if ( $action ne "dry-activate" ) {
+            unlink "/run/current-services/$unit" or exit 1;
+            symlink($target, "/run/current-services/$unit") or exit 1;
+
+            # Attempt to create
+            make_path("/var/run/runit/sv.$unit");
+
+            if ( -e "/run/current-services/$unit/log" ) {
+                make_path("/var/run/runit/sv.log.$unit");
+            }
+        }
+    }
+
+    foreach $unit (keys %removedUnits) {
+        print "Removing old service $unit";
+        unlink "/run/current-services/$unit" or exit 1;
+    }
+
+    foreach $unit (@orderedUnitsToStart) {
+        print "Start $unit\n";
+
+        if ( $action ne "dry-activate" ) {
+            system("sv start /run/current-services/$unit") == 0 or exit 1;
+        }
+    }
+}
diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
index 0c84de36fabd..a6df3c9ecf44 100644
--- a/nixos/modules/system/activation/top-level.nix
+++ b/nixos/modules/system/activation/top-level.nix
@@ -83,7 +83,10 @@ let
 
       mkdir $out/bin
       export localeArchive="${config.i18n.glibcLocales}/lib/locale/locale-archive"
-      substituteAll ${./switch-to-configuration.pl} $out/bin/switch-to-configuration
+      ${lib.optionalString config.systemd.enable
+          "substituteAll ${./switch-to-configuration.pl} $out/bin/switch-to-configuration"}
+      ${lib.optionalString config.runit.enable
+          "substituteAll ${./switch-to-configuration-runit.pl} $out/bin/switch-to-configuration"}
       chmod +x $out/bin/switch-to-configuration
 
       echo -n "${toString config.system.extraDependencies}" > $out/extra-dependencies
@@ -121,7 +124,7 @@ let
 
     # Needed by switch-to-configuration.
 
-    perl = "${pkgs.perl}/bin/perl " + (concatMapStringsSep " " (lib: "-I${lib}/${pkgs.perl.libPrefix}") (with pkgs.perlPackages; [ FileSlurp NetDBus XMLParser XMLTwig ]));
+    perl = "${pkgs.perl}/bin/perl " + (concatMapStringsSep " " (lib: "-I${lib}/${pkgs.perl.libPrefix}") (with pkgs.perlPackages; [ FileSlurp NetDBus XMLParser XMLTwig HashDiff HashMerge CloneChoose ]));
   } // config.system.init.extraBaseSystemAttrs);
 
   # Handle assertions and warnings
diff --git a/nixos/modules/system/boot/kernel.nix b/nixos/modules/system/boot/kernel.nix
index 8ea05ed14687..4a3b4ac52176 100644
--- a/nixos/modules/system/boot/kernel.nix
+++ b/nixos/modules/system/boot/kernel.nix
@@ -186,7 +186,8 @@ in
 
     boot.kernel.sysctl."kernel.printk" = mkDefault config.boot.consoleLogLevel;
 
-    boot.kernelModules = [ "loop" "atkbd" ];
+    boot.kernelModules = [ "loop" ] ++
+      optionals (pkgs.stdenv.isi686 || pkgs.stdenv.isx86_64) [ "atkbd" ];
 
     boot.initrd.availableKernelModules =
       [ # Note: most of these (especially the SATA/PATA modules)
diff --git a/nixos/modules/system/boot/runit-lib.nix b/nixos/modules/system/boot/runit-lib.nix
index bd8eff971797..f6b3b43d1487 100644
--- a/nixos/modules/system/boot/runit-lib.nix
+++ b/nixos/modules/system/boot/runit-lib.nix
@@ -1,16 +1,112 @@
-{ pkgs, lib, runit }:
+{ pkgs, lib, runit, mainConfig }:
 
 with lib;
 let bin = lib.getBin runit;
 
+    makeLogConfig = name: config:
+      pkgs.writeText "log-config-${name}" ''
+        ${optionalString (config.maxFileSize != null)
+           "s${builtins.toString config.maxFileSize}"}
+        ${optionalString (config.maxAge != null)
+           "t${builtins.toString config.maxAge}"}
+        ${optionalString (config.maxKeeparound == null)
+           "n0"}
+        ${optionalString (config.maxKeeparound != null)
+           "n${builtins.toString config.maxKeeparound}"}
+        N${builtins.toString config.minKeeparound}
+        ${optionalString (config.processor != null)
+           "!${pkgs.writeScript config.processor}"}
+      ''; # Todo, prefixes, patterns
+
+    ioniceCmd = config:
+        "${lib.getBin pkgs.utillinux}/bin/ionice " +
+	 lib.optionalString (config.ioSchedulingClass != null)
+	   "-c ${config.ioSchedulingClass} " +
+	 lib.optionalString (config.ioPriority != null)
+	   "-n ${builtins.toString config.ioPriority}";
+
+    chpstCmd = config:
+      let user = concatStringsSep ":" ([ config.user ] ++ config.groups);
+      in lib.concatStringsSep " " [
+        (optionalString (config.ioPriority != null || config.ioSchedulingClass != null)
+	  (ioniceCmd config))
+        "${bin}/bin/chpst"
+        (optionalString (config.user != null) "-u ${user} -U ${user}")
+	(optionalString (config.nice != null) "-n ${builtins.toString config.nice}")
+	(optionalString (config.limits.nofiles != null)
+	  "-o ${builtins.toString config.limits.nofiles}")
+      ];
+
+    loggingOpts = {
+      enable = mkOption {
+        type = types.bool;
+        default = false;
+        description = "Whether to enable runit logging";
+      };
+
+      redirectStderr = mkOption {
+        type = types.bool;
+        default = false;
+        description = "Whether to redirect stderr to stdout";
+      };
+
+      logDirectory = mkOption {
+        type = types.string;
+        description = "Where to store log files";
+        defaultText = "/var/log/<name>/";
+      };
+
+      processor = mkOption {
+        type = types.nullOr types.string;
+        description = "Log processing script";
+        default = null;
+      };
+
+      minKeeparound = mkOption {
+        type = types.int;
+        description = "The minimum number of logs to keep around";
+        default = 3;
+      };
+
+      maxKeeparound = mkOption {
+        type = types.nullOr types.int;
+        description = "The maximum number of logs to keep around";
+        default = 5;
+      };
+
+      maxFileSize = mkOption {
+        type = types.nullOr types.int;
+        description = "The maximum file size (in bytes) of logs before rotation";
+        default = null;
+      };
+
+      maxAge = mkOption {
+        type = types.nullOr types.int;
+        description = "The maximum amount of time before rotation (in seconds)";
+        default = null;
+      };
+
+      logScript = mkOption {
+        type = types.nullOr types.string;
+        description = "A custom logging script. Overrides all other settings";
+        default = null;
+      };
+    };
+
     waitForDependencies = timeout: deps: ''
        ${optionalString (builtins.length deps > 0)
-          "${bin}/bin/sv start -w ${builtins.toString timeout} ${concatStringsSep " " (map (dep: "/etc/sv/${dep}") deps)}"}
+          "${bin}/bin/sv -w ${builtins.toString timeout} start ${concatStringsSep " " (map (dep: "/run/current-services/${dep}") deps)}"}
      '';
 
+    mkScript = script: ''
+      #!${pkgs.runtimeShell} -e
+      ${script}
+    '';
+
     makeServiceDir = name: config:
       pkgs.runCommand name
         { inherit (config) runScript finishScript;
+          inherit (config.logging) logScript;
 
           checkScript =
             if builtins.isNull config.check then null
@@ -19,9 +115,10 @@ let bin = lib.getBin runit;
               ${config.check}
             '';
 
-          passAsFile = [ "runScript" "checkScript" "finishScript" ];
+          passAsFile = [ "runScript" "checkScript" "finishScript" "logScript" ];
           preferLocalBuild = true;
           allowSubstitutes = false;
+          enableLogging = config.logging.enable;
         }
         ''
           mkdir -p "$out"
@@ -38,17 +135,27 @@ let bin = lib.getBin runit;
             chmod +x "$out/check"
           fi
 
-          ln -s /var/run/runit/sv.${name} $out/supervise
+          if [ -n "$enableLogging" ] && [ -n "$logScriptPath" ]; then
+            mkdir -p "$out/log"
+            mv "$logScriptPath" "$out/log/run"
+            chmod +x "$out/log/run"
+            ln -s /var/run/runit/sv.log.${name} "$out/log/supervise"
+          fi
+
+          ln -s /var/run/runit/sv.${name} "$out/supervise"
         '';
 in {
 
-  checkService = services: name: { requires, ... }:
+  checkService = services: name: { requires, user, ... }:
     concatMap (reqName: [
       { assertion = builtins.hasAttr reqName services;
         message = "The runit service ${name} depends on an unknown service: ${reqName}"; }
 
       { assertion = !(builtins.hasAttr reqName services) || services."${reqName}".enable;
         message = "The runit service ${name} depends on ${reqName}, but it is marked as disabled"; }
+
+      { assertion = (user != null) -> (builtins.hasAttr user mainConfig.users.users);
+        message = "The runit service ${name} is requesting to run as ${user}, but this username does not exist"; }
     ]) requires;
 
   makeService = name: config:
@@ -77,6 +184,40 @@ in {
         '';
       };
 
+      nice = mkOption {
+        default = null;
+	type = types.nullOr types.int;
+	description = ''
+	  Nice adjustment
+	'';
+      };
+
+      ioSchedulingClass = mkOption {
+        type = types.nullOr (types.enum [ "none" "realtime" "best-effort" "idle" ]);
+	description = ''
+	  Linux I/O scheduling class. If a priority is set, defaults
+	  to 'best-effort,'.
+	'';
+      };
+
+      ioPriority = mkOption {
+        default = null;
+	type = types.nullOr types.int;
+	description = ''
+	  Linux IO scheduling priority
+	'';
+      };
+
+      limits = {
+        nofiles = mkOption {
+	  default = null;
+	  type = types.nullOr types.int;
+	  description = ''
+	    Limit the number of open files
+	  '';
+	};
+      };
+
       waitTime = mkOption {
         default = 1;
         type = types.int;
@@ -85,6 +226,16 @@ in {
         '';
       };
 
+      path = mkOption {
+        apply = ps: "${makeBinPath ps}:${makeSearchPathOutput "bin" "sbin" ps}";
+        description = ''
+          Packages added to the service's <envar>PATH</envar>
+          environment variable.  Both the <filename>bin</filename>
+          and <filename>sbin</filename> subdirectories of each
+          package are added.
+        '';
+      };
+
       script = mkOption {
         type = types.str;
         default = "";
@@ -97,10 +248,30 @@ in {
         description = "Shell commands to run when the service process exits";
       };
 
+      user = mkOption {
+        type = types.nullOr types.str;
+        default = null;
+        description = "The user to run this daemon as";
+      };
+
+      groups = mkOption {
+        type = types.listOf types.str;
+        default = [];
+        description = "Groups to run this daemon as";
+      };
+
       oneshot = mkOption {
         type = types.bool;
         default = false;
-        description = "If true, bring the service down if it completes successfully";
+        description = ''
+          If true, the service should only be brought up once, unless explicitly reloaded.
+
+          This creates a file /var/run/runit/<service-name>.oneshot, and then waits for the file
+          (using inotifywait).
+
+          If the service is reloaded and the file exists, then nothing happens. Otherwise, if the
+          file is deleted, the service will automatically restart.
+        '';
       };
 
       check = mkOption {
@@ -109,11 +280,7 @@ in {
         description = "Runit check command";
       };
 
-      logging = mkOption {
-        type = types.bool;
-        default = true;
-        description = "Whether to enable logging for this service";
-      };
+      logging = loggingOpts;
 
       environment = mkOption {
         type = with types; attrsOf (nullOr (either str (either path package)));
@@ -137,37 +304,74 @@ in {
           The contents of runit /etc/sv/<unit-name>/finish script, or null if not needed
         '';
       };
+
+      oomScoreAdj = mkOption {
+        type = types.nullOr types.int;
+        default = null;
+        description = ''
+          Optional value to set in /proc/self/oom_score_adj
+        '';
+      };
     };
 
     config = {
       name = mkDefault name;
+      path = [ pkgs.coreutils ];
+      ioSchedulingClass = mkDefault (if config.ioPriority != null then "best-effort" else null);
       runScript = mkDefault ''
         #!${pkgs.runtimeShell} -e
+
         ${waitForDependencies config.waitTime config.requires}
-        echo "[ init ] starting ${config.name}"
-        ${pkgs.coreutils}/bin/env -c "/etc/sv/${config.name}" \
-           ${lib.concatStringsSep "\n"
-              (lib.mapAttrsToList (name: val: "${name}=\"${val}\"") config.environment)}
-           ${pkgs.writeScript "runit-service" config.script}
-      '';
+        >&2 echo "[ init ] starting ${config.name}"
 
-      finishScript = mkIf (config.stop != null || config.oneshot) ''
-        #!${pkgs.runtimeShell} -e
+        ${lib.optionalString config.oneshot ''
+          oneshot_status="/var/run/runit/${config.name}.oneshot"
+          if [ ! -f "$oneshot_status" ]; then
+            >&2 echo "[ init ] launching ${config.name} once"
+          ''}
 
-        ${lib.optionalString (config.stop != null) "${pkgs.writeScript "runit-stop" config.stop} $1 $2"}
+        ${lib.optionalString (config.oomScoreAdj != null) "echo '${builtins.toString config.oomScoreAdj}' > /proc/self/oom_score_adj || echo 'Failed to adjust oom score'"}
+
+        ${lib.optionalString (!config.oneshot) "exec \\"}
+        ${pkgs.coreutils}/bin/env -C "/run/current-services/${config.name}" \
+        ${lib.concatStringsSep "\\\n"
+            (lib.mapAttrsToList (name: val: "  ${name}=\"${val}\" ") config.environment)}\
+           ${chpstCmd config} \
+           ${pkgs.writeScript "runit-service" (mkScript config.script)} \
+           ${lib.optionalString config.logging.redirectStderr "2>&1"}
+
+        ${lib.optionalString config.oneshot "fi"}
 
         ${lib.optionalString config.oneshot ''
-             if [ $1 -eq 0 ]; then
-               sv exit ${name}
-               ${pkgs.coreutils}/bin/sleep 30
-               echo "${name} still running..."
-             else
-               echo "${name} failed. Waiting 3 seconds to restart"
-               ${pkgs.coreutils}/bin/sleep 3
-               exit 0
-             fi
+          if [ $? -eq 0 ]; then
+            >&2 echo "[ init ] noting ${config.name} as complete"
+            touch "$oneshot_status"
+            exec ${pkgs.inotifyTools}/bin/inotifywait -e delete "$oneshot_status"
+          fi
           ''}
       '';
+
+      finishScript = mkIf (config.stop != null || config.oneshot) ''
+        #!${pkgs.runtimeShell} -e
+
+        ${lib.optionalString (config.stop != null) "${pkgs.writeScript "runit-stop" (mkScript config.stop)} $1 $2"}
+      '';
+
+      environment.PATH = config.path;
+
+      logging = {
+        logDirectory = mkDefault "/var/log/${name}";
+
+        logScript = mkDefault ''
+          #!${pkgs.runtimeShell} -e
+          mkdir -p ${config.logging.logDirectory}
+          if [ -e "${config.logging.logDirectory}/config" ]; then
+            rm "${config.logging.logDirectory}/config"
+          fi
+          ln -s ${makeLogConfig config.name config.logging} "${config.logging.logDirectory}/config"
+          exec ${bin}/bin/svlogd -tt ${config.logging.logDirectory}
+        '';
+      };
     };
   };
 }
diff --git a/nixos/modules/system/boot/runit.nix b/nixos/modules/system/boot/runit.nix
index afcb696880ab..eb8e644268c5 100644
--- a/nixos/modules/system/boot/runit.nix
+++ b/nixos/modules/system/boot/runit.nix
@@ -1,7 +1,7 @@
 { config, pkgs, stdenv, lib, ... }:
 
 with lib;
-with import ./runit-lib.nix { inherit pkgs lib; runit = config.runit.package; };
+with import ./runit-lib.nix { inherit pkgs lib; runit = config.runit.package; mainConfig = config; };
 
 {
 
@@ -11,22 +11,24 @@ with import ./runit-lib.nix { inherit pkgs lib; runit = config.runit.package; };
   #   - SSH
 
   options = {
-    runit.enable = mkOption {
-      type = types.bool;
-      default = false;
-      description = "Whether to enable the runit init system.";
-    };
-
-    runit.package = mkOption {
-      type = types.package;
-      default = pkgs.runit;
-      description = "Runit package.";
-    };
-
-    runit.services = mkOption {
-      default = {};
-      type = types.attrsOf ( types.submodule serviceConfig );
-      description = "Definition of runit services";
+    runit = {
+      enable = mkOption {
+        type = types.bool;
+        default = false;
+        description = "Whether to enable the runit init system.";
+      };
+
+      package = mkOption {
+        type = types.package;
+        default = pkgs.runit;
+        description = "Runit package.";
+      };
+
+      services = mkOption {
+        default = {};
+        type = types.attrsOf ( types.submodule serviceConfig );
+        description = "Definition of runit services";
+      };
     };
   };
 
@@ -38,22 +40,27 @@ with import ./runit-lib.nix { inherit pkgs lib; runit = config.runit.package; };
 
         runit1 = pkgs.writeScript "runit1" ''
           #!${pkgs.runtimeShell} -e
-          echo "Runit1"
+          echo "Activating swap..."
+          ${pkgs.utillinux}/bin/swapon -ae
         '';
 
         runit2 = pkgs.writeScript "runit2" ''
           #!${pkgs.runtimeShell} -e
-          echo "Running runsvdir"
-          ${pkgs.coreutils}/bin/ls -l /etc/sv
-          exec runsvdir -P /etc/sv/
+          mkdir -p /run/current-services/
+
+          for i in /etc/sv/*; do
+            ln -s $(readlink -f "$i") /run/current-services/$(basename "$i")
+          done
+
+          exec runsvdir -P /run/current-services/
         '';
 
         runit3 = pkgs.writeScript "runit3" ''
           #!${pkgs.runtimeShell} -e
           echo 'Shutting down'
 
-          sv force-stop /etc/sv/*
-          sv exit /etc/sv/*
+          sv force-stop /run/current-services/*
+          sv exit /run/current-services/*
 
           echo 'Sending SIGTERM to all processes...'
           ${pkgs.procps}/bin/pkill --inverse -s0,1 -TERM
@@ -70,6 +77,10 @@ with import ./runit-lib.nix { inherit pkgs lib; runit = config.runit.package; };
           echo 'Syncing file systems'
           sync
         '';
+
+        runit-sv-sorted = with pkgs.stringsWithDeps;
+          let data = mapAttrs (name: value: fullDepEntry name value.requires) config.runit.services;
+          in pkgs.writeText "runit-sv-sorted" (textClosureMap id data (builtins.attrNames data));
     in mkIf config.runit.enable {
       assertions = concatLists (mapAttrsToList (checkService config.runit.services) config.runit.services);
 
@@ -105,15 +116,17 @@ with import ./runit-lib.nix { inherit pkgs lib; runit = config.runit.package; };
 
            libusb1 = super.libusb1.override { systemdSupport = false; systemd = null; };
 
+           uwsgi = super.uwsgi.override { withSystemd = false; };
+
          })
       ];
 
       system.init.extraSystemBuilderCmds = ''
          mkdir -p $out/var/run/runit
+         echo -n "runit ${toString config.runit.package.version}" > $out/init-interface-version
       '';
 
       boot.startInitCommands = ''
-        echo "starting runit..."
         ${pkgs.coreutils}/bin/mkdir -p $out/var/run/runit
         ${pkgs.utillinux}/bin/mount -t tmpfs -o size=16m tmpfs /var/run/runit
 
@@ -126,7 +139,33 @@ with import ./runit-lib.nix { inherit pkgs lib; runit = config.runit.package; };
           "runit/1" = { source = runit1; };
           "runit/2" = { source = runit2; };
           "runit/3" = { source = runit3; };
+          "runit-sv-sorted" = { source = runit-sv-sorted; };
         };
+
+      runit.services.network = {
+        oneshot = true;
+        script = ''
+          ${pkgs.nettools}/bin/ifconfig lo up
+        '';
+        requires = map (i: "network-link-${i.name}")
+          (attrValues config.networking.interfaces);
+      };
+      runit.services.network-online = {
+        oneshot = true;
+        script = ''
+          >&2 echo '[ init ] network is up'
+        '';
+      };
+
+      system.activationScripts.modules = {
+         text = ''
+          # Install kernel modules
+          ${concatStringsSep "\n"
+             (map (mod: "${pkgs.kmod}/bin/modprobe -d $systemConfig/kernel-modules ${mod} || echo Could not load ${mod}") config.boot.kernelModules)}
+         '';
+         deps = [ "modprobe" ];
+      };
     };
 
 }
+
diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
index 815523093dde..fb9f3c639ae1 100644
--- a/nixos/modules/tasks/network-interfaces.nix
+++ b/nixos/modules/tasks/network-interfaces.nix
@@ -46,6 +46,19 @@ let
     '';
   });
 
+  bringUpInterfaceScript = i: ''
+    echo "Configuring link..."
+  '' + optionalString (i.macAddress != null) ''
+    echo "setting MAC address to ${i.macAddress}..."
+    ip link set "${i.name}" address "${i.macAddress}"
+  '' + optionalString (i.mtu != null) ''
+    echo "setting MTU to ${toString i.mtu}..."
+    ip link set "${i.name}" mtu "${toString i.mtu}"
+  '' + ''
+    echo -n "bringing up interface... "
+    ip link set "${i.name}" up && echo "done" || (echo "failed"; exit 1)
+  '';
+
   # We must escape interfaces due to the systemd interpretation
   subsystemDevice = interface:
     "sys-subsystem-net-devices-${escapeSystemdPath interface}.device";
@@ -1026,6 +1039,12 @@ in
       ]
       ++ bridgeStp;
 
+    runit.services = listToAttrs (flip map interfaces (i:
+      nameValuePair "network-link-${i.name}"
+        { script = bringUpInterfaceScript i;
+          path = [ pkgs.iproute ];
+          oneshot = true; }));
+
     # The network-interfaces target is kept for backwards compatibility.
     # New modules must NOT use it.
     systemd.targets."network-interfaces" =
@@ -1068,19 +1087,7 @@ in
           Type = "oneshot";
           RemainAfterExit = true;
         };
-        script =
-          ''
-            echo "Configuring link..."
-          '' + optionalString (i.macAddress != null) ''
-            echo "setting MAC address to ${i.macAddress}..."
-            ip link set "${i.name}" address "${i.macAddress}"
-          '' + optionalString (i.mtu != null) ''
-            echo "setting MTU to ${toString i.mtu}..."
-            ip link set "${i.name}" mtu "${toString i.mtu}"
-          '' + ''
-            echo -n "bringing up interface... "
-            ip link set "${i.name}" up && echo "done" || (echo "failed"; exit 1)
-          '';
+        script = bringUpInterface i;
       })));
 
     services.mstpd = mkIf needsMstpd { enable = true; };
