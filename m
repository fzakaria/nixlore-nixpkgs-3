From: "Travis Athougies" <travis@athougies.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 59/80] Support fcron garbage collection
Date: Thu, 23 May 2019 20:55:08 +0000
Message-ID: <61972.patch.040df9f73184@nixpkgs.nixlore.dev>
In-Reply-To: <61972@nixpkgs.nixlore.dev>
References: <61972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61972/commits/040df9f73184549ed91c708d6128116832e9c1a3
X-GitHub-Login: tathougies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/scheduling/fcron.nix   | 19 +++++++++++++++++++
 .../networking/browsers/w3m/default.nix       | 10 +++++++---
 pkgs/tools/system/fcron/default.nix           | 11 +++++++++--
 3 files changed, 35 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/scheduling/fcron.nix b/nixos/modules/services/scheduling/fcron.nix
index ae3828977753..550bfea765ea 100644
--- a/nixos/modules/services/scheduling/fcron.nix
+++ b/nixos/modules/services/scheduling/fcron.nix
@@ -141,6 +141,25 @@ in
         group = "fcron";
       };
     };
+
+    runit.services.fcron = {
+      path = [ pkgs.fcron ];
+      script = ''
+        install \
+          --mode 0770 \
+          --owner fcron \
+          --group fcron \
+          --directory /var/spool/fcron
+        /run/wrappers/bin/fcrontab -u systab - < ${pkgs.writeText "systab" cfg.systab}
+        exec ${pkgs.fcron}/sbin/fcron -m ${toString cfg.maxSerialJobs} ${queuelen} -f
+      '';
+
+      logging = {
+        redirectStderr = true;
+        enable = true;
+      };
+    };
+
     systemd.services.fcron = {
       description = "fcron daemon";
       after = [ "local-fs.target" ];
diff --git a/pkgs/applications/networking/browsers/w3m/default.nix b/pkgs/applications/networking/browsers/w3m/default.nix
index d1561a065269..b604163ec055 100644
--- a/pkgs/applications/networking/browsers/w3m/default.nix
+++ b/pkgs/applications/networking/browsers/w3m/default.nix
@@ -4,7 +4,7 @@
 , graphicsSupport ? true, imlib2 ? null
 , x11Support ? graphicsSupport, libX11 ? null
 , mouseSupport ? !stdenv.isDarwin, gpm-ncurses ? null
-, perl, man, pkgconfig
+, perl, man, pkgconfig, buildPackages, autoreconfHook
 }:
 
 assert sslSupport -> openssl != null;
@@ -14,7 +14,9 @@ assert mouseSupport -> gpm-ncurses != null;
 
 with stdenv.lib;
 
-stdenv.mkDerivation rec {
+let crossCompiling = stdenv.buildPlatform.config != stdenv.hostPlatform.config;
+
+in stdenv.mkDerivation rec {
   name = "w3m-0.5.3+git20161120";
 
   src = fetchFromGitHub {
@@ -38,9 +40,11 @@ stdenv.mkDerivation rec {
       url = "https://aur.archlinux.org/cgit/aur.git/plain/https.patch?h=w3m-mouse&id=5b5f0fbb59f674575e87dd368fed834641c35f03";
       sha256 = "08skvaha1hjyapsh8zw5dgfy433mw2hk7qy9yy9avn8rjqj7kjxk";
     })
-  ] ++ optional (graphicsSupport && !x11Support) [ ./no-x11.patch ];
+  ] ++ optional (graphicsSupport && !x11Support) [ ./no-x11.patch ]
+    ++ optional crossCompiling ./cross-compile.patch;
 
   nativeBuildInputs = [ pkgconfig ];
+  depsBuildBuild = [ buildPackages.stdenv.cc ];
   buildInputs = [ ncurses boehmgc gettext zlib ]
     ++ optional sslSupport openssl
     ++ optional mouseSupport gpm-ncurses
diff --git a/pkgs/tools/system/fcron/default.nix b/pkgs/tools/system/fcron/default.nix
index 2bcab1c36b27..abc3085a4792 100644
--- a/pkgs/tools/system/fcron/default.nix
+++ b/pkgs/tools/system/fcron/default.nix
@@ -1,7 +1,7 @@
 # restart using 'killall -TERM fcron; fcron -b
 # use convert-fcrontab to update fcrontab files
 
-{ stdenv, fetchurl, perl, busybox, vim }:
+{ stdenv, fetchurl, perl, busybox, vim, autoreconfHook, coreutils }:
 
 stdenv.mkDerivation rec {
   name = "fcron-${version}";
@@ -13,8 +13,15 @@ stdenv.mkDerivation rec {
   };
 
   buildInputs = [ perl ];
+  nativeBuildInputs = [ autoreconfHook ];
 
-  patches = [ ./relative-fcronsighup.patch ];
+  preAutoreconf = ''
+    mv configure.in configure.ac
+  '';
+  AUTOHEADER="${coreutils}/bin/true";
+
+  patches = [ ./relative-fcronsighup.patch
+              ./no-ac-memcmp.patch ];
 
   configureFlags =
     [ "--with-sendmail=${busybox}/sbin/sendmail"
