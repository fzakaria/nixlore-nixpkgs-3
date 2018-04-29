From: "Rodney Lorrimar" <dev@rodney.id.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/networking.rina.rlite: add module
Date: Sun, 29 Apr 2018 23:01:46 +0000
Message-ID: <39691.patch.7d2d2aab5ccf@nixpkgs.nixlore.dev>
In-Reply-To: <39691@nixpkgs.nixlore.dev>
References: <39691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39691/commits/7d2d2aab5ccf9592c3256e629cf4eb751d60132d
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix               |   1 +
 nixos/modules/services/networking/rlite.nix | 270 ++++++++++++++++++++
 nixos/release.nix                           |   1 +
 nixos/tests/rlite.nix                       | 165 ++++++++++++
 4 files changed, 437 insertions(+)
 create mode 100644 nixos/modules/services/networking/rlite.nix
 create mode 100644 nixos/tests/rlite.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 7500b8030fa6..cc078bd89f77 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -547,6 +547,7 @@
   ./services/networking/rdnssd.nix
   ./services/networking/redsocks.nix
   ./services/networking/resilio.nix
+  ./services/networking/rlite.nix
   ./services/networking/rpcbind.nix
   ./services/networking/rxe.nix
   ./services/networking/sabnzbd.nix
diff --git a/nixos/modules/services/networking/rlite.nix b/nixos/modules/services/networking/rlite.nix
new file mode 100644
index 000000000000..1ca23d2438fc
--- /dev/null
+++ b/nixos/modules/services/networking/rlite.nix
@@ -0,0 +1,270 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  kernel = config.boot.kernelPackages;
+
+  cfg = config.networking.rina.rlite;
+
+  initScript = concatMapStringsSep "\n" (cmd: "rlite-ctl ${cmd}") (
+    ["reset"]
+    ++ concatMap ipcpSetup cfg.ipcps
+    ++ concatLists (mapAttrsToList difSetup cfg.difs)
+    ++ concatMap (ipcp: with ipcp; map (ipcpRegister apName) registerAt) cfg.ipcps
+    ++ concatMap (ipcp: with ipcp; optional enrollerEnable "ipcp-enroller-enable ${escapeShellArg apName}") cfg.ipcps
+    ++ concatMap (ipcp: with ipcp; map (ipcpEnroll apName) enrollments) cfg.ipcps
+  );
+
+  ipcpSetup = ipcp: with ipcp; [
+    "ipcp-create ${escapeShellArg apName} ${type} ${escapeShellArg difName}"
+    ] ++ (mapAttrsToList (ipcpConfig apName) params);
+
+  ipcpConfig = apName: paramName: paramValue:
+    "ipcp-config ${escapeShellArg apName} ${escapeShellArg paramName} ${escapeShellArg paramValue}";
+
+  ipcpRegister = apName: difName: "ipcp-register ${escapeShellArg apName} ${escapeShellArg difName}";
+
+  difSetup = difName: dif: with dif;
+    mapAttrsToList (difPolicyMod difName) policy ++
+    concatLists (mapAttrsToList (difPolicyParams difName) policyParams);
+
+  difPolicyMod = difName: componentName: policyName:
+    "dif-policy-mod ${escapeShellArgs [ difName componentName policyName ]}";
+  difPolicyParams = difName: componentName: params: flip mapAttrsToList params
+    (name: value: "dif-policy-param-mod ${escapeShellArgs [ difName componentName name value ]}");
+
+  ipcpEnroll = apName: enroll: with enroll;
+    "ipcp-enroll-retry ${escapeShellArgs ([ apName difName supportDIFName ] ++ optional (neighbourIPCPName != null) neighbourIPCPName)}";
+
+in {
+  options = {
+    networking.rina.rlite = {
+      enable = mkOption {
+        default = false;
+        description = ''
+          Enable the rlite implementation of the Recursive Internet Architecture.
+        '';
+      };
+
+      logLevel = mkOption {
+        type = types.enum [ "QUIET" "WARN" "INFO" "DBG" "VERY" ];
+        default = "DBG";
+        description = ''
+          Verbosity level of the userspace IPC processes daemon.
+        '';
+      };
+
+      initCommands = mkOption {
+        type = types.lines;
+        default = "";
+        example = "text=anything; echo You can put $text here.";
+        description = ''
+          Shell commands to be executed just after starting the
+          <literal>rlite-uipcps</literal> systemd service.
+        '';
+      };
+
+      difs = mkOption {
+        type = types.attrsOf (types.submodule {
+          options = {
+            # name = mkOption {
+            #   type = types.str;
+            #   description = ''
+            #     Name of the N-DIF under specification.
+            #   '';
+            # };
+
+            lowerDIFs = mkOption {
+              type = types.listOf types.str;
+              description = ''
+                Names of the N-1-DIFs (lower DIFs).
+              '';
+            };
+
+            policy = mkOption {
+              type = types.attrsOf types.str;
+              description = ''
+                Policy name for each component.
+              '';
+              example = { addralloc = "static"; };
+              default = { };
+            };
+
+            policyParams = mkOption {
+              type = with types; attrsOf (attrsOf (either bool (either int str)));
+              description = ''
+                Policy parameters for each component.
+              '';
+              example = { enrollment.keepalive = 10; };
+              default = { };
+            };
+          };
+        });
+        description = ''
+          Information about how this node participates in a specific N-DIF.
+          It is used to specify what N-1 (lower) DIFs are used by the
+          node to participate in the N-DIF.
+        '';
+        default = { };
+        example = {
+          "110".lowerDIFs = [ "normal.DIF" ];
+        };
+      };
+
+      ipcps = mkOption {
+        type = types.listOf (types.submodule {
+          options = {
+            apName = mkOption {
+              type = types.str;
+              description = ''
+                Name of the application process.
+              '';
+            };
+
+            type = mkOption {
+              type = types.str;
+              description = ''
+                Type of DIF to create.
+              '';
+            };
+
+            difName = mkOption {
+              type = types.str;
+              description = ''
+                Name of the DIF to create.
+              '';
+            };
+
+            params = mkOption {
+              type = types.attrsOf types.str;
+              default = {};
+              description = ''
+                Configuration parameters for the IPC process.
+              '';
+            };
+
+            registerAt = mkOption {
+              type = types.listOf types.str;
+              default = [];
+              example = [ "110" ];
+              description = ''
+                Names of DIFs to register this IPC process to.
+              '';
+            };
+
+            enrollerEnable = mkOption {
+              type = types.bool;
+              default = false;
+              description = ''
+                Enable this IPC process to act as enroller for its DIF.
+                This is needed for the first IPCP of a DIF, that does
+                not enroll to another IPCP.
+              '';
+            };
+
+            enrollments = mkOption {
+              type = types.listOf (types.submodule {
+                options = {
+                  difName = mkOption {
+                    type = types.str;
+                    description = ''
+                      Name of the DIF to enroll the IPCP into.
+                    '';
+                  };
+
+                  supportDIFName = mkOption {
+                    type = types.str;
+                    description = ''
+                      Name of the DIF that supports this enrolment.
+                    '';
+                  };
+
+                  neighbourIPCPName = mkOption {
+                    type = types.nullOr types.str;
+                    default = null;
+                    description = ''
+                      Name of the neighbour IPC process.
+                    '';
+                  };
+                };
+              });
+              default = [];
+              example = [
+                { difName = "normal.DIF";
+                  supportDIFName = "ethAB.DIF";
+                  neighbourIPCPName = "normal.b.IPCP";
+                }
+              ];
+              description = ''
+                The enrollments of this IPC process.
+              '';
+            };
+          };
+        });
+        default = [];
+        example = [
+          { apName = "ethAB.IPCP";
+            type = "shim-eth";
+            difName = "ethAB.DIF";
+          }
+          { apName = "b.IPCP";
+            type = "normal";
+            difName = "n.DIF";
+          }
+        ];
+        description = ''
+          The IPC processes to create.
+        '';
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    environment.systemPackages = [ pkgs.rlite ];
+
+    boot = {
+      kernelModules = [
+		    "rlite"
+		    "rlite-normal"
+		    "rlite-shim-eth"
+      ];
+      extraModulePackages = [ kernel.rlite ];
+    };
+
+    systemd.services = {
+      rlite-uipcps = {
+        description = "RINA userspace IPC processes daemon";
+
+        before = [ "network.target" ];
+        wantedBy = [ "network.target" ];
+
+        serviceConfig = {
+          ExecStart = "${pkgs.rlite}/bin/rlite-uipcps";
+        };
+      };
+
+      rlite-setup-commands = {
+        description = "Configuration commands for rlite-uipcps.";
+        before = [ "network.target" ];
+        wantedBy = [ "network.target" ];
+        after = [ "network-local-commands.service" "rlite-uipcps.service" ];
+        unitConfig.ConditionCapability = "CAP_NET_ADMIN";
+        path = [ pkgs.rlite ];
+        serviceConfig.Type = "oneshot";
+        serviceConfig.RemainAfterExit = true;
+        script = ''
+          set -xe
+
+          # Configure rlite IPC processes.
+          ${initScript}
+
+          # Run any user-specified commands.
+          ${cfg.initCommands}
+        '';
+      };
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ rvl ];
+}
diff --git a/nixos/release.nix b/nixos/release.nix
index 3d2bedd935f1..b7dda5ad572e 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -377,6 +377,7 @@ in rec {
   tests.rabbitmq = callTest tests/rabbitmq.nix {};
   tests.radicale = callTest tests/radicale.nix {};
   tests.rina = callTest tests/rina.nix {};
+  tests.rlite = callTest tests/rlite.nix {};
   tests.rspamd = callSubTests tests/rspamd.nix {};
   tests.runInMachine = callTest tests/run-in-machine.nix {};
   tests.rxe = callTest tests/rxe.nix {};
diff --git a/nixos/tests/rlite.nix b/nixos/tests/rlite.nix
new file mode 100644
index 000000000000..4f7c1fb95534
--- /dev/null
+++ b/nixos/tests/rlite.nix
@@ -0,0 +1,165 @@
+{ system ? builtins.currentSystem }:
+
+with import ../lib/testing.nix { inherit system; };
+with pkgs.lib;
+
+let
+  mkDemo = eths: difs: let
+    longest = foldr max 0 (map (d: length d.difs) difs);
+    enroller = (findFirst (d: (length d.difs) == longest) { node = ""; } difs).node;
+  in listToAttrs (imap1 (num: name: {
+    name = name;
+    value = mkDemoSystem name num (name == enroller) eths difs;
+  }) (unique (concatMap (e: e.nodes) eths)));
+
+  mkDemoSystem = node: num: enroller: eths: difs: { config, pkgs, ... }: with pkgs.lib; let
+    nodeEths = filter (eth: elem node eth.nodes) (enumerate eths);
+    nodeDIFs = filter (dif: dif.node == node) difs;
+    difExt = name: name + ".DIF";
+    ipcpExt = name: toString name + ".IPCP";
+    enumerate = imap1 (i: x: x // { inherit i; });
+    numberOf = x: xs: findFirst (i: i > 0) 0 (imap1 (i: v: if v == x then i else 0) xs);
+  in {
+    virtualisation.vlans = range 1 (length nodeEths);
+    networking = {
+      firewall.enable = false;
+      useDHCP = false;
+      localCommands = concatStringsSep "\n" (imap1 (i: eth: "ip link set dev eth${toString i} up") nodeEths);
+      rina.rlite = {
+        enable = true;
+        difs = listToAttrs (map (dif: {
+          name = difExt dif.name;
+          value = {
+            lowerDIFs = map difExt dif.difs;
+            policyParams.addralloc.nack-wait-secs = 1;
+            policyParams.enrollment.keepalive = 10;
+          };
+        }) nodeDIFs);
+        ipcps =
+          map (eth: with eth; {
+            type = "shim-eth";
+            apName = "${name}.${ipcpExt num}";
+            difName = difExt name;
+            params.netdev = "eth${toString (numberOf eth.name (map (e: e.name) nodeEths))}";
+          }) nodeEths ++
+          map (dif: with dif; {
+            type = "normal";
+            apName = "${name}.${ipcpExt num}";
+            difName = difExt name;
+            registerAt = map (eth: difExt eth.name) nodeEths;
+            enrollerEnable = enroller;
+          }) nodeDIFs;
+      };
+    };
+    systemd.services.rina-echo-async = {
+      description = "RINA echo server";
+      serviceConfig.ExecStart = "${pkgs.rlite}/bin/rina-echo-async -z rina-echo-async.${node} -l -d ${(head nodeDIFs).name}.DIF";
+    };
+    systemd.services.rinaperf = {
+      description = "RINA network throughput and latency performance measurement";
+      serviceConfig.ExecStart = "${pkgs.rlite}/bin/rinaperf -z rinaperf.${node} -l -d ${(head nodeDIFs).name}.DIF";
+    };
+  };
+
+  testCases = {
+    console = {
+      name = "uipcps-connection";
+      machine = { config, pkgs, ... }: {
+        networking.rina.rlite.enable = true;
+      };
+      testScript = ''
+        startAll;
+        $machine->waitForUnit("network.target");
+        $machine->succeed("rlite-ctl ipcps-show");
+      '';
+    };
+
+    # Basic test with two nodes and eth shim
+    shim-eth-dif-echo-2 = let
+      eths = [ { name = "ethAB"; nodes = [ "a" "b" ]; } ];
+      difs = [ { name = "normal"; node = "a"; difs = [ "ethAB" ]; }
+               { name = "normal"; node = "b"; difs = [ "ethAB" ]; } ];
+    in {
+      name = "shim-eth-dif-echo-2";
+      nodes = mkDemo eths difs;
+      testScript = { nodes, ... }:
+        ''
+          startAll;
+
+          $a->waitForUnit("network.target");
+          $b->waitForUnit("network.target");
+
+          print $b->succeed("rlite-ctl ipcp-enroll-retry normal.2.IPCP normal.DIF ethAB.DIF normal.1.IPCP") . "\n";
+
+          print $a->succeed("rlite-ctl ipcps-show; rlite-ctl flows-show") . "\n";
+
+          # Test echo
+          $a->succeed("systemctl start rina-echo-async");
+          $a->waitForUnit("rina-echo-async.service");
+          print $b->succeed("rina-echo-async -z rina-echo-async.a -d normal.DIF") . "\n";
+        '';
+    };
+
+    # Three nodes
+    shim-eth-dif-echo-3 = let
+      eths = [ { name = "rb1"; nodes = [ "a" "b" ]; }
+               { name = "rb2"; nodes = [ "b" "c" ]; } ];
+      difs = [ { name = "n1"; node = "a"; difs = [ "rb1" ]; }
+               { name = "n1"; node = "b"; difs = [ "rb1" "rb2" ]; }
+               { name = "n1"; node = "c"; difs = [ "rb2" ]; } ];
+    in {
+      name = "shim-eth-dif-echo-3";
+      nodes = mkDemo eths difs;
+      testScript = { nodes, ... }:
+        ''
+          startAll;
+
+          $a->waitForUnit("network.target");
+          $b->waitForUnit("network.target");
+          $c->waitForUnit("network.target");
+
+          print $a->succeed("rlite-ctl ipcp-enroll-retry n1.1.IPCP n1.DIF rb1.DIF n1.2.IPCP") . "\n";
+          print $c->succeed("rlite-ctl ipcp-enroll-retry n1.3.IPCP n1.DIF rb2.DIF n1.2.IPCP") . "\n";
+
+          print $b->succeed("rlite-ctl ipcps-show; rlite-ctl flows-show") . "\n";
+
+          # Echo server
+          $a->succeed("systemctl start rina-echo-async");
+          $a->waitForUnit("rina-echo-async.service");
+
+          # Test echo
+          print $c->succeed("rina-echo-async -z rina-echo-async.a -d n1.DIF") . "\n";
+        '';
+    };
+
+    rinaperf = let
+      eths = [ { name = "ethAB"; nodes = [ "a" "b" ]; } ];
+      difs = [ { name = "normal"; node = "a"; difs = [ "ethAB" ]; }
+               { name = "normal"; node = "b"; difs = [ "ethAB" ]; } ];
+    in {
+      name = "rinaperf";
+      nodes = mkDemo eths difs;
+      testScript = { nodes, ... }:
+        ''
+          startAll;
+
+          $a->waitForUnit("network.target");
+          $b->waitForUnit("network.target");
+
+          $b->succeed("rlite-ctl ipcp-enroll-retry normal.2.IPCP normal.DIF ethAB.DIF normal.1.IPCP");
+
+          # Start rinaperf server
+          $b->succeed("systemctl start rinaperf");
+          $b->waitForUnit("rinaperf.service");
+          # fixme: fails
+          print $a->execute("rinaperf -p 3 -t ping -d normal.DIF") . "\n";
+        '';
+    };
+  };
+
+in mapAttrs (const (attrs: makeTest (attrs // {
+  name = "${attrs.name}-rlite";
+  meta = with pkgs.stdenv.lib.maintainers; {
+    maintainers = [ rvl ];
+  };
+}))) testCases
