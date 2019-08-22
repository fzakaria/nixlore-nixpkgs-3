From: "Scriptkiddi" <fritz@otlinghaus.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/dynomite: init module
Date: Thu, 22 Aug 2019 11:06:49 +0000
Message-ID: <67243.patch.3ae55a270016@nixpkgs.nixlore.dev>
In-Reply-To: <67243@nixpkgs.nixlore.dev>
References: <67243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67243/commits/3ae55a2700168e01a7833016a040ab3ed40175bd
X-GitHub-Login: Scriptkiddi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix               |  1 +
 nixos/modules/services/cluster/dynomite.nix | 62 +++++++++++++++++++++
 nixos/tests/all-tests.nix                   |  1 +
 nixos/tests/dynomite.nix                    | 35 ++++++++++++
 4 files changed, 99 insertions(+)
 create mode 100644 nixos/modules/services/cluster/dynomite.nix
 create mode 100644 nixos/tests/dynomite.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 9f9bf3bc5329..577cb1739859 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -237,6 +237,7 @@
   ./services/backup/tsm.nix
   ./services/backup/zfs-replication.nix
   ./services/backup/znapzend.nix
+  ./services/cluster/dynomite.nix
   ./services/cluster/hadoop/default.nix
   ./services/cluster/k3s/default.nix
   ./services/cluster/kubernetes/addons/dns.nix
diff --git a/nixos/modules/services/cluster/dynomite.nix b/nixos/modules/services/cluster/dynomite.nix
new file mode 100644
index 000000000000..9b5812b8a3ce
--- /dev/null
+++ b/nixos/modules/services/cluster/dynomite.nix
@@ -0,0 +1,62 @@
+{ config, pkgs, lib, ... }:
+
+with lib;
+let
+  cfg = config.services.dynomite;
+  local_redis = any (value: value == "127.0.0.1:${toString config.services.redis.port}:1") cfg.settings.dyn_o_mite.servers;
+  configFile = pkgs.runCommand "dynomite.yaml" {} ''echo '${builtins.toJSON cfg.settings}' | ${pkgs.yq}/bin/yq -y . > $out'';
+in {
+  options = {
+    services.dynomite = {
+      enable = mkEnableOption "dynomite server";
+      settings = mkOption {
+        type = types.attrs;
+        default = {
+          dyn_o_mite = {
+            listen = "127.0.0.1:8102";
+            dyn_listen =  "127.0.0.1:8101";
+            tokens =  "101134286";
+            servers = [ "127.0.0.1:${toString config.services.redis.port}:1" ];
+            data_store = 0;
+            mbuf_size = 16384;
+            max_msgs = 300000;
+          };
+        };
+        description = ''
+          Configuration for dynomite, see <link xlink:href="https://github.com/Netflix/dynomite"/>
+        '';
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+
+    services.redis.enable = lib.mkDefault local_redis;
+
+    systemd.services.dynomite = {
+      description = "Dynomite";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ] ++ lib.optional local_redis "redis.service";
+      requires = lib.optional local_redis "redis.service";
+
+      serviceConfig = {
+        DynamicUser = true;
+        Restart = "on-failure";
+        RestartSec = 2;
+        TimeoutStopSec = 5;
+        StartLimitInterval = 0;
+        PrivateTmp = true;
+        PrivateDevices = true;
+        CapabilityBoundingSet = "CAP_NET_BIND_SERVICE CAP_SETGID CAP_SETUID";
+        NoNewPrivileges = true;
+        ExecStartPre = "${pkgs.dynomite}/bin/dynomite --test-conf --conf-file=${configFile}";
+        ExecStart = "${pkgs.dynomite}/bin/dynomite --conf-file=${configFile}";
+        ProtectSystem = "full";
+        ProtectHome = true;
+        RestrictAddressFamilies = "AF_UNIX AF_INET AF_INET6";
+        LimitNOFILE = 16384;
+        TasksMax = 8192;
+      };
+    };
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 47ca015632c7..fedf67bf77ca 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -81,6 +81,7 @@ in
   documize = handleTest ./documize.nix {};
   dokuwiki = handleTest ./dokuwiki.nix {};
   dovecot = handleTest ./dovecot.nix {};
+  dynomite = handleTest ./dynomite.nix {};
   # ec2-config doesn't work in a sandbox as the simulated ec2 instance needs network access
   #ec2-config = (handleTestOn ["x86_64-linux"] ./ec2.nix {}).boot-ec2-config or {};
   ec2-nixops = (handleTestOn ["x86_64-linux"] ./ec2.nix {}).boot-ec2-nixops or {};
diff --git a/nixos/tests/dynomite.nix b/nixos/tests/dynomite.nix
new file mode 100644
index 000000000000..7a793c69c242
--- /dev/null
+++ b/nixos/tests/dynomite.nix
@@ -0,0 +1,35 @@
+import ./make-test.nix ({ pkgs, lib, ... }: {
+  name = "dynomite";
+  meta.maintainers = [ lib.maintainers.Scriptkiddi ];
+
+  machine =
+    { ... }:
+    {
+      virtualisation.memorySize = 1024;
+      environment.systemPackages = with pkgs; [ redis dynomite ];
+      services.dynomite = {
+        enable = true;
+        settings = {
+          dyn_o_mite = {
+            listen = "127.0.0.1:8102";
+            dyn_listen = "127.0.0.1:8101";
+            tokens = "101134286";
+            servers = [
+              "127.0.0.1:6379:1"
+              ];
+            data_store =  0;
+            mbuf_size = 16384;
+            max_msgs = 300000;
+          };
+        };
+      };
+    };
+
+  testScript = ''
+    startAll()
+    machine.wait_for_unit('redis.service')
+    machine.wait_for_unit('dynomite.service')
+    machine.succeed('redis-cli -p 8102 ping')
+    machine.succeed('dynomite --test-conf -c $(systemctl cat dynomite | grep ExecStart | cut -d"=" -f3) ')
+  '';
+})
