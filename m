From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] crashplan: run.conf moved to scripts/
Date: Sun, 18 Jan 2015 18:22:03 +0000
Message-ID: <5827.patch.f2514bf24d30@nixpkgs.nixlore.dev>
In-Reply-To: <5827@nixpkgs.nixlore.dev>
References: <5827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5827/commits/f2514bf24d30666b9f666aea1dfcef81090cc8dc
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/backup/crashplan/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/backup/crashplan/default.nix b/pkgs/applications/backup/crashplan/default.nix
index fc3dc10d1c4b..21e77688b811 100644
--- a/pkgs/applications/backup/crashplan/default.nix
+++ b/pkgs/applications/backup/crashplan/default.nix
@@ -1,5 +1,8 @@
 { stdenv, fetchurl, makeWrapper, jre, cpio, gawk, gnugrep, gnused, procps, swt, gtk2, glib, libXtst }:
 
+# When upgrading, check if deamon and gui clients start.
+# We don't use upstream install.sh so it may break easily
+
 let version = "3.7.0";
 
 in stdenv.mkDerivation rec {
@@ -37,12 +40,12 @@ in stdenv.mkDerivation rec {
     # Make sure the daemon is running using the same localization as
     # the (installing) user
     echo "" >> run.conf
-    echo "export LC_ALL=en_US.UTF-8" >> run.conf
+    echo "export LC_ALL=en_US.UTF-8" >> scripts/run.conf
 
     install -d -m 755 unpacked $out
 
     install -D -m 644 EULA.txt $out/EULA.txt
-    install -D -m 644 run.conf $out/bin/run.conf
+    install -D -m 644 scripts/run.conf $out/bin/run.conf
     install -D -m 755 scripts/CrashPlanDesktop $out/bin/CrashPlanDesktop
     install -D -m 755 scripts/CrashPlanEngine $out/bin/CrashPlanEngine
     install -D -m 644 scripts/CrashPlan.desktop $out/share/applications/CrashPlan.desktop
