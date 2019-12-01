From: "Oleksii Filonenko" <brightone@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] knockd: WIP: add module and test
Date: Sun, 01 Dec 2019 17:10:23 +0000
Message-ID: <74793.patch.51a483525028@nixpkgs.nixlore.dev>
In-Reply-To: <74793@nixpkgs.nixlore.dev>
References: <74793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74793/commits/51a483525028584512f4f0cc0d6168e0bb42b7e8
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix              |   1 +
 nixos/modules/services/security/knockd.nix | 142 +++++++++++++++++++++
 nixos/tests/all-tests.nix                  |   1 +
 nixos/tests/knockd.nix                     |  60 +++++++++
 4 files changed, 204 insertions(+)
 create mode 100644 nixos/modules/services/security/knockd.nix
 create mode 100644 nixos/tests/knockd.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 076e1654818a..6f1a96b0deab 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -759,6 +759,7 @@
   ./services/security/haveged.nix
   ./services/security/hologram-server.nix
   ./services/security/hologram-agent.nix
+  ./services/security/knockd.nix
   ./services/security/munge.nix
   ./services/security/nginx-sso.nix
   ./services/security/oauth2_proxy.nix
diff --git a/nixos/modules/services/security/knockd.nix b/nixos/modules/services/security/knockd.nix
new file mode 100644
index 000000000000..6cfcbb3f9338
--- /dev/null
+++ b/nixos/modules/services/security/knockd.nix
@@ -0,0 +1,142 @@
+{ config, lib, pkgs, ... }:
+with lib;
+let
+  cfg = config.services.knockd;
+  description = "knockd - a port knocking daemon";
+
+  knockOptions = {
+    options = with types; {
+      sequence = mkOption {
+        type = str;
+        description = "Specify the sequence of ports in the special knock.";
+        example = "7000,8000,9000";
+      };
+
+      one_time_sequences = mkOption {
+        type = path;
+        description = "File containing the one time sequences to be used.";
+      };
+
+      seq_timeout = mkOption {
+        type = int;
+        description = "Time to wait for a sequence to complete in seconds.";
+        example = 10;
+      };
+
+      tcpflags = mkOption {
+        type = str;
+        description = ''
+          Only pay attention to packets that have this flag set. When using TCP
+          flags, knockd will IGNORE tcp packets that don't match the flags.
+          This is different than the normal behavior, where an incorrect packet
+          would invalidate the entire knock, forcing the client to start over.
+          Using "TCPFlags = syn" is useful if you are testing over an SSH
+          connection, as the SSH traffic will usually interfere with (and thus
+          invalidate) the knock.
+        '';
+      };
+
+      target = mkOption {
+        type = str;
+        description = ''
+          Use the specified IP address instead of the pre-determined address.
+        '';
+      };
+
+      start_command = mkOption {
+        type = str;
+        description = ''
+          Specify the command to be executed when a client makes the correct
+          port-knock. All instances of %IP% will be replaced with the knocker's
+          IP address.
+        '';
+      };
+
+      cmd_timeout = mkOption {
+        default = null;
+        type = nullOr str;
+        description = ''
+          Time to wait (in seconds) between Start_Command and Stop_Command.
+          This directive is optional, only required if Stop_Command is used.
+        '';
+      };
+
+      stop_command = mkOption {
+        default = null;
+        type = nullOr str;
+        description = ''
+          Specify the command to be executed when Cmd_Timeout seconds have
+          passed since Start_Command has been executed. All instances of %IP%
+          will be replaced with the knocker's IP address.
+        '';
+      };
+    };
+  };
+
+  fullConfig = { inherit (cfg) options; } // cfg.knocks;
+  knockdConf = pkgs.writeText "knockd.conf" (generators.toINI { } fullConfig);
+in {
+  options.services.knockd = {
+    enable = mkEnableOption description;
+
+    extraPackages = mkOption {
+      default = with pkgs; [ iptables iproute ];
+      type = with types; listOf package;
+      description = "Extra packages to add to PATH.";
+    };
+
+    options = mkOption {
+      type = types.submodule {
+        options = {
+          useSyslog = mkEnableOption "logging messages through syslog()";
+
+          logfile = mkOption {
+            default = /var/log/knockd.log;
+            type = types.path;
+          };
+
+          pidfile = mkOption {
+            default = /var/run/knockd.pid;
+            type = types.path;
+          };
+
+          interface = mkOption {
+            default = "eth0";
+            type = types.str;
+          };
+        };
+      };
+      description = "Global directives for knockd configuration.";
+    };
+
+    knocks = mkOption {
+      type = with types; attrsOf (submodule knockOptions);
+      description = "Knock/event sets for knockd.";
+    };
+  };
+
+  ###### implementation
+
+  config = mkIf cfg.enable {
+    environment.systemPackages = with pkgs; [ knock ] ++ cfg.extraPackages;
+
+    environment.etc."knockd.conf".source = knockdConf;
+
+    systemd.services.knockd = {
+      inherit description;
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ];
+
+      restartTriggers = [ knockdConf ];
+      path = cfg.extraPackages;
+
+      unitConfig.Documentation = "man:knockd(1)";
+
+      serviceConfig = {
+        ExecStart = "${pkgs.knock}/bin/knockd";
+        Restart = "always";
+        PIDFile = cfg.options.pidfile;
+      };
+    };
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index df65ef249e8a..6fe7f5a78fe2 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -132,6 +132,7 @@ in
   kernel-lts = handleTest ./kernel-lts.nix {};
   kernel-testing = handleTest ./kernel-testing.nix {};
   keymap = handleTest ./keymap.nix {};
+  knockd = handleTest ./knockd.nix {};
   knot = handleTest ./knot.nix {};
   kubernetes.dns = handleTestOn ["x86_64-linux"] ./kubernetes/dns.nix {};
   # kubernetes.e2e should eventually replace kubernetes.rbac when it works
diff --git a/nixos/tests/knockd.nix b/nixos/tests/knockd.nix
new file mode 100644
index 000000000000..7d3015376faf
--- /dev/null
+++ b/nixos/tests/knockd.nix
@@ -0,0 +1,60 @@
+import ./make-test-python.nix ({ pkgs, ... }:
+  let address = "192.168.3.1";
+  in {
+    name = "knockd";
+
+    nodes = {
+      knockd = { pkgs, ... }: {
+        imports = [ ../modules/profiles/minimal.nix ];
+
+        environment.systemPackages = with pkgs; [ iptables iproute ];
+
+        networking.interfaces.eth1.ipv4.addresses = [{
+          inherit address;
+          prefixLength = 24;
+        }];
+
+        services.sshd.enable = true;
+
+        services.knockd = {
+          enable = true;
+          options.interface = "eth1";
+          knocks = {
+            openSSH = {
+              sequence = "7000,8000,9000";
+              seq_timeout = 10;
+              tcpflags = "syn";
+              start_command = "iptables -A INPUT -s %IP% --dport 22 -j ACCEPT";
+            };
+            closeSSH = {
+              sequence = "9000,8000,7000";
+              seq_timeout = 10;
+              tcpflags = "syn";
+              start_command = "iptables -D INPUT -s %IP% --dport 22 -j ACCEPT";
+            };
+          };
+        };
+      };
+
+      knock = { pkgs, ... }: {
+        imports = [ ../modules/profiles/minimal.nix ];
+
+        environment.systemPackages = with pkgs; [ knock netcat-gnu ];
+      };
+    };
+
+    testScript = ''
+      start_all()
+      knockd.wait_for_unit("knockd.service")
+      knockd.wait_for_unit("sshd.service")
+      knock.wait_for_unit("multi-user.target")
+
+      with subtest("closing SSH port"):
+          knock.succeed("knock ${address} 9000 8000 7000")
+          knock.fail("nc -zv ${address} 22")
+
+      with subtest("opening SSH port"):
+          knock.succeed("knock ${address} 7000 8000 9000")
+          knock.succeed("nc -zv ${address} 22")
+    '';
+  })
