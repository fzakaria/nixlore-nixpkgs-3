From: "Christian Theune" <ct@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] More basic monitoring checks.
Date: Tue, 26 Apr 2016 09:00:45 +0000
Message-ID: <14995.patch.07613541b8f0@nixpkgs.nixlore.dev>
In-Reply-To: <14995@nixpkgs.nixlore.dev>
References: <14995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14995/commits/07613541b8f039450e0ce1dd7b8d1fd2c249bfcd
X-GitHub-Login: plumps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../flyingcircus/services/sensu/client.nix    | 32 ++++++++++++++++++-
 1 file changed, 31 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/flyingcircus/services/sensu/client.nix b/nixos/modules/flyingcircus/services/sensu/client.nix
index 7861d7d7e672..b99c0aa6e5e8 100644
--- a/nixos/modules/flyingcircus/services/sensu/client.nix
+++ b/nixos/modules/flyingcircus/services/sensu/client.nix
@@ -7,6 +7,15 @@ let
 
   cfg = config.flyingcircus.services.sensu-client;
 
+  check_timer = writeScript "check-timer.sh" ''
+    #!${pkgs.bash}/bin/bash
+    timer=$1
+    output=$(systemctl status $1.timer)
+    result=$?
+    echo "$output" | iconv -c -f utf-8 -t ascii
+    exit $(( result != 0 ? 2 : 0 ))
+    '';
+
   local_sensu_configuration =
     if  pathExists /etc/local/sensu-client
     then "-d ${/etc/local/sensu-client}"
@@ -131,7 +140,7 @@ in {
 
     systemd.services.sensu-client = {
       wantedBy = [ "multi-user.target" ];
-      path = [ pkgs.sensu pkgs.nagiosPluginsOfficial pkgs.bash pkgs.lm_sensors ];
+      path = [ pkgs.sensu pkgs.glibc pkgs.nagiosPluginsOfficial pkgs.bash pkgs.lm_sensors ];
       serviceConfig = {
         User = "sensuclient";
         ExecStart = "${sensu}/bin/sensu-client -L warn  -c ${client_json} ${local_sensu_configuration}";
@@ -194,6 +203,27 @@ in {
         notification = "Local resolver not functional";
         command = "check-dns.rb -d ${config.networking.hostName}.gocept.net";
       };
+      journal = {
+        notification = "Errors in journal in the last hour";
+        command = "check-journal.rb -q '([Ee]rror|[Ee]xception)' -s -60minutes";
+        interval = 600;
+      };
+      manage = {
+        notification = "The FC manage job is not enabled.";
+        command = "${check_timer} fc-manage";
+      };
+      netstat_tcp = {
+        notification = "Netstat TCP connections";
+        command = "check-netstat-tcp.rb";
+      };
+      ethsrv_mtu = {
+        notification = "ethsrv MTU @ 1500";
+        command = "check-mtu.rb -i ethsrv -m 1500";
+      };
+      ethfe_mtu = {
+        notification = "ethfe MTU @ 1500";
+        command = "check-mtu.rb -i ethfe -m 1500";
+      };
     };
 
   };
