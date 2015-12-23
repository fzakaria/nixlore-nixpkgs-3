From: "Svein Ove Aas" <sveina@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] crashplan:Bump to 4.5.0, rewrite wrappers, and set maintainer to Baughn
Date: Wed, 23 Dec 2015 17:20:28 +0000
Message-ID: <11909.patch.ea01e08e5b59@nixpkgs.nixlore.dev>
In-Reply-To: <11909@nixpkgs.nixlore.dev>
References: <11909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11909/commits/ea01e08e5b590ec5fb819511eea043a42d00306c
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears to work. I needed to manually change the backup location from
/home/crashplan/backups to /var/lib/crashplan/backupArchives for each
incoming backup, but that may be because it's an old account; that was
the previous location of those backups. If you see the behaviour,
please file a bug.

At any rate, it no longer crashes on start.

To use:
services.crashplan.enable = true;
---
 nixos/modules/services/backup/crashplan.nix   | 36 ++++--------
 .../backup/crashplan/CrashPlanDesktop.patch   |  8 ---
 .../backup/crashplan/CrashPlanEngine.patch    | 37 -------------
 .../backup/crashplan/crashplan.patch          | 55 +++++++++++++++++++
 .../applications/backup/crashplan/default.nix | 42 ++++++--------
 5 files changed, 84 insertions(+), 94 deletions(-)
 delete mode 100644 pkgs/applications/backup/crashplan/CrashPlanDesktop.patch
 delete mode 100644 pkgs/applications/backup/crashplan/CrashPlanEngine.patch
 create mode 100644 pkgs/applications/backup/crashplan/crashplan.patch

diff --git a/nixos/modules/services/backup/crashplan.nix b/nixos/modules/services/backup/crashplan.nix
index 74643d1d4635..8fbb6ebeffee 100644
--- a/nixos/modules/services/backup/crashplan.nix
+++ b/nixos/modules/services/backup/crashplan.nix
@@ -4,6 +4,7 @@ let
   cfg = config.services.crashplan;
   crashplan = pkgs.crashplan;
   varDir = "/var/lib/crashplan";
+  user = "crashplan";
 in
 
 with lib;
