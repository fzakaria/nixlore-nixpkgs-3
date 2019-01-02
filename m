From: "Jamey Sharp" <jamey@minilop.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemd: Make build options configurable
Date: Wed, 02 Jan 2019 18:49:10 +0000
Message-ID: <53222.patch.fcd9083a4abc@nixpkgs.nixlore.dev>
In-Reply-To: <53222@nixpkgs.nixlore.dev>
References: <53222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53222/commits/fcd9083a4abcd4e0f0524b9d1ed5307c4fe916b2
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The binary closure for systemd is quite large in the default
configuration. This patch provides a simple way to turn off build
options that aren't needed by some users, removing the corresponding
dependencies. It also makes it easy to turn on additional features that
NixOS doesn't enable by default.

Since doCheck was disabled, this commit also disables building tests by
default. If the caller requests building tests, then doCheck will be
turned on as well. The tests are probably still just as broken as they
were before, but if someone wants to try them, they can build with
features.tests=true.

The build log from this version is identical to the build log from the
previous version, with the following exceptions:

- Store paths vary, of course.
- Configure messages like "Dependency libselinux found: NO" are gone;
  the corresponding checks are explicitly disabled now.
- Tests aren't built since we don't run them.
- The build phase compiles files in different orders due to parallel
  build.
- The install and fixup phases touch files in different orders, but they
  touch all the same files.

Also, the same set of paths appear in each output before and after this
patch. Their contents differ due to varying store paths so I haven't
checked if there are more subtle differences, but based on the above
results I suspect they're equivalent.
---
 pkgs/os-specific/linux/systemd/default.nix | 277 +++++++++++++++------
 1 file changed, 207 insertions(+), 70 deletions(-)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 1d45109ac852..1b347d6c2bfa 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -1,22 +1,192 @@
 { stdenv, lib, fetchFromGitHub, fetchpatch, fetchurl, pkgconfig, intltool, gperf, libcap, kmod
-, xz, pam, acl, libuuid, m4, utillinux, libffi
-, glib, kbd, libxslt, coreutils, libgcrypt, libgpgerror, libidn2, libapparmor
-, audit, lz4, bzip2, libmicrohttpd, pcre2
+, libuuid, m4, utillinux, libffi
+, kbd, coreutils
 , linuxHeaders ? stdenv.cc.libc.linuxHeaders
-, iptables, gnu-efi
-, gettext, docbook_xsl, docbook_xml_dtd_42, docbook_xml_dtd_45
+, gettext
 , ninja, meson, python3Packages, glibcLocales
 , patchelf
 , getent
 , buildPackages
-, withSelinux ? false, libselinux
-, withLibseccomp ? lib.any (lib.meta.platformMatch stdenv.hostPlatform) libseccomp.meta.platforms, libseccomp
+
+# dependencies for optional features
+, acl
+, audit
+, bzip2
+, cryptsetup
+, curl
+, dbus_libs
+, docbook_xml_dtd_42
+, docbook_xml_dtd_45
+, docbook_xsl
+, elfutils
+, glib
+, gnu-efi
+, gnutls
+, iptables
+, libapparmor
+, libgcrypt
+, libgpgerror
+, libidn
+, libidn2
+, libmicrohttpd
+, libseccomp
+, libselinux
+, libxkbcommon
+, libxslt
+, lz4
+, pam
+, pcre2
+, polkit
+, qrencode
+, xz
+, zlib
+
+, features ? {}
+, withSelinux ? false
+, withLibseccomp ? lib.any (lib.meta.platformMatch stdenv.hostPlatform) libseccomp.meta.platforms
 , withKexectools ? lib.any (lib.meta.platformMatch stdenv.hostPlatform) kexectools.meta.platforms, kexectools
 }:
 
 let
   pythonLxmlEnv = buildPackages.python3Packages.python.withPackages ( ps: with ps; [ python3Packages.lxml ]);
 
