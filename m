From: "Rodney Lorrimar" <dev@rodney.id.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/networking.rina.irati: add module
Date: Sun, 29 Apr 2018 23:01:44 +0000
Message-ID: <39691.patch.e73730237c1e@nixpkgs.nixlore.dev>
In-Reply-To: <39691@nixpkgs.nixlore.dev>
References: <39691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39691/commits/e73730237c1e5d261c8364dcf9c616ba35aa6034
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix               |   1 +
 nixos/modules/services/networking/irati.nix | 178 ++++++++++++++++++++
 nixos/release.nix                           |   1 +
 nixos/tests/irati.nix                       | 114 +++++++++++++
 4 files changed, 294 insertions(+)
 create mode 100644 nixos/modules/services/networking/irati.nix
 create mode 100644 nixos/tests/irati.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 6c4326046ef8..7500b8030fa6 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -491,6 +491,7 @@
   ./services/networking/i2pd.nix
   ./services/networking/i2p.nix
   ./services/networking/iodine.nix
+  ./services/networking/irati.nix
   ./services/networking/ircd-hybrid/default.nix
   ./services/networking/iwd.nix
   ./services/networking/keepalived/default.nix
diff --git a/nixos/modules/services/networking/irati.nix b/nixos/modules/services/networking/irati.nix
new file mode 100644
index 000000000000..96e0e73ca129
--- /dev/null
+++ b/nixos/modules/services/networking/irati.nix
@@ -0,0 +1,178 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  kernel = config.boot.kernelPackages;
+
+  cfg = config.networking.rina.irati;
+  configFile = pkgs.writeText "ipcmanager.conf" (builtins.toJSON {
+    configFileVersion = "1.4.1";
+    difConfigurations = map mkDifConfig cfg.difs;
+    ipcProcessesToCreate = cfg.ipcps;
+    localConfiguration = {
+      consoleSocket = "/run/ipcm-console.sock";
+      installationPath = "${pkgs.irati.rinad}/bin";
+      libraryPath = "${pkgs.irati.rinad.lib}/lib";
+      logPath = "/var/log/irati";
+      pluginsPaths = cfg.pluginsPaths ++ [
+        "${pkgs.irati.rinad.lib}/lib/rinad/ipcp"
+        "${kernel.irati}/lib/modules/${kernel.kernel.modDirVersion}/extra"
+      ];
+    };
+  });
+
+  mkDifConfig = cfg: {
+    inherit (cfg) name;
+    template = (cfg.template or "default") + ".dif";
+  } // cfg.extraConfig;
+
+  mkDifTemplate = name: cfg: pkgs.writeText "${name}.dif" (builtins.toJSON cfg);
+
+  defaultDif = pkgs.runCommand "default.dif" {} ''
+    # Overrides with provided default dif with extra json from
+    # cfg.templates.default.
+    ${pkgs.jq}/bin/jq -s '.[0] * .[1]'     \
+        ${pkgs.irati.rinad.out}/etc/default.dif \
+        ${pkgs.writeText "extra-default.dif" (builtins.toJSON cfg.templates.default or {})} \
+        > $out
+  '';
+
+  daMap = pkgs.writeText "da.map" (builtins.toJSON {
+    applicationToDIFMappings = [ ];
+  });
+
+  configs = [
+    configFile
+    defaultDif
+    daMap
+  ] ++ mapAttrsToList mkDifTemplate (filterAttrs (n: v: n != "default") cfg.templates);
+
+  configDirOld = pkgs.linkFarm "etc-rinad" (map (cfg: { inherit (cfg) name; path = cfg; }));
+  configDir = "/etc/irati";
+  etc = listToAttrs (map (cfg: nameValuePair "irati/${cfg.name}" { source = cfg; }) configs);
+
+in {
+  options = {
+    networking.rina.irati = {
+      enable = mkOption {
+        default = false;
+        description = ''
+          Enable the IRATI implementation of the Recursive Internet Architecture.
+        '';
+      };
+
+      pluginsPaths = mkOption {
+        type = types.listOf types.path;
+        default = [ ];
+        description = "A list of directories which contain ipcm plugins.";
+      };
+
+      templates = mkOption {
+        type = types.attrsOf types.unspecified;
+        default = { };
+        description = ''
+          DIF templates which will be converted to json .dif files.
+        '';
+      };
+
+      difs = mkOption {
+        type = types.listOf (types.submodule {
+          options = {
+            name = mkOption {
+              type = types.str;
+              description = ''
+                Name of the DIF.
+              '';
+            };
+
+            template = mkOption {
+              type = types.str;
+              default = "default";
+              description = ''
+                Name of one of the defined templates
+              '';
+            };
+
+            extraConfig = mkOption {
+              type = types.attrs;
+              default = { };
+              description = ''
+                Extra configuration attrs added to the DIF json.
+              '';
+            };
+          };
+        });
+        description = ''
+          The DIFs.
+        '';
+        default = [ ];
+        example = [
+          { name = "110";
+            template = "shim-eth-vlan";
+          }
+          { name = "normal.DIF";
+          }
+        ];
+      };
+
+      ipcps = mkOption {
+        type = types.listOf types.unspecified;
+        default = [];
+        example = [
+            {
+              apInstance = "1";
+              apName = "test-eth-vlan";
+              difName = "110";
+              type = "shim-eth-vlan";
+            }
+            {
+              apInstance = "1";
+              apName = "test1.IRATI";
+              difName = "normal.DIF";
+              difsToRegisterAt = [ "110" ];
+              type = "normal-ipc";
+            }
+        ];
+        description = ''
+          The IPC processes to create.
+        '';
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    environment.systemPackages = [ pkgs.irati.rina-tools ];
+
+    boot = {
+      kernelModules = [
+        "rina_irati_core"
+        "rina_default_plugin"
+        "normal-ipcp"
+        "shim-eth-vlan"
+        "shim-tcp-udp"
+      ];
+      extraModulePackages = [ kernel.irati ];
+    };
+
+    systemd.services.rina-ipcm = {
+      description = "RINA IPC Manager Daemon";
+
+      before = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+
+      serviceConfig = {
+        ExecStart = "${pkgs.irati.rinad}/bin/ipcm -c ${configDir}/ipcmanager.conf";
+        LogsDirectory = "irati";
+      };
+    };
+
+    powerManagement.resumeCommands = ''
+      ${config.systemd.package}/bin/systemctl try-restart rina-ipcm
+    '';
+
+    environment.etc = etc;
+  };
+
+  meta.maintainers = with lib.maintainers; [ rvl ];
+}
diff --git a/nixos/release.nix b/nixos/release.nix
index ae70b535a5e2..3d2bedd935f1 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -376,6 +376,7 @@ in rec {
   tests.quake3 = callTest tests/quake3.nix {};
   tests.rabbitmq = callTest tests/rabbitmq.nix {};
   tests.radicale = callTest tests/radicale.nix {};
+  tests.rina = callTest tests/rina.nix {};
   tests.rspamd = callSubTests tests/rspamd.nix {};
   tests.runInMachine = callTest tests/run-in-machine.nix {};
   tests.rxe = callTest tests/rxe.nix {};
diff --git a/nixos/tests/irati.nix b/nixos/tests/irati.nix
new file mode 100644
index 000000000000..3ce5f4b1e96b
--- /dev/null
+++ b/nixos/tests/irati.nix
@@ -0,0 +1,114 @@
+{ system ? builtins.currentSystem }:
+
+with import ../lib/testing.nix { inherit system; };
+with pkgs.lib;
+
+let
+  testCases = {
+    console = {
+      name = "IPCM-Console";
+      machine = { config, pkgs, ... }: {
+        networking.rina.irati.enable = true;
+        environment.systemPackages = [ pkgs.socat ];
+      };
+      testScript = ''
+        startAll;
+        $machine->waitForUnit("network.target");
+        $machine->succeed("echo show-dif-templates | socat - UNIX:/var/run/ipcm-console.sock | grep normal-ipc");
+      '';
+    };
+
+    dif-over-vlan = let
+      mkSystem = n: { config, pkgs, ... }: with pkgs.lib; {
+        boot.extraModprobeConfig = ''
+          options rina_irati_core irati_verbosity=7
+        '';
+        networking = {
+          firewall.enable = false;
+          useDHCP = false;
+          localCommands = ''
+            ip link set dev eth1 up
+            ip link set dev eth1.100 up
+          '';
+          vlans."eth1.100" = {
+            id = 100;
+            interface = "eth1";
+          };
+          rina.irati = {
+            enable = true;
+            difs = [
+              { name = "100";
+                template = "shimeth.system${toString n}.100";
+              }
+              { name = "Normal.DIF"; }
+            ];
+            ipcps = [
+              { apInstance = "1";
+                apName = "eth.1.IPCP";
+                difName = "100";
+              }
+              { apInstance = "1";
+                apName = "Normal.${toString n}.IPCP";
+                difName = "Normal.DIF";
+                difsToRegisterAt = [ "100" ];
+              }
+            ];
+            templates = {
+              "shimeth.system${toString n}.100" = {
+                configParameters.interface-name = "eth1";
+                difType = "shim-eth-vlan";
+              };
+              "default" = {
+                knownIPCProcessAddresses = [
+                  { address = 18;
+                    apInstance = "1";
+                    apName = "Normal.2.IPCP";
+                  }
+                  { address = 17;
+                    apInstance = "1";
+                    apName = "Normal.1.IPCP";
+                  }
+                ];
+              };
+            };
+          };
+        };
+        systemd.services.rina-echo-time = {
+          description = "RINA echo time server";
+          serviceConfig.ExecStart = "${pkgs.irati.rina-tools}/bin/rina-echo-time -l";
+        };
+      };
+    in {
+      name = "DIF-over-VLAN";
+      nodes.system1 = mkSystem 1;
+      nodes.system2 = mkSystem 2;
+      testScript = { nodes, ... }:
+        ''
+          startAll;
+
+          $system1->waitForUnit("network.target");
+          $system2->waitForUnit("network.target");
+
+          # set up address
+          print $system1->succeed("irati-ctl list-ipcps") . "\n";
+
+          print $system1->succeed("irati-ctl enroll-to-dif 2 Normal.DIF 100") . "\n";
+          # $res =~ /DIF enrollment succesfully completed/ or die $res;
+
+          print "system1" . $system1->succeed("irati-ctl list-ipcps") . "\n";
+          print "system2" . $system2->succeed("irati-ctl list-ipcps") . "\n";
+
+          # Test echo
+          $system2->succeed("systemctl start rina-echo-time");
+          $system2->waitForUnit("rina-echo-time.service");
+          $system1->succeed("sleep 1 && rina-echo-time -c 5");
+        '';
+    };
+  };
+
+in mapAttrs (const (attrs: makeTest (attrs // {
+  name = "${attrs.name}-rina";
+  meta = with pkgs.stdenv.lib.maintainers; {
+    maintainers = [ rvl ];
+  };
+}))) testCases