@@ -24,38 +25,23 @@ with lib;
   config = mkIf cfg.enable {
     environment.systemPackages = [ crashplan ];
 
+    users.users.${user} = {
+      description = "CrashPlan Backup Engine";
+      isSystemUser = true;
+      home = varDir;
+      createHome = true;
+    };
+
     systemd.services.crashplan = {
       description = "CrashPlan Backup Engine";
 
       wantedBy = [ "multi-user.target" ];
       after    = [ "network.target" ];
 
-      preStart = ''
-        ensureDir() {
-          dir=$1
-          mode=$2
-
-          if ! test -e $dir; then
-            ${pkgs.coreutils}/bin/mkdir -m $mode -p $dir
-          elif [ "$(${pkgs.coreutils}/bin/stat -c %a $dir)" != "$mode" ]; then
-            ${pkgs.coreutils}/bin/chmod $mode $dir
-          fi
-        }
-
-        ensureDir ${crashplan.vardir} 755
-        ensureDir ${crashplan.vardir}/conf 700
-        ensureDir ${crashplan.manifestdir} 700
-        ensureDir ${crashplan.vardir}/cache 700
-        ensureDir ${crashplan.vardir}/backupArchives 700
-        ensureDir ${crashplan.vardir}/log 777
-      '';
-
       serviceConfig = {
-        Type = "forking";
-        EnvironmentFile = "${crashplan}/bin/run.conf";
-        ExecStart = "${crashplan}/bin/CrashPlanEngine start";
-        ExecStop = "${crashplan}/bin/CrashPlanEngine stop";
-        PIDFile = "${crashplan.vardir}/CrashPlanEngine.pid";
+        Type = "idle";
+        User = user;
+        ExecStart = "${crashplan}/bin/crashplan";
         WorkingDirectory = crashplan;
       };
     };
diff --git a/pkgs/applications/backup/crashplan/CrashPlanDesktop.patch b/pkgs/applications/backup/crashplan/CrashPlanDesktop.patch
deleted file mode 100644
index 005164848905..000000000000
--- a/pkgs/applications/backup/crashplan/CrashPlanDesktop.patch
+++ /dev/null
@@ -1,8 +0,0 @@
---- ./scripts/CrashPlanDesktop    2014-12-18 09:51:14.050804325 +0100
-+++ ./scripts/CrashPlanDesktop-1  2014-12-18 09:51:32.271009382 +0100
-@@ -9,4 +9,4 @@
- 
- cd ${TARGETDIR}
- 
--${JAVACOMMON} ${GUI_JAVA_OPTS} -classpath "./lib/com.backup42.desktop.jar:./lang:./skin" com.backup42.desktop.CPDesktop > ${TARGETDIR}/log/ui_output.log 2> ${TARGETDIR}/log/ui_error.log &
-+${JAVACOMMON} ${GUI_JAVA_OPTS} -classpath "./lib/com.backup42.desktop.jar:./lang:./skin" com.backup42.desktop.CPDesktop &
diff --git a/pkgs/applications/backup/crashplan/CrashPlanEngine.patch b/pkgs/applications/backup/crashplan/CrashPlanEngine.patch
deleted file mode 100644
index de2afe2da684..000000000000
--- a/pkgs/applications/backup/crashplan/CrashPlanEngine.patch
+++ /dev/null
@@ -1,37 +0,0 @@
---- ./scripts/CrashPlanEngine	2014-02-19 23:17:19.000000000 +0000
-+++ ./scripts/CrashPlanEngine.1	2014-07-24 17:36:37.330333581 +0100
-@@ -11,7 +11,7 @@
- 	
- 	cd $TARGETDIR
- 		
--	nice -n 19 $JAVACOMMON $SRV_JAVA_OPTS -classpath $FULL_CP com.backup42.service.CPService > $TARGETDIR/log/engine_output.log 2> $TARGETDIR/log/engine_error.log & 
-+	nice -n 19 $JAVACOMMON $SRV_JAVA_OPTS -classpath $FULL_CP com.backup42.service.CPService > $VARDIR/log/engine_output.log 2> $VARDIR/log/engine_error.log & 
- 	
- 	if [[ $! -gt 0 ]]; then
- 		echo $! > $PIDFILE
-@@ -26,7 +26,7 @@
- 
- 	echo "Using Ubuntu 9.04 startup"
- 	
--	start-stop-daemon -v --pidfile $PIDFILE --make-pidfile --background --chdir $TARGETDIR --start --nicelevel 19 --exec $JAVACOMMON -- $SRV_JAVA_OPTS -classpath $FULL_CP com.backup42.service.CPService > $TARGETDIR/log/engine_output.log 2> $TARGETDIR/log/engine_error.log
-+	start-stop-daemon -v --pidfile $PIDFILE --make-pidfile --background --chdir $TARGETDIR --start --nicelevel 19 --exec $JAVACOMMON -- $SRV_JAVA_OPTS -classpath $FULL_CP com.backup42.service.CPService > $VARDIR/log/engine_output.log 2> $VARDIR/log/engine_error.log
- 	
- 	# This test isn't as useful as one might like; start-stop-daemon can't accurately report the state of child processes when --background is used.
- 	# We use this mainly to report the specific error value returned by start-stop-daemon if something goes wrong, but be aware that a return value
-@@ -91,7 +91,6 @@
- DESC="CrashPlan Engine"
- NAME=CrashPlanEngine
- DAEMON=$TARGETDIR/lib/com.backup42.desktop.jar
--PIDFILE="$TARGETDIR/${NAME}.pid"
- 
- if [[ -f $TARGETDIR/install.vars ]]; then
- 	. $TARGETDIR/install.vars
-@@ -100,6 +99,8 @@
- 	exit 1
- fi
- 
-+PIDFILE="$VARDIR/${NAME}.pid"
-+
- if [[ ! -f $DAEMON ]]; then
- 	echo "Could not find JAR file $DAEMON"
- 	exit 0
diff --git a/pkgs/applications/backup/crashplan/crashplan.patch b/pkgs/applications/backup/crashplan/crashplan.patch
new file mode 100644
index 000000000000..581baa01c42f
--- /dev/null
+++ b/pkgs/applications/backup/crashplan/crashplan.patch
@@ -0,0 +1,55 @@
+diff -ruN orig/bin/crashplan patched/bin/crashplan
+--- orig/bin/crashplan	1970-01-01 01:00:00.000000000 +0100
++++ patched/bin/crashplan	2015-12-23 16:22:20.127898096 +0100
+@@ -0,0 +1,14 @@
++#!/bin/bash
++
++set -eu
++
++cd @out@
++
++source bin/crashplan-setup.sh
++
++$JAVACOMMON -Dfile.encoding=UTF-8 -Dapp=CrashPlanService \
++  -DappBaseName=CrashPlan -Xms20m -Xmx512m -Dsun.net.inetaddr.ttl=300 \
++  -Dnetworkaddress.cache.ttl=300 -Dsun.net.inetaddr.negative.ttl=0 \
++  -Dnetworkaddress.cache.negative.ttl=0 \
++  -Dc42.native.md5.enabled=false \
++  -classpath lib/com.backup42.desktop.jar:lang com.backup42.service.CPService
+diff -ruN orig/bin/crashplan-desktop patched/bin/crashplan-desktop
+--- orig/bin/crashplan-desktop	1970-01-01 01:00:00.000000000 +0100
++++ patched/bin/crashplan-desktop	2015-12-23 16:25:26.279623906 +0100
+@@ -0,0 +1,15 @@
++#!/bin/bash
++
++set -eu
++
++cd @out@
++
++source bin/crashplan-setup.sh
++#export SWT_GTK3=0
++
++$JAVACOMMON -Dfile.encoding=UTF-8 -Dapp=CrashPlanDesktop \
++  -DappBaseName=CrashPlan -Xms20m -Xmx512m -Dsun.net.inetaddr.ttl=300 \
++  -Dnetworkaddress.cache.ttl=300 -Dsun.net.inetaddr.negative.ttl=0 \
++  -Dnetworkaddress.cache.negative.ttl=0 -Dc42.native.md5.enabled=false \
++  -classpath "./lib/com.backup42.desktop.jar:./lang:./skin" \
++  com.backup42.desktop.CPDesktop 
+diff -ruN orig/bin/crashplan-setup.sh patched/bin/crashplan-setup.sh
+--- orig/bin/crashplan-setup.sh	1970-01-01 01:00:00.000000000 +0100
++++ patched/bin/crashplan-setup.sh	2015-12-23 16:19:31.016056441 +0100
+@@ -0,0 +1,14 @@
++#!/bin/bash
++
++set -eu
++
++cd @out@
++
++source install.vars
++source bin/run.conf
++
++# First-time setup
++mkdir -p -m 0700 $VARDIR/{log,cache,backupArchives}
++if [[ ! -d $VARDIR/conf ]]; then
++  cp -a @out@/conf.tmpl $VARDIR/conf
++fi
diff --git a/pkgs/applications/backup/crashplan/default.nix b/pkgs/applications/backup/crashplan/default.nix
index f86ab91344f1..dfb78e2fe25b 100644
--- a/pkgs/applications/backup/crashplan/default.nix
+++ b/pkgs/applications/backup/crashplan/default.nix
@@ -1,13 +1,13 @@
 { stdenv, fetchurl, makeWrapper, jre, cpio, gawk, gnugrep, gnused, procps, swt, gtk2, glib, libXtst }:
 
-let version = "3.6.4";
+let version = "4.5.0";
 
 in stdenv.mkDerivation rec {
   name = "crashplan-${version}";
 
   crashPlanArchive = fetchurl {
-    url = "http://download.crashplan.com/installs/linux/install/CrashPlan/CrashPlan_${version}_Linux.tgz";
-    sha256 = "0xmzpxfm8vghk552jy167wg1nky1pp93dqds1p922hn73g0x5cv3";
+    url = "https://download.crashplan.com/installs/linux/install/CrashPlan/CrashPlan_${version}_Linux.tgz";
+    sha256 = "0yqmmm92gksj8mfryjkjx83zli3213fffh2g7wi52l7m3g0ajg4a";
   };
 
   srcs = [ crashPlanArchive ];
@@ -16,8 +16,7 @@ in stdenv.mkDerivation rec {
     description = "An online/offline backup solution";
     homepage = "http://www.crashplan.org";
     license = licenses.unfree;
-    broken = true;  # outdated and new client has trouble starting (nullpointer exception)
-    maintainers = with maintainers; [ sztupi iElectric ];
+    maintainers = with maintainers; [ Baughn ];
   };
 
   buildInputs = [ makeWrapper cpio ];
@@ -26,7 +25,7 @@ in stdenv.mkDerivation rec {
 
   manifestdir = "${vardir}/manifest";
 
-  patches = [ ./CrashPlanEngine.patch ./CrashPlanDesktop.patch ];
+  patches = [ ./crashplan.patch ];
 
   installPhase = ''
     mkdir $out
@@ -44,16 +43,15 @@ in stdenv.mkDerivation rec {
 
     install -D -m 644 EULA.txt $out/EULA.txt
     install -D -m 644 run.conf $out/bin/run.conf
-    install -D -m 755 scripts/CrashPlanDesktop $out/bin/CrashPlanDesktop
-    install -D -m 755 scripts/CrashPlanEngine $out/bin/CrashPlanEngine
-    install -D -m 644 scripts/CrashPlan.desktop $out/share/applications/CrashPlan.desktop
+    install -D -m 755 bin/crashplan $out/bin/crashplan
+    install -D -m 755 bin/crashplan-desktop $out/bin/crashplan-desktop
+    install -D -m 755 bin/crashplan-setup.sh $out/bin/crashplan-setup.sh
 
     rm -r $out/log
     ln -s $vardir/log $out/log
     ln -s $vardir/cache $out/cache
     ln -s $vardir/backupArchives $out/backupArchives
-    ln -s $vardir/conf/service.model $out/conf/service.model
-    ln -s $vardir/conf/my.service.xml $out/conf/my.service.xml
+    ln -s $vardir/~custom $out/~custom
 
     echo "JAVACOMMON=${jre}/bin/java" > $out/install.vars
     echo "APP_BASENAME=CrashPlan" >> $out/install.vars
@@ -67,18 +65,14 @@ in stdenv.mkDerivation rec {
   '';
 
   postFixup = ''
-    for f in $out/bin/CrashPlanDesktop $out/bin/CrashPlanEngine; do
-      echo "substitutions in $f"
-      substituteInPlace $f --replace /bin/ps  ${procps}/bin/ps
-      substituteInPlace $f --replace awk      ${gawk}/bin/awk
-      substituteInPlace $f --replace sed      ${gnused}/bin/sed
-      substituteInPlace $f --replace grep     ${gnugrep}/bin/grep
-    done
-    
-    substituteInPlace $out/share/applications/CrashPlan.desktop \
-      --replace /usr/local  $out \
-      --replace crashplan/skin skin
-
-    wrapProgram $out/bin/CrashPlanDesktop --prefix LD_LIBRARY_PATH ":" "${gtk2}/lib:${glib}/lib:${libXtst}/lib"
+    rm $out/bin/restartLinux.sh $out/bin/uninstall.sh
+    mv $out/conf $out/conf.tmpl
+    ln -s $vardir/conf $out/conf
+
+    substituteInPlace $out/bin/crashplan --subst-var out
+    substituteInPlace $out/bin/crashplan-desktop --subst-var out
+    substituteInPlace $out/bin/crashplan-setup.sh --subst-var out
+
+    wrapProgram $out/bin/crashplan-desktop --prefix LD_LIBRARY_PATH ":" "${gtk2}/lib:${glib}/lib:${libXtst}/lib"
   '';
 }
