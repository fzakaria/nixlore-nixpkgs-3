From: "Wout Mertens" <Wout.Mertens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] locate: Use systemd timer instead of cron
Date: Mon, 26 May 2014 08:31:28 +0000
Message-ID: <2758.patch.1b5ba8810b06@nixpkgs.nixlore.dev>
In-Reply-To: <2758@nixpkgs.nixlore.dev>
References: <2758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2758/commits/1b5ba8810b0689a7e28376adfd7d77a9d427f9bb
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This way, it will run 24 hours after the last run finished.

Breaking API: the services.locate.period option is replaced by
services.locate.hours.
---
 nixos/modules/misc/locate.nix | 38 +++++++++++++++++------------------
 1 file changed, 18 insertions(+), 20 deletions(-)

diff --git a/nixos/modules/misc/locate.nix b/nixos/modules/misc/locate.nix
index 45da0df7967c..0765942f40b0 100644
--- a/nixos/modules/misc/locate.nix
+++ b/nixos/modules/misc/locate.nix
@@ -25,13 +25,12 @@ in
         '';
       };
 
-      period = mkOption {
-        type = types.str;
-        default = "15 02 * * *";
+      hours = mkOption {
+        type = types.int;
+        default = 24;
         description = ''
-          This option defines (in the format used by cron) when the
-          locate database is updated.
-          The default is to update at 02:15 at night every day.
+          This option defines, in hours, when the locate database is updated.
+          The default is to update 24 hours after the last update.
         '';
       };
 
@@ -43,20 +42,19 @@ in
 
   config = {
 
-    systemd.services.update-locatedb =
-      { description = "Update Locate Database";
-        path  = [ pkgs.su ];
-        script =
-          ''
-            mkdir -m 0755 -p $(dirname ${locatedb})
-            exec updatedb --localuser=nobody --output=${locatedb} --prunepaths='/tmp /var/tmp /media /run'
-          '';
-        serviceConfig.Nice = 19;
-        serviceConfig.IOSchedulingClass = "idle";
-      };
-
-    services.cron.systemCronJobs = optional config.services.locate.enable
-      "${config.services.locate.period} root ${config.systemd.package}/bin/systemctl start update-locatedb.service";
+    systemd.services.update-locatedb = {
+      description = "Update Locate Database";
+      path  = [ pkgs.su ];
+      script = ''
+        mkdir -m 0755 -p $(dirname ${locatedb})
+        exec updatedb --localuser=nobody --output=${locatedb} --prunepaths='/tmp /var/tmp /media /run'
+      '';
+      serviceConfig.Nice = 19;
+      serviceConfig.IOSchedulingClass = "idle";
+    };
+    systemd.timers.update-locatedb = {
+      timerConfig.OnUnitInactiveSec = 3600 * config.services.locate.hours;
+    };
 
   };
 
