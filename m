From: "Arnold Krille" <arnold@arnoldarts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] seafile: Start a test
Date: Wed, 01 Jun 2016 15:06:59 +0000
Message-ID: <15900.patch.30bb7c570df7@nixpkgs.nixlore.dev>
In-Reply-To: <15900@nixpkgs.nixlore.dev>
References: <15900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15900/commits/30bb7c570df7d64535c10aed518feb02add438ab
X-GitHub-Login: h2horn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Start with a test to proof the seafile-server module works.

Also fix the first errors shown by the test.
---
 nixos/modules/services/networking/seafile.nix |  6 +-
 nixos/tests/seafile.nix                       | 76 +++++++++++++++++++
 2 files changed, 79 insertions(+), 3 deletions(-)
 create mode 100644 nixos/tests/seafile.nix

diff --git a/nixos/modules/services/networking/seafile.nix b/nixos/modules/services/networking/seafile.nix
index 7720b9224ffe..128dc09b6cff 100644
--- a/nixos/modules/services/networking/seafile.nix
+++ b/nixos/modules/services/networking/seafile.nix
@@ -161,12 +161,12 @@ in {
         User = "seafile";
         Group = "seafile";
         RuntimeDirectory = "seafile";
-        ExecStart = "${pkgs.seafile-server}/bin/seaf-server -F ${centralConfigDir} -c ${ccnetDir} -d ${seafileDataDir} -l ${logDir}/seafile.log -P ${runDir}/seafile.pid";
+        ExecStart = "${pkgs.seafile}/bin/seaf-server -F ${centralConfigDir} -c ${ccnetDir} -d ${seafileDataDir} -l ${logDir}/seafile.log -P ${runDir}/seafile.pid";
         PIDFile = "${runDir}/seafile.pid";
       };
       preStart = ''
         if [ ! -d "${seafileDataDir}" ]; then
-          ${pkgs.seafile-server}/bin/seaf-server-init -F ${centralConfigDir} \
+          ${pkgs.seafile}/bin/seaf-server-init -F ${centralConfigDir} \
             --seafile-dir ${seafileDataDir} --port ${toString cfg.seafilePort} --fileserver-port ${toString cfg.fileserverPort}
         fi
       '';
@@ -188,7 +188,7 @@ in {
         Group = "seafile";
         RuntimeDirectory = "seafile";
         WorkingDirectory = pkgs.seafile-seahub;
-        ExecStart = "${pkgs.seafile-seahub}/manage.py runfcgi host=127.0.0.1 port=8000 pidfile=${runDir}/seahub.pid outlog=${logDir}/seahub_access.log errlog=${logDir}/seahub_error.log";
+        ExecStart = "${pkgs.seafile-seahub}/manage.py runfcgi host=0.0.0.0 port=8000 pidfile=${runDir}/seahub.pid outlog=${logDir}/seahub_access.log errlog=${logDir}/seahub_error.log";
         PIDFile = "${runDir}/seahub.pid";
       };
       preStart = ''
diff --git a/nixos/tests/seafile.nix b/nixos/tests/seafile.nix
new file mode 100644
index 000000000000..cbed886fd929
--- /dev/null
+++ b/nixos/tests/seafile.nix
@@ -0,0 +1,76 @@
+# This test runs seafile (and checks if it works)
+
+import ./make-test.nix ({ pkgs, ...} : {
+  name = "seafile";
+  meta = with pkgs.stdenv.lib.maintainers; {
+    maintainers = [ ];
+  };
+
+  nodes = {
+    seafile = { config, pkgs, ... }: {
+      virtualisation.memorySize = 512;
+      services.seafile = {
+        enable = true;
+        serviceUrl = "http://seafile";
+      };
+      networking.firewall = {
+        allowedTCPPorts = [ 8000 ];
+      };
+      /*services.gitlab.databasePassword = "gitlab";*/
+      /*systemd.services.gitlab.serviceConfig.TimeoutStartSec = "10min";*/
+    };
+    client = { config, pkgs, ...}: {
+      virtualisation.memorySize = 256;
+
+      environment.systemPackages = [ pkgs.seafile ];
+    };
+  };
+
+  testScript = ''
+    $seafile->start();
+    $client->start();
+
+    subtest "startup", sub {
+      $seafile->waitForUnit("ccnet.service");
+      $seafile->waitForUnit("seafile.service");
+      $seafile->waitForUnit("seahub.service");
+
+      #$seafile->execute("systemctl status -n 300 -l ccnet >&2");
+      #$seafile->execute("cat /var/lib/seafile/log/ccnet.log >&2");
+
+      #$seafile->execute("systemctl status -n 300 -l seafile >&2");
+      #$seafile->execute("cat /var/lib/seafile/log/seafile.log >&2");
+
+      $seafile->execute("systemctl status -n 300 -l seahub >&2");
+      $seafile->execute("ls -la /var/lib/seafile/log/ >&2");
+      $seafile->execute("cat /var/lib/seafile/log/seahub_error.log >&2");
+      $seafile->execute("cat /var/lib/seafile/log/seahub_access.log >&2");
+    };
+
+    subtest "server side accessible", sub {
+      $seafile->execute("netstat -l -n >&2");
+
+      $seafile->execute("curl -f -m 1 http://seafile >&2");
+      $seafile->execute("curl -f -m 1 http://seafile:8082 >&2");
+      $seafile->execute("curl -f -m 1 http://seafile:8000/ >&2");
+      $seafile->execute("curl -f -m 1 http://localhost:8000/ >&2");
+
+      $seafile->execute("ls -la /var/lib/seafile/log/ >&2");
+      $seafile->execute("cat /var/lib/seafile/log/seahub_error.log >&2");
+      $seafile->execute("cat /var/lib/seafile/log/seahub_access.log >&2");
+    };
+
+    $client->waitForUnit("default.target");
+
+    $client->succeed("seaf-cli --help >&2");
+    $client->succeed("seaf-cli init --help >&2");
+    $client->succeed("seaf-cli init -d . >&2");
+    $client->succeed("seaf-cli start >&2");
+
+    #$client->succeed("seaf-cli config --help >&2");
+    $client->succeed("seaf-cli list-remote --help >&2");
+    #$client->execute("seaf-cli list-remote -s http://seafile:8000 -u admin -p seafile_password >&2");
+
+    #$client->succeed("seaf-cli create -s http://seafile:8000 -n test01 -u admin -p seafile_password -t \"first test library\" >&2");
+  '';
+})
