From: "Kirill Elagin" <kirelagin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] systemd: Reorder dependencies and config optionst
Date: Mon, 04 Nov 2019 22:30:56 +0000
Message-ID: <72802.patch.31fc21cbf597@nixpkgs.nixlore.dev>
In-Reply-To: <72802@nixpkgs.nixlore.dev>
References: <72802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72802/commits/31fc21cbf597eb5388508f8e3e68bcfd9b0c044f
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is mostly a readability commit.

It essentially doesn’t change anything in the expression, except that
it splits the expression parameters into logical groups and reorders
the configuration options to split them into logical groups as well
and to have them in the order that more closely resembles that of
the upstream documentation and configuration scripts.

The only two changes to the semantics of the expression are:

* `withSelinux` is removed and replaced with `selinux != null`.
* `lz4` is not forced-enabled, instead the build system will detect
  whether it is available or not.
---
 pkgs/os-specific/linux/systemd/default.nix | 124 +++++++++++++--------
 1 file changed, 78 insertions(+), 46 deletions(-)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index d14985d07edf..9c32af23be1f 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -1,18 +1,34 @@
-{ stdenv, lib, fetchFromGitHub, fetchpatch, pkgconfig, intltool, gperf, libcap
-, curl, kmod, gnupg, gnutar, xz, pam, acl, libuuid, m4, utillinux, libffi
-, glib, kbd, libxslt, coreutils, libgcrypt, libgpgerror, libidn2, libapparmor
-, audit, lz4, bzip2, libmicrohttpd, pcre2
-, linuxHeaders ? stdenv.cc.libc.linuxHeaders
-, iptables, gnu-efi, bashInteractive
-, gettext, docbook_xsl, docbook_xml_dtd_42, docbook_xml_dtd_45
-, ninja, meson, python3Packages, glibcLocales
-, patchelf
-, getent
+{ stdenv, lib, fetchFromGitHub, fetchpatch
 , buildPackages
-, perl
-, withSelinux ? false, libselinux
+, ninja, meson, m4, pkgconfig, coreutils, gperf, getent
+, patchelf, perl, glibcLocales
+
+, intltool
+, gettext
+
+# Mandatory dependencies
+, libcap
+, utillinux
+, kbd
+, kmod
+
+# Optional dependencies
+, pam, /*cryptsetup,*/ audit, acl, libselinux
+, lz4, libgcrypt, libgpgerror, libmicrohttpd, libidn2
+, curl, gnutar, gnupg
+, xz, libuuid, libffi
+, libapparmor
+, bzip2, pcre2
+, linuxHeaders ? stdenv.cc.libc.linuxHeaders
+, gnu-efi
+, iptables
+
 , withLibseccomp ? lib.any (lib.meta.platformMatch stdenv.hostPlatform) libseccomp.meta.platforms, libseccomp
 , withKexectools ? lib.any (lib.meta.platformMatch stdenv.hostPlatform) kexectools.meta.platforms, kexectools
+
+, bashInteractive
+
+, libxslt, docbook_xsl, docbook_xml_dtd_42, docbook_xml_dtd_45
 }:
 
 let gnupg-minimal = gnupg.override {
@@ -45,60 +61,82 @@ in stdenv.mkDerivation {
   outputs = [ "out" "lib" "man" "dev" ];
 
   nativeBuildInputs =
-    [ pkgconfig intltool gperf libxslt gettext docbook_xsl docbook_xml_dtd_42 docbook_xml_dtd_45
+    [ pkgconfig gperf
       ninja meson
       coreutils # meson calls date, stat etc.
       glibcLocales
       patchelf getent m4
       perl # to patch the libsystemd.so and remove dependencies on aarch64
 
-      (buildPackages.python3Packages.python.withPackages ( ps: with ps; [ python3Packages.lxml ]))
-    ];
+      gettext
+      intltool
+
+      libxslt docbook_xsl docbook_xml_dtd_42 docbook_xml_dtd_45
+    ] ++ [
+      (buildPackages.python3Packages.python.withPackages
+        (ps: [ ps.lxml ])
+      )
+    ]
+    ;
   buildInputs =
     [ linuxHeaders libcap curl.dev kmod xz pam acl
-      /* cryptsetup */ libuuid glib libgcrypt libgpgerror libidn2
-      libmicrohttpd pcre2 ] ++
-      stdenv.lib.optional withKexectools kexectools ++
-      stdenv.lib.optional withLibseccomp libseccomp ++
-    [ libffi audit lz4 bzip2 libapparmor
-      iptables gnu-efi
-    ] ++ stdenv.lib.optional withSelinux libselinux;
+      /* cryptsetup */ libuuid stdenv.cc.libc libgcrypt libgpgerror libidn2
+      utillinux libmicrohttpd pcre2 ] ++
+      lib.optional withKexectools kexectools ++
+      lib.optional withLibseccomp libseccomp ++
+    [ libffi audit lz4 bzip2 libapparmor libselinux iptables
+      gnu-efi
+    ];
 
   #dontAddPrefix = true;
 
   mesonFlags = [
-    "-Ddbuspolicydir=${placeholder "out"}/share/dbus-1/system.d"
-    "-Ddbussessionservicedir=${placeholder "out"}/share/dbus-1/services"
-    "-Ddbussystemservicedir=${placeholder "out"}/share/dbus-1/system-services"
-    "-Dpamconfdir=${placeholder "out"}/etc/pam.d"
+    "-Db_pie=true"
+
     "-Drootprefix=${placeholder "out"}"
     "-Drootlibdir=${placeholder "lib"}/lib"
-    "-Dpkgconfiglibdir=${placeholder "dev"}/lib/pkgconfig"
-    "-Dpkgconfigdatadir=${placeholder "dev"}/share/pkgconfig"
+    "-Dsplit-usr=false"
+
+    "-Dsysvinit-path="
+    "-Dsysvrcnd-path="
+    "-Drc-local="
+
+    "-Dkmod-path=${kmod}/bin/kmod"
+    "-Dsulogin-path=${utillinux}/bin/sulogin"
+    "-Dmount-path=${utillinux}/bin/mount"
+    "-Dumount-path=${utillinux}/bin/umount"
+
     "-Dloadkeys-path=${kbd}/bin/loadkeys"
     "-Dsetfont-path=${kbd}/bin/setfont"
     "-Dtty-gid=3" # tty in NixOS has gid 3
     "-Ddebug-shell=${bashInteractive}/bin/bash"
+
+    "-Ddbuspolicydir=${placeholder "out"}/share/dbus-1/system.d"
+    "-Ddbussessionservicedir=${placeholder "out"}/share/dbus-1/services"
+    "-Ddbussystemservicedir=${placeholder "out"}/share/dbus-1/system-services"
+    "-Dpamconfdir=${placeholder "out"}/etc/pam.d"
+    "-Dpkgconfiglibdir=${placeholder "dev"}/lib/pkgconfig"
+    "-Dpkgconfigdatadir=${placeholder "dev"}/share/pkgconfig"
     # while we do not run tests we should also not build them. Removes about 600 targets
     "-Dtests=false"
-    "-Dimportd=true"
-    "-Dlz4=true"
+
+    "-Dresolve=true"
     "-Dhostnamed=true"
+    "-Dlocaled=true"
     "-Dnetworkd=true"
-    "-Dsysusers=false"
     "-Dtimedated=true"
     "-Dtimesyncd=true"
     "-Dfirstboot=false"
-    "-Dlocaled=true"
-    "-Dresolve=true"
-    "-Dsplit-usr=false"
-    "-Dlibcurl=true"
-    "-Dlibidn=false"
-    "-Dlibidn2=true"
     "-Dquotacheck=false"
+    "-Dsysusers=false"
     "-Dldconfig=false"
     "-Dsmack=true"
-    "-Db_pie=true"
+
+    "-Dimportd=true"
+
+    "-Dlibcurl=true"
+    "-Dlibidn=false"
+    "-Dlibidn2=true"
     /*
     As of now, systemd doesn't allow runtime configuration of these values. So
     the settings in /etc/login.defs have no effect on it. Many people think this
@@ -118,15 +156,9 @@ in stdenv.mkDerivation {
     "-Defi-includedir=${toString gnu-efi}/include/efi"
     "-Defi-ldsdir=${toString gnu-efi}/lib"
 
-    "-Dsysvinit-path="
-    "-Dsysvrcnd-path="
-
-    "-Dkill-path=${coreutils}/bin/kill"
-    "-Dkmod-path=${kmod}/bin/kmod"
-    "-Dsulogin-path=${utillinux}/bin/sulogin"
-    "-Dmount-path=${utillinux}/bin/mount"
-    "-Dumount-path=${utillinux}/bin/umount"
+  ] ++ [
     "-Dcreate-log-dirs=false"
+
     # Upstream uses cgroupsv2 by default. To support docker and other
     # container managers we still need v1.
     "-Ddefault-hierarchy=hybrid"
