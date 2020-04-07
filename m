From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd-nspawn: reload or restart machines on config change
Date: Tue, 07 Apr 2020 13:58:35 +0000
Message-ID: <84608.patch.09a99d2f0c12@nixpkgs.nixlore.dev>
In-Reply-To: <84608@nixpkgs.nixlore.dev>
References: <84608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84608/commits/09a99d2f0c122d43eaf8bc912d45170487a7821b
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I started working on a draft for improved nixos-containers (using
`networkd` and `.nspawn` units) after the networkd hackathon[1] which
isn't published yet.

Quite recently I realized that when changing a `.nspawn`-unit, the
`switch-to-configuration.pl` doesn't activate those changes. This patch
takes care of it with the following changes:

* It's possible to declare whether to restart or reload such a unit. The
  restart option is the default. In that case the
  `systemd-nspawn@<machine-name>.service`[2]-unit will be restarted or reloaded.

* By default, all `.nspawn`-units are part of the `machines.target`.

* A VM-test covers all those cases including a custom reload-script to
  activate a new configuration in the machine.

* I had to remove the `--keep-unit` flag on startup to fix the restart
  of the unit. This is a known issue[3].

It's also possible to use a reload to activate a new configuration
inside a nspawn-machine with a config like this:

``` nix
{ pkgs, ... }: {
  systemd.nspawn.test-container.reloadOnChange = true;
  systemd.nspawn.test-container.restartOnChange = false;
  systemd.services."systemd-nspawn@test-container".serviceConfig.ExecReload = "${pkgs.writeScriptBin "activate" ''
    #! ${pkgs.runtimeShell} -xe
    systemd-run --machine test-container --pty --quiet -- /bin/sh --login -c \
      '${containerCfg}/bin/switch-to-configuration test'
  ''}/bin/activate";
}
```

[1] https://discourse.nixos.org/t/networkd-sprint-2019-11-23-24-in-munich/4578
[2] https://github.com/systemd/systemd/blob/v243/units/systemd-nspawn@.service.in
[3] https://github.com/NixOS/nixpkgs/pull/80169
---
 .../activation/switch-to-configuration.pl     |  37 ++++-
 nixos/modules/system/boot/systemd-nspawn.nix  |  33 ++++-
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/systemd-nspawn-reload.nix         | 138 ++++++++++++++++++
 4 files changed, 205 insertions(+), 4 deletions(-)
 create mode 100644 nixos/tests/systemd-nspawn-reload.nix

diff --git a/nixos/modules/system/activation/switch-to-configuration.pl b/nixos/modules/system/activation/switch-to-configuration.pl
index b82d69b3bb85..a6721e6bccc6 100644
--- a/nixos/modules/system/activation/switch-to-configuration.pl
+++ b/nixos/modules/system/activation/switch-to-configuration.pl
@@ -7,6 +7,7 @@ use File::Slurp;
 use Net::DBus;
 use Sys::Syslog qw(:standard :macros);
 use Cwd 'abs_path';
+use experimental 'smartmatch';
 
 my $out = "@out@";
 
@@ -150,6 +151,37 @@ $unitsToRestart{$_} = 1 foreach
 $unitsToReload{$_} = 1 foreach
     split '\n', read_file($reloadListFile, err_mode => 'quiet') // "";
 
+my @currentNspawnUnits = glob("/etc/systemd/nspawn/*.nspawn");
+my @upcomingNspawnUnits = glob("$out/etc/systemd/nspawn/*.nspawn");
+foreach (@upcomingNspawnUnits) {
+    my $unit = basename($_);
+    $unit =~ s/\.nspawn//;
+    my $unitName = "systemd-nspawn\@$unit.service";
+    my $orig = $_;
+    $orig =~ s/^$out//;
+    if ($orig ~~ @currentNspawnUnits) {
+        if (fingerprintUnit($_) ne fingerprintUnit($orig)) {
+            my $info = parseUnit($_);
+            if ($info->{'X-ReloadOnChange'}) {
+                $unitsToReload{$unitName} = 1;
+            } elsif ($info->{'X-RestartOnChange'}) {
+                $unitsToRestart{$unitName} = 1;
+            }
+        }
+    } else {
+        $unitsToStart{$unitName} = 1;
+    }
+}
+
+foreach (@currentNspawnUnits) {
+    unless ("$out$_" ~~ @upcomingNspawnUnits) {
+        my $unit = basename($_);
+        $unit =~ s/\.nspawn//;
+        my $unitName = "systemd-nspawn\@$unit.service";
+        $unitsToStop{$unitName} = 1;
+    }
+}
+
 my $activePrev = getActiveUnits;
 while (my ($unit, $state) = each %{$activePrev}) {
     my $baseUnit = $unit;
@@ -259,7 +291,10 @@ while (my ($unit, $state) = each %{$activePrev}) {
                             recordUnit($startListFile, $unit);
                         }
 
-                        $unitsToStop{$unit} = 1;
+                        # FIXME find a better solution than this hack
+                        if (index($unit, "systemd-nspawn@") == -1) {
+                            $unitsToStop{$unit} = 1;
+                        }
                     }
                 }
             }