+  # Runtime features that depend on additional packages. Initial list
+  # constructed by running:
+  #   meson build
+  #   cd build
+  #   meson configure | sed -n '
+  #     1,/^Project options:/d;
+  #     /Testing options:/q;
+  #     s/^ *\([^ ]*\).*\[.*auto.*\].*/\1/p'
+  # and then checking which dependency checks corresponded to each feature in
+  # meson.build.
+  allFeatures = metaFeatures ++ (lib.attrNames (featureBuildInputs // featureNativeBuildInputs));
+
+  featureBuildInputs = {
+    "acl" = [ acl ];
+    "apparmor" = [ libapparmor ];
+    "audit" = [ audit ];
+    "blkid" = [ utillinux ];
+    "bzip2" = [ bzip2 ];
+    "dbus" = [ dbus_libs ];
+    "elfutils" = [ elfutils ];
+    "gcrypt" = [ libgcrypt libgpgerror ];
+    "glib" = [ glib ];
+    "gnu-efi" = [ gnu-efi ]; # requires "efi" and maybe "efi-*" features also
+    "gnutls" = [ gnutls ];
+    "kmod" = [ kmod ];
+    "libcryptsetup" = [ cryptsetup ];
+    "libcurl" = [ curl ];
+    "libidn" = [ libidn ];
+    "libidn2" = [ libidn2 ];
+    "libiptc" = [ iptables ];
+    "lz4" = [ lz4 ];
+    "microhttpd" = [ libmicrohttpd ];
+    "pam" = [ pam ];
+    "pcre2" = [ pcre2 ];
+    "qrencode" = [ qrencode ];
+    "seccomp" = [ libseccomp ];
+    "selinux" = [ libselinux ];
+    "xkbcommon" = [ libxkbcommon ];
+    "xz" = [ xz ];
+    "zlib" = [ zlib ];
+  };
+
+  featureNativeBuildInputs = {
+    "html" = [ libxslt.bin docbook_xsl docbook_xml_dtd_42 docbook_xml_dtd_45 ];
+    "man" = [ libxslt.bin docbook_xsl docbook_xml_dtd_42 docbook_xml_dtd_45 pythonLxmlEnv ];
+  };
+
+  metaFeatures = [
+    "dns-over-tls" # requires "gnutls" feature as well
+    "importd" # requires "libcurl", "zlib", "xz", and "gcrypt" features also
+    "polkit" # if polkit package is present, there's a build-time version check
+    "remote" # requires "microhttpd" and "libcurl" features also
+    "split-bin"
+    "split-usr"
+  ];
+
+  # Disable all features that have dependencies, then turn back on the features
+  # that NixOS wants.
+  defaultFeatures = lib.genAttrs allFeatures (_: false) //
+    {
+      # Features systemd would try to auto-detect that we want turned on:
+      "acl" = true;
+      "apparmor" = true;
+      "audit" = true;
+      "blkid" = true;
+      "bzip2" = true;
+      "gcrypt" = true;
+      "glib" = true;
+      "gnu-efi" = !stdenv.isAarch32 && !stdenv.isAarch64 && stdenv.hostPlatform.isEfi;
+      "kmod" = true;
+      "libidn2" = true;
+      "libiptc" = true;
+      "lz4" = true;
+      "man" = true;
+      "microhttpd" = true;
+      "pam" = true;
+      "pcre2" = true;
+      "polkit" = true;
+      "remote" = "auto"; # only way to get sd-j-remote without sd-j-upload
+      "seccomp" = withLibseccomp;
+      "selinux" = withSelinux;
+      "split-bin" = true;
+      "xz" = true;
+      "zlib" = true;
+
+      # Other flags:
+      "tests" = false; # TODO: fails a bunch of tests
+      "hostnamed" = true;
+      "networkd" = true;
+      "sysusers" = false;
+      "timedated" = true;
+      "timesyncd" = true;
+      "firstboot" = false;
+      "localed" = true;
+      "resolve" = true;
+      "quotacheck" = false;
+      "ldconfig" = false;
+      "smack" = true;
+
+      # NixOS-specific settings, overridable if desired:
+      "tty-gid" = 3; # tty in NixOS has gid 3
+      "system-uid-max" = 499; #TODO: debug why awking around in /etc/login.defs doesn't work
+      "system-gid-max" = 499;
+      "ntp-servers" = "0.nixos.pool.ntp.org 1.nixos.pool.ntp.org 2.nixos.pool.ntp.org 3.nixos.pool.ntp.org";
+      # "time-epoch" = 1;
+
+      # NixOS doesn't need SysV init compatibility.
+      "sysvinit-path" = "";
+      "sysvrcnd-path" = "";
+
+      # Needed if the gnu-efi feature is enabled; ignored otherwise.
+      "efi-includedir" = "${toString gnu-efi}/include/efi";
+      "efi-ldsdir" = "${toString gnu-efi}/lib";
+      "efi-libdir" = "${toString gnu-efi}/lib";
+
+      # Paths to binaries that systemd invokes:
+      "kill-path" = "${coreutils}/bin/kill";
+      "loadkeys-path" = "${kbd}/bin/loadkeys";
+      "setfont-path" = "${kbd}/bin/setfont";
+      "kmod-path" = "${kmod}/bin/kmod";
+      "sulogin-path" = "${utillinux}/bin/sulogin";
+      "mount-path" = "${utillinux}/bin/mount";
+      "umount-path" = "${utillinux}/bin/umount";
+    };
+
+  finalFeatures = defaultFeatures // features;
+
+  enabledFeature = name: let v = finalFeatures.${name}; in v != false && v != "false";
+
+  getDeps = avail: lib.concatLists (lib.mapAttrsToList (name: deps: lib.optionals (enabledFeature name) deps) avail);
+
+  featureFlag = name: value:
+    let v =
+      if lib.isBool value then if value then "true" else "false"
+      else toString value;
+    in "-D${name}=${v}";
+
 in stdenv.mkDerivation rec {
   version = "239";
   name = "systemd-${version}";
@@ -46,79 +216,39 @@ in stdenv.mkDerivation rec {
       patches="$patches $(cat debian/patches/series | grep -v '^debian/' | sed 's|^|debian/patches/|')"
     '';
 
-  outputs = [ "out" "lib" "man" "dev" ];
+  outputs = [ "out" "lib" "dev" ] ++
+    lib.optional (enabledFeature "man") "man";
 
   nativeBuildInputs =
-    [ pkgconfig intltool gperf libxslt gettext docbook_xsl docbook_xml_dtd_42 docbook_xml_dtd_45
+    [ pkgconfig intltool gperf gettext
       ninja meson
       coreutils # meson calls date, stat etc.
       glibcLocales
       patchelf getent m4
-    ];
+    ] ++ getDeps featureNativeBuildInputs;
+
   buildInputs =
-    [ linuxHeaders libcap kmod xz pam acl
-      /* cryptsetup */ libuuid glib libgcrypt libgpgerror libidn2
-      libmicrohttpd pcre2 ] ++
-      stdenv.lib.optional withKexectools kexectools ++
-      stdenv.lib.optional withLibseccomp libseccomp ++
-    [ libffi audit lz4 bzip2 libapparmor
-      iptables gnu-efi
-      # This is actually native, but we already pull it from buildPackages
-      pythonLxmlEnv
-    ] ++ stdenv.lib.optional withSelinux libselinux;
+    [ linuxHeaders libcap libuuid libffi ] ++
+    getDeps featureBuildInputs ++
+    stdenv.lib.optional withKexectools kexectools;
 
   #dontAddPrefix = true;
 
-  mesonFlags = [
-    "-Dloadkeys-path=${kbd}/bin/loadkeys"
-    "-Dsetfont-path=${kbd}/bin/setfont"
-    "-Dtty-gid=3" # tty in NixOS has gid 3
-    # "-Dtests=" # TODO
-    "-Dlz4=true"
-    "-Dhostnamed=true"
-    "-Dnetworkd=true"
-    "-Dsysusers=false"
-    "-Dtimedated=true"
-    "-Dtimesyncd=true"
-    "-Dfirstboot=false"
-    "-Dlocaled=true"
-    "-Dresolve=true"
-    "-Dsplit-usr=false"
-    "-Dlibcurl=false"
-    "-Dlibidn=false"
-    "-Dlibidn2=true"
-    "-Dquotacheck=false"
-    "-Dldconfig=false"
-    "-Dsmack=true"
-    "-Dsystem-uid-max=499" #TODO: debug why awking around in /etc/login.defs doesn't work
-    "-Dsystem-gid-max=499"
-    # "-Dtime-epoch=1"
-
-    (if stdenv.isAarch32 || stdenv.isAarch64 || !stdenv.hostPlatform.isEfi then "-Dgnu-efi=false" else "-Dgnu-efi=true")
-    "-Defi-libdir=${toString gnu-efi}/lib"
-    "-Defi-includedir=${toString gnu-efi}/include/efi"
-    "-Defi-ldsdir=${toString gnu-efi}/lib"
-
-    "-Dsysvinit-path="
-    "-Dsysvrcnd-path="
-
-    "-Dkill-path=${coreutils}/bin/kill"
-    "-Dkmod-path=${kmod}/bin/kmod"
-    "-Dsulogin-path=${utillinux}/bin/sulogin"
-    "-Dmount-path=${utillinux}/bin/mount"
-    "-Dumount-path=${utillinux}/bin/umount"
-  ];
-
+  # Passing either mesonFlags or mesonFlagsArray via the environment makes it
+  # very difficult to preserve flags which might contain whitespace or shell
+  # special characters, so we use bash syntax to set mesonFlagsArray instead.
   preConfigure = ''
-    mesonFlagsArray+=(-Dntp-servers="0.nixos.pool.ntp.org 1.nixos.pool.ntp.org 2.nixos.pool.ntp.org 3.nixos.pool.ntp.org")
-    mesonFlagsArray+=(-Ddbuspolicydir=$out/etc/dbus-1/system.d)
-    mesonFlagsArray+=(-Ddbussessionservicedir=$out/share/dbus-1/services)
-    mesonFlagsArray+=(-Ddbussystemservicedir=$out/share/dbus-1/system-services)
-    mesonFlagsArray+=(-Dpamconfdir=$out/etc/pam.d)
-    mesonFlagsArray+=(-Drootprefix=$out)
-    mesonFlagsArray+=(-Drootlibdir=$lib/lib)
-    mesonFlagsArray+=(-Dpkgconfiglibdir=$dev/lib/pkgconfig)
-    mesonFlagsArray+=(-Dpkgconfigdatadir=$dev/share/pkgconfig)
+    mesonFlagsArray+=(${lib.concatStringsSep " " [
+      (lib.escapeShellArgs (lib.mapAttrsToList featureFlag finalFeatures))
+      "-Ddbuspolicydir=$out/etc/dbus-1/system.d"
+      "-Ddbussessionservicedir=$out/share/dbus-1/services"
+      "-Ddbussystemservicedir=$out/share/dbus-1/system-services"
+      "-Dpamconfdir=$out/etc/pam.d"
+      "-Dpkgconfigdatadir=$dev/share/pkgconfig"
+      "-Dpkgconfiglibdir=$dev/lib/pkgconfig"
+      "-Drootlibdir=$lib/lib"
+      "-Drootprefix=$out"
+    ]})
 
     export LC_ALL="en_US.UTF-8";
     # FIXME: patch this in systemd properly (and send upstream).
@@ -158,6 +288,11 @@ in stdenv.mkDerivation rec {
       --replace "POLKIT_AGENT_BINARY_PATH" "_POLKIT_AGENT_BINARY_PATH" \
       --replace "SYSTEMD_BINARY_PATH" "_SYSTEMD_BINARY_PATH" \
       --replace "SYSTEMD_CGROUP_AGENT_PATH" "_SYSTEMD_CGROUP_AGENT_PATH"
+
+    if meson configure | grep ' auto ' | grep -v '^ *remote '; then
+      echo "The above features should be explicitly set. Aborting."
+      exit 1
+    fi
   '';
 
   NIX_CFLAGS_COMPILE =
@@ -173,7 +308,7 @@ in stdenv.mkDerivation rec {
       "-USYSTEMD_BINARY_PATH" "-DSYSTEMD_BINARY_PATH=\"/run/current-system/systemd/lib/systemd/systemd\""
     ];
 
-  doCheck = false; # fails a bunch of tests
+  doCheck = enabledFeature "tests";
 
   postInstall = ''
     # sysinit.target: Don't depend on
@@ -213,6 +348,8 @@ in stdenv.mkDerivation rec {
   # runtime; otherwise we can't and we need to reboot.
   passthru.interfaceVersion = 2;
 
+  passthru.features = finalFeatures;
+
   meta = with stdenv.lib; {
     homepage = http://www.freedesktop.org/wiki/Software/systemd;
     description = "A system and service manager for Linux";
