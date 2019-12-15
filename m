From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hqemu: init at 2.5.2
Date: Sun, 15 Dec 2019 19:08:53 +0000
Message-ID: <75705.patch.ce30f2da3d8d@nixpkgs.nixlore.dev>
In-Reply-To: <75705@nixpkgs.nixlore.dev>
References: <75705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75705/commits/ce30f2da3d8d36bfd85d2479a48e72d128f97caf
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

heavily based on existing qemu package
---
 .../hqemu/9p-ignore-noatime.patch             |  14 ++
 .../virtualization/hqemu/default.nix          | 159 ++++++++++++++++++
 .../virtualization/hqemu/fix-qemu-ga.patch    |  22 +++
 .../virtualization/hqemu/no-etc-install.patch |  13 ++
 pkgs/top-level/all-packages.nix               |   4 +
 5 files changed, 212 insertions(+)
 create mode 100644 pkgs/applications/virtualization/hqemu/9p-ignore-noatime.patch
 create mode 100644 pkgs/applications/virtualization/hqemu/default.nix
 create mode 100644 pkgs/applications/virtualization/hqemu/fix-qemu-ga.patch
 create mode 100644 pkgs/applications/virtualization/hqemu/no-etc-install.patch

diff --git a/pkgs/applications/virtualization/hqemu/9p-ignore-noatime.patch b/pkgs/applications/virtualization/hqemu/9p-ignore-noatime.patch
new file mode 100644
index 000000000000..ed8165eecc9a
--- /dev/null
+++ b/pkgs/applications/virtualization/hqemu/9p-ignore-noatime.patch
@@ -0,0 +1,14 @@
+context-adjusted adaptation of upstream commit cdc3e7eeafa9f683214d2c15d52ef384c3de6611
+
+diff --git a/hw/9pfs/9p.c b/hw/9pfs/9p.c
+index 55821343e5..0b8425fe18 100644
+--- a/hw/9pfs/virtio-9p.c
++++ b/hw/9pfs/virtio-9p.c
+@@ -100,7 +100,6 @@ static int dotl_to_open_flags(int flags)
+         { P9_DOTL_LARGEFILE, O_LARGEFILE },
+         { P9_DOTL_DIRECTORY, O_DIRECTORY },
+         { P9_DOTL_NOFOLLOW, O_NOFOLLOW },
+-        { P9_DOTL_NOATIME, O_NOATIME },
+         { P9_DOTL_SYNC, O_SYNC },
+     };
+ 
diff --git a/pkgs/applications/virtualization/hqemu/default.nix b/pkgs/applications/virtualization/hqemu/default.nix
new file mode 100644
index 000000000000..e487085e1524
--- /dev/null
+++ b/pkgs/applications/virtualization/hqemu/default.nix
@@ -0,0 +1,159 @@
+{ stdenv, fetchurl, python, zlib, pkgconfig, glib
+, ncurses, perl, pixman, vde2, alsaLib, texinfo, flex
+, bison, lzo, snappy, libaio, gnutls, nettle, curl, llvmPackages_6
+, makeWrapper
+, attr, libcap, libcap_ng
+, numaSupport ? stdenv.isLinux && !stdenv.isAarch32, numactl
+, seccompSupport ? false, libseccomp
+, pulseSupport ? true, libpulseaudio
+, sdlSupport ? true, SDL
+, gtkSupport ? true, gtk3, gettext, vte
+, vncSupport ? true, libjpeg, libpng
+, spiceSupport ? true, spice, spice-protocol
+, usbredirSupport ? spiceSupport, usbredir
+, cephSupport ? false, ceph
+, openGLSupport ? sdlSupport, mesa, epoxy, libdrm
+, virglSupport ? openGLSupport, virglrenderer
+, smbdSupport ? false, samba
+, hostCpuOnly ? false
+, hostCpuTargets ? (if hostCpuOnly
+                    then (stdenv.lib.optional stdenv.isx86_64 "i386-softmmu"
+                          ++ ["${stdenv.hostPlatform.qemuArch}-softmmu"])
+                    else null)
+}:
+
+with stdenv.lib;
+
+let
+  supportedTargets = crossLists (a: b: "${a}-${b}") [
+    [ "i386" "x86_64" "aarch64" "arm" ]
+    ([ "softmmu" ] ++ optional stdenv.isLinux "linux-user")
+  ];
+  # leaving the target list unspecified causes broken targets to be built too
+  hostCpuTargets_ = if hostCpuTargets != null then hostCpuTargets else supportedTargets;
+  unsupportedTargets = subtractLists supportedTargets hostCpuTargets_;
+in
+  assert unsupportedTargets == [];
+
+let
+  audio = optionalString (hasSuffix "linux" stdenv.hostPlatform.system) "alsa,"
+    + optionalString pulseSupport "pa,"
+    + optionalString sdlSupport "sdl,";
+
+  version = "2.5.2";
+  src = fetchurl {
+    name = "hqemu-${version}.tar.gz";
+    url = "http://csl.iis.sinica.edu.tw/hqemu/download.php?v=${version}";
+    sha256 = "1h92c9m1458drvkfpbgxxyvvpk7x99l021ls61j73cldhxnjmgpg";
+  };
+  llvmPatch = stdenv.mkDerivation {
+    inherit src;
+    name = "llvm-hqemu.patch";
+    installPhase = "cp patch/llvm/llvm-6.0.patch $out";
+    phases = ["unpackPhase" "installPhase"];
+  };
+  llvmTools = llvmPackages_6.tools.extend (self: super: {
+    llvm = super.llvm.overrideAttrs (super_: { patches = super_.patches ++ [ llvmPatch ]; });
+  });
+in
+
+stdenv.mkDerivation rec {
+  inherit src version;
+  pname = "hqemu";
+
+  nativeBuildInputs = [ python python.pkgs.sphinx pkgconfig flex bison ];
+  buildInputs =
+    [ zlib glib ncurses perl pixman
+      vde2 texinfo makeWrapper lzo snappy
+      gnutls nettle curl llvmTools.llvm llvmTools.clang
+    ]
+    ++ optionals seccompSupport [ libseccomp ]
+    ++ optionals numaSupport [ numactl ]
+    ++ optionals pulseSupport [ libpulseaudio ]
+    ++ optionals sdlSupport [ SDL ]
+    ++ optionals gtkSupport [ gtk3 gettext vte ]
+    ++ optionals vncSupport [ libjpeg libpng ]
+    ++ optionals spiceSupport [ spice-protocol spice ]
+    ++ optionals usbredirSupport [ usbredir ]
+    ++ optionals stdenv.isLinux [ alsaLib libaio libcap_ng libcap attr ]
+    ++ optionals cephSupport [ ceph ]
+    ++ optionals openGLSupport [ mesa epoxy libdrm ]
+    ++ optionals virglSupport [ virglrenderer ]
+    ++ optionals smbdSupport [ samba ];
+
+  enableParallelBuilding = true;
+
+  outputs = [ "out" "ga" ];
+
+  patches = [
+    ./no-etc-install.patch
+    ./fix-qemu-ga.patch
+    ./9p-ignore-noatime.patch
+  ];
+
+  # avoid an apparent collision in registered command-line parameters
+  postPatch = ''
+    substituteInPlace llvm/llvm.cpp --replace '"threads"' '"hthreads"'
+  '';
+
+  hardeningDisable = [ "stackprotector" ];
+
+  preConfigure = ''
+    unset CPP # intereferes with dependency calculation
+  '' + optionalString stdenv.hostPlatform.isMusl ''
+    NIX_CFLAGS_COMPILE+=" -D_LINUX_SYSINFO_H"
+  '';
+
+  configureFlags =
+    [ "--audio-drv-list=${audio}"
+      "--sysconfdir=/etc"
+      "--localstatedir=/var"
+      "--enable-docs"
+      "--enable-llvm"
+    ]
+    ++ optional numaSupport "--enable-numa"
+    ++ optional seccompSupport "--enable-seccomp"
+    ++ optional spiceSupport "--enable-spice"
+    ++ optional usbredirSupport "--enable-usb-redir"
+    ++ optional (hostCpuTargets_ != null) "--target-list=${stdenv.lib.concatStringsSep "," hostCpuTargets_}"
+    ++ optional stdenv.isLinux "--enable-linux-aio"
+    ++ optional gtkSupport "--enable-gtk"
+    ++ optional cephSupport "--enable-rbd"
+    ++ optional openGLSupport "--enable-opengl"
+    ++ optional virglSupport "--enable-virglrenderer"
+    ++ optional smbdSupport "--smbd=${samba}/bin/smbd";
+
+  doCheck = false; # tries to access /dev
+
+  postFixup =
+    ''
+      # copy qemu-ga (guest agent) to separate output
+      mkdir -p $ga/bin
+      cp $out/bin/qemu-ga $ga/bin/
+    '';
+
+  # Add a ‘qemu-kvm’ wrapper for compatibility/convenience.
+  postInstall = ''
+    if [ -x $out/bin/qemu-system-${stdenv.hostPlatform.qemuArch} ]; then
+      makeWrapper $out/bin/qemu-system-${stdenv.hostPlatform.qemuArch} \
+                  $out/bin/qemu-kvm \
+                  --add-flags "\$([ -e /dev/kvm ] && echo -enable-kvm)"
+    fi
+  '';
+
+  passthru = {
+    qemu-system-i386 = "bin/qemu-system-i386";
+  };
+
+  meta = with stdenv.lib; {
+    homepage = http://csl.iis.sinica.edu.tw/hqemu/;
+    description = "QEMU fork with LLVM optimizations for binary translation hot-spots";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ ris ];
+    platforms = platforms.linux;
+    knownVulnerabilities = [''
+      Being based on QEMU 2.5.0, this is presumably vulnerable to all QEMU weaknesses
+      discovered after that.
+    ''];
+  };
+}
diff --git a/pkgs/applications/virtualization/hqemu/fix-qemu-ga.patch b/pkgs/applications/virtualization/hqemu/fix-qemu-ga.patch
new file mode 100644
index 000000000000..c2f051e2b944
--- /dev/null
+++ b/pkgs/applications/virtualization/hqemu/fix-qemu-ga.patch
@@ -0,0 +1,22 @@
+diff --git a/qga/commands-posix.c b/qga/commands-posix.c
+index 0dc219d..9d020d3 100644
+--- a/qga/commands-posix.c
++++ b/qga/commands-posix.c
+@@ -102,6 +102,8 @@ void qmp_guest_shutdown(bool has_mode, const char *mode, Error **errp)
+         reopen_fd_to_null(1);
+         reopen_fd_to_null(2);
+
++        execle("/run/current-system/sw/bin/shutdown", "shutdown", "-h", shutdown_flag, "+0",
++               "hypervisor initiated shutdown", (char*)NULL, environ);
+         execle("/sbin/shutdown", "shutdown", "-h", shutdown_flag, "+0",
+                "hypervisor initiated shutdown", (char*)NULL, environ);
+         _exit(EXIT_FAILURE);
+@@ -189,6 +191,8 @@ void qmp_guest_set_time(bool has_time, int64_t time_ns, Error **errp)
+
+         /* Use '/sbin/hwclock -w' to set RTC from the system time,
+          * or '/sbin/hwclock -s' to set the system time from RTC. */
++        execle("/run/current-system/sw/bin/hwclock", "hwclock", has_time ? "-w" : "-s",
++               NULL, environ);
+         execle("/sbin/hwclock", "hwclock", has_time ? "-w" : "-s",
+                NULL, environ);
+         _exit(EXIT_FAILURE);
diff --git a/pkgs/applications/virtualization/hqemu/no-etc-install.patch b/pkgs/applications/virtualization/hqemu/no-etc-install.patch
new file mode 100644
index 000000000000..f1a39e5d5fa2
--- /dev/null
+++ b/pkgs/applications/virtualization/hqemu/no-etc-install.patch
@@ -0,0 +1,13 @@
+diff --git a/Makefile b/Makefile
+index 85862fb8..ed52c5ec 100644
+--- a/Makefile
++++ b/Makefile
+@@ -438,7 +438,7 @@ endif
+ 
+ 
+ install: all $(if $(BUILD_DOCS),install-doc) \
+-install-datadir install-localstatedir
++install-datadir
+ ifneq ($(TOOLS),)
+	$(call install-prog,$(subst qemu-ga,qemu-ga$(EXESUF),$(TOOLS)),$(DESTDIR)$(bindir))
+ endif
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 31bfa97e1f31..5238ac94bdf0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20740,6 +20740,10 @@ in
 
   qdirstat = libsForQt5.callPackage ../applications/misc/qdirstat {};
 
+  hqemu = callPackage ../applications/virtualization/hqemu {
+    python = python2;
+  };
+
   qemu = callPackage ../applications/virtualization/qemu {
     inherit (darwin.apple_sdk.frameworks) CoreServices Cocoa Hypervisor;
     inherit (darwin.stubs) rez setfile;
