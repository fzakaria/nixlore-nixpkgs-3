From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rsnapshot module: Pidfile in /run/rsnapshot/
Date: Wed, 11 Feb 2015 12:25:36 +0000
Message-ID: <6302.patch.2534c39d6998@nixpkgs.nixlore.dev>
In-Reply-To: <6302@nixpkgs.nixlore.dev>
References: <6302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6302/commits/2534c39d69986f7cf16177a83f94b26225c186b0
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/rsnapshot.nix | 21 +++++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/backup/rsnapshot.nix b/nixos/modules/services/backup/rsnapshot.nix
index fb25bd9dd1e8..a8504d752b8d 100644
--- a/nixos/modules/services/backup/rsnapshot.nix
+++ b/nixos/modules/services/backup/rsnapshot.nix
@@ -2,7 +2,9 @@
 
 with lib;
 
-let cfg = config.services.rsnapshot;
+let
+  cfg = config.services.rsnapshot;
+  rundir = "/run/rsnapshot";
 in
 {
   options = {
@@ -60,13 +62,28 @@ in
         cmd_ssh	${openssh}/bin/ssh
         cmd_logger	${inetutils}/bin/logger
         cmd_du	${coreutils}/bin/du
-        lockfile	/run/rsnapshot.pid
+        lockfile	${rundir}/rsnapshot.pid
 
         ${cfg.extraConfig}
       '');
     in {
       environment.systemPackages = [ myRsnapshot ];
 
+      systemd.services.rsnapshot.preStart = ''
+        ensureDir() {
+          dir=$1
+          mode=$2
+
+          if ! test -e $dir; then
+            ${pkgs.coreutils}/bin/mkdir -m $mode -p $dir
+          elif [ "$(${pkgs.coreutils}/bin/stat -c %a $dir)" != "$mode" ]; then
+            ${pkgs.coreutils}/bin/chmod $mode $dir
+          fi
+        }
+
+        ensureDir ${rundir} 755
+      '';
+
       services.cron.systemCronJobs =
         mapAttrsToList (interval: time: "${time} root ${myRsnapshot}/bin/rsnapshot ${interval}") cfg.cronIntervals;
     }
