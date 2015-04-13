From: "William A. Kennington III" <william@wkennington.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] procps-ng: Refactor a bit
Date: Mon, 13 Apr 2015 16:25:55 +0000
Message-ID: <7363.patch.dceff137e107@nixpkgs.nixlore.dev>
In-Reply-To: <7363@nixpkgs.nixlore.dev>
References: <7363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7363/commits/dceff137e107fdbcf13b0d645be48e3cc4256d7f
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/procps-ng/default.nix | 26 ++++++++++++++------
 1 file changed, 18 insertions(+), 8 deletions(-)

diff --git a/pkgs/os-specific/linux/procps-ng/default.nix b/pkgs/os-specific/linux/procps-ng/default.nix
index bfcb99b7e78a..4018e65f3f72 100644
--- a/pkgs/os-specific/linux/procps-ng/default.nix
+++ b/pkgs/os-specific/linux/procps-ng/default.nix
@@ -1,14 +1,14 @@
-{ stdenv, fetchurl, ncurses }:
+{ stdenv, fetchurl, pkgconfig, ncurses, systemd }:
 
-stdenv.mkDerivation {
-  name = "procps-3.3.10";
+stdenv.mkDerivation rec {
+  name = "procps-ng-3.3.10";
 
   src = fetchurl {
-    url = mirror://sourceforge/procps-ng/procps-ng-3.3.10.tar.xz;
+    url = "mirror://sourceforge/procps-ng/${name}.tar.xz";
     sha256 = "013z4rzy3p5m1zp6mmynpblv0c6zlcn91pw4k2vymz2djyc6ybm0";
   };
 
-  buildInputs = [ ncurses ];
+  buildInputs = [ pkgconfig ncurses systemd ];
 
   makeFlags = "usrbin_execdir=$(out)/bin";
 
@@ -19,11 +19,21 @@ stdenv.mkDerivation {
   };
 
   # Too red
-  configureFlags = [ "--disable-modern-top" ];
-
-  meta = {
+  configureFlags = [
+    "--disable-modern-top"
+    "--enable-watch8bit"
+    "--with-systemd"
+    "--enable-skill"
+    "--enable-oomem"
+    "--enable-sigwinch"
+  ];
+
+  meta = with stdenv.lib; {
     homepage = http://sourceforge.net/projects/procps-ng/;
     description = "Utilities that give information about processes using the /proc filesystem";
     priority = 10; # less than coreutils, which also provides "kill" and "uptime"
+    maintainers = with maintainers; [ wkennington ];
+    license = licenses.gpl;
+    platforms = platforms.linux;
   };
 }