diff --git a/nixos/modules/system/boot/systemd-nspawn.nix b/nixos/modules/system/boot/systemd-nspawn.nix
index 1e2435e36f0c..c2b4284db558 100644
--- a/nixos/modules/system/boot/systemd-nspawn.nix
+++ b/nixos/modules/system/boot/systemd-nspawn.nix
@@ -44,6 +44,23 @@ let
 
   instanceOptions = {
     options = sharedOptions // {
+      restartOnChange = mkOption {
+        default = true;
+        type = types.bool;
+        description = ''
+          Whether to restart the nspawn machine if the .nspawn-config changes.
+        '';
+      };
+
+      reloadOnChange = mkOption {
+        default = false;
+        type = types.bool;
+        description = ''
+          Whether to reload the <literal>systemd-nspawn@&lt;container-name&gt;.service</literal>
+          unit if the .nspawn-config changes.
+        '';
+      };
+
       execConfig = mkOption {
         default = {};
         example = { Parameters = "/bin/sh"; };
@@ -88,6 +105,8 @@ let
       text = ''
         [Exec]
         ${attrsToSection def.execConfig}
+        ${optionalString (def.reloadOnChange) "X-ReloadOnChange=true"}
+        ${optionalString (def.restartOnChange) "X-RestartOnChange=true"}
 
         [Files]
         ${attrsToSection def.filesConfig}
@@ -115,8 +134,16 @@ in {
       units = mapAttrs' (n: v: let nspawnFile = "${n}.nspawn"; in nameValuePair nspawnFile (instanceToUnit nspawnFile v)) cfg;
     in 
       mkMerge [
-        (mkIf (cfg != {}) { 
-          environment.etc."systemd/nspawn".source = mkIf (cfg != {}) (generateUnits "nspawn" units [] []);
+        (mkIf (cfg != {}) {
+          assertions = mapAttrsToList (n: v: {
+            assertion = v.restartOnChange -> !v.reloadOnChange;
+            message = ''
+              If ${n}.nspawn is supposed to be restarted on config change, it can't
+              be reloaded at the same time!
+            '';
+          }) cfg;
+          systemd.targets.machines.wants = map (x: "systemd-nspawn@${x}.service") (attrNames cfg);
+          environment.etc."systemd/nspawn".source = generateUnits "nspawn" units [] [];
         })
         {
           systemd.targets.multi-user.wants = [ "machines.target" ];
@@ -126,7 +153,7 @@ in {
           systemd.services."systemd-nspawn@".serviceConfig.ExecStart = [ 
             ""  # deliberately empty. signals systemd to override the ExecStart
             # Only difference between upstream is that we do not pass the -U flag
-            "${config.systemd.package}/bin/systemd-nspawn --quiet --keep-unit --boot --link-journal=try-guest --network-veth --settings=override --machine=%i"
+            "${config.systemd.package}/bin/systemd-nspawn --quiet --boot --link-journal=try-guest --network-veth --settings=override --machine=%i"
           ];
         }
       ];
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 2bdced6a3cc1..90851150c490 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -296,6 +296,7 @@ in
   systemd-networkd-vrf = handleTest ./systemd-networkd-vrf.nix {};
   systemd-networkd = handleTest ./systemd-networkd.nix {};
   systemd-nspawn = handleTest ./systemd-nspawn.nix {};
+  systemd-nspawn-reload = handleTest ./systemd-nspawn-reload {};
   pdns-recursor = handleTest ./pdns-recursor.nix {};
   taskserver = handleTest ./taskserver.nix {};
   telegraf = handleTest ./telegraf.nix {};
diff --git a/nixos/tests/systemd-nspawn-reload.nix b/nixos/tests/systemd-nspawn-reload.nix
new file mode 100644
index 000000000000..aaddb8be5a91
--- /dev/null
+++ b/nixos/tests/systemd-nspawn-reload.nix
@@ -0,0 +1,138 @@
+let
+  initialContainer = extra: import <nixpkgs/nixos/lib/eval-config.nix> {
+    modules = [
+      ({...}: {
+        config = {
+          boot.isContainer = true;
+          networking.useDHCP = false;
+          networking.hostName = "test-container";
+        };
+      })
+    ] ++ extra;
+  };
+in import ./make-test-python.nix ({ pkgs, ... }: {
+  name = "systemd-config-reload";
+  meta.maintainers = with pkgs.stdenv.lib.maintainers; [ ma27 ];
+
+  nodes = let
+    baseCfg = extra: { ... }: {
+      systemd.services."systemd-nspawn@test-container".preStart = ''
+        mkdir -p /var/lib/machines/test-container/{var,etc}
+        [ -e "/var/lib/machines/test-container/etc/os-release" ] || \
+          touch /var/lib/machines/test-container/etc/{os-release,machine-id} || true
+      '';
+      systemd.nspawn.test-container = {
+        execConfig = {
+          Boot = false;
+          Parameters = "${(initialContainer extra).config.system.build.toplevel}/init";
+          KillSignal = "SIGRTMIN+3";
+        };
+        filesConfig = {
+          BindReadOnly = [ "/nix/store" "/nix/var/nix/db" "/nix/var/nix/daemon-socket" ];
+        };
+      };
+    };
+  in {
+    base = baseCfg [];
+    configUpdate = baseCfg [
+      ({ pkgs, ... }: {
+        environment.systemPackages = [ pkgs.hello ];
+      })
+    ];
+    removed = { ... }: {
+    };
+    reloadScriptForContainer = { ... }: let
+      extra = ({ pkgs, ... }: {
+        environment.systemPackages = [ pkgs.hello ];
+      });
+    in {
+      imports = [
+        (baseCfg [
+          extra
+        ])
+      ];
+      systemd.nspawn.test-container.reloadOnChange = true;
+      systemd.nspawn.test-container.restartOnChange = false;
+      systemd.services."systemd-nspawn@test-container".serviceConfig.ExecReload = "${pkgs.writeScriptBin "activate" ''
+        #! ${pkgs.runtimeShell} -xe
+        systemd-run --machine test-container --pty --quiet -- /bin/sh --login -c \
+          '${(initialContainer [extra]).config.system.build.toplevel}/bin/switch-to-configuration test'
+      ''}/bin/activate";
+    };
+  };
+
+  testScript = { nodes, ... }: let
+    modified = nodes.configUpdate.config.system.build.toplevel;
+    removed = nodes.removed.config.system.build.toplevel;
+    reload = nodes.reloadScriptForContainer.config.system.build.toplevel;
+  in ''
+    base.start()
+    base.wait_for_unit("systemd-nspawn@test-container.service")
+    assert "test-container" in base.succeed("machinectl")
+
+    base.wait_until_succeeds(
+        "systemd-run --machine test-container --pty --quiet -- /bin/sh -c 'echo container shell is accessible' >&2"
+    )
+
+    base.fail(
+        "systemd-run --machine test-container --pty --quiet -- /bin/sh -c '/run/current-system/sw/bin/hello' >&2"
+    )
+
+    out = base.succeed(
+        "${modified}/bin/switch-to-configuration test 2>&1 | tee /dev/stderr"
+    )
+
+    assert (
+        "restarting the following units: network-addresses-eth1.service, systemd-nspawn@test-container.service"
+        in out
+    )
+
+    base.succeed("machinectl show test-container")
+    base.wait_until_succeeds(
+        "systemd-run --machine test-container --pty --quiet -- /bin/sh -c '/run/current-system/sw/bin/hello' >&2"
+    )
+
+    base.succeed(
+        "${removed}/bin/switch-to-configuration test 2>&1 | tee /dev/stderr"
+    )
+
+    base.fail("machinectl show test-container")
+
+    out = base.succeed(
+        "${modified}/bin/switch-to-configuration test 2>&1 | tee /dev/stderr"
+    )
+
+    assert (
+        "starting the following units: nscd.service, systemd-nspawn@test-container.service"
+        in out
+    )
+
+    base.require_unit_state("systemd-nspawn@test-container", "active")
+
+    assert "test-container" in base.succeed("machinectl")
+    base.wait_until_succeeds(
+        "systemd-run --machine test-container --pty --quiet -- /bin/sh -c 'echo container shell is accessible' >&2"
+    )
+
+    base.require_unit_state("systemd-nspawn@test-container", "active")
+
+    out = base.succeed(
+        "${reload}/bin/switch-to-configuration test 2>&1 | tee /dev/stderr"
+    )
+    assert (
+        "restarting the following units: network-addresses-eth1.service, systemd-nspawn@test-container.service"
+        not in out
+    )
+    assert "systemd-nspawn@test-container.service is not active, cannot reload." not in out
+    base.require_unit_state("systemd-nspawn@test-container", "active")
+    base.wait_until_succeeds(
+        "systemd-run --machine test-container --pty --quiet -- /bin/sh -c 'echo container shell is accessible' >&2"
+    )
+
+    base.wait_until_succeeds(
+        "systemd-run --machine test-container --pty --quiet -- /bin/sh -c '/run/current-system/sw/bin/hello' >&2"
+    )
+
+    base.shutdown()
+  '';
+})
