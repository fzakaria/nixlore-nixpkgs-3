From: "Bas van Dijk" <v.dijk.bas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/15] nixos/prometheus: use ExecStart instead of a shell script
Date: Wed, 10 Apr 2019 12:16:32 +0000
Message-ID: <59262.patch.d500efd1b845@nixpkgs.nixlore.dev>
In-Reply-To: <59262@nixpkgs.nixlore.dev>
References: <59262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59262/commits/d500efd1b845c6363d57770d21e79ef319c4d182
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This uses fewer lines of code and one less process.

(cherry picked from commit a59c92903efb83db34aa7016418cedcded1d808c)
---
 .../services/monitoring/prometheus/default.nix   | 16 ++++++----------
 1 file changed, 6 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/monitoring/prometheus/default.nix b/nixos/modules/services/monitoring/prometheus/default.nix
index c398367594ac..6ff662b53cb8 100644
--- a/nixos/modules/services/monitoring/prometheus/default.nix
+++ b/nixos/modules/services/monitoring/prometheus/default.nix
@@ -662,12 +662,10 @@ in {
       systemd.services.prometheus = {
         wantedBy = [ "multi-user.target" ];
         after    = [ "network.target" ];
-        script = ''
-          #!/bin/sh
-          exec ${cfg.package}/bin/prometheus \
-            ${concatStringsSep " \\\n  " cmdlineArgs}
-        '';
         serviceConfig = {
+        ExecStart = "${cfg.package}/bin/prometheus" +
+          optionalString (length cmdlineArgs != 0) (" \\\n  " +
+            concatStringsSep " \\\n  " cmdlineArgs);
           User = promUser;
           Restart  = "always";
           WorkingDirectory = /var/lib/prometheus;
@@ -679,12 +677,10 @@ in {
       systemd.services.prometheus2 = {
         wantedBy = [ "multi-user.target" ];
         after    = [ "network.target" ];
-        script = ''
-          #!/bin/sh
-          exec ${cfg2.package}/bin/prometheus \
-            ${concatStringsSep " \\\n  " cmdlineArgs2}
-        '';
         serviceConfig = {
+          ExecStart = "${cfg2.package}/bin/prometheus" +
+            optionalString (length cmdlineArgs2 != 0) (" \\\n  " +
+              concatStringsSep " \\\n  " cmdlineArgs2);
           User = promUser;
           Restart  = "always";
           WorkingDirectory = /var/lib/prometheus2;
