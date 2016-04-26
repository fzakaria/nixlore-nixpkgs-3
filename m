From: "Christian Theune" <ct@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] Install Qemu guest agent, fix support for fsfreeze.
Date: Tue, 26 Apr 2016 09:01:22 +0000
Message-ID: <14995.patch.612ab30862d4@nixpkgs.nixlore.dev>
In-Reply-To: <14995@nixpkgs.nixlore.dev>
References: <14995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14995/commits/612ab30862d44f1e38f02acaa00f5a10acf30e9e
X-GitHub-Login: plumps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re #20505
---
 .../infrastructure/fcio/default.nix           | 16 ++++
 .../modules/flyingcircus/packages/default.nix |  5 +-
 .../packages/no-etc-install.patch             | 11 +++
 .../flyingcircus/packages/qemu-2.5.nix        | 79 +++++++++++++++++++
 4 files changed, 110 insertions(+), 1 deletion(-)
 create mode 100644 nixos/modules/flyingcircus/packages/no-etc-install.patch
 create mode 100644 nixos/modules/flyingcircus/packages/qemu-2.5.nix

diff --git a/nixos/modules/flyingcircus/infrastructure/fcio/default.nix b/nixos/modules/flyingcircus/infrastructure/fcio/default.nix
index 48f30f736476..95948467f772 100644
--- a/nixos/modules/flyingcircus/infrastructure/fcio/default.nix
+++ b/nixos/modules/flyingcircus/infrastructure/fcio/default.nix
@@ -13,6 +13,22 @@ in
       <nixpkgs/nixos/modules/profiles/qemu-guest.nix>
   ];
 
+  systemd.services.qemu-guest-agent = {
+    description = "The Qemu guest agent.";
+    wantedBy = [ "basic.target" ];
+    serviceConfig = {
+      ExecStart = "${pkgs.qemu}/bin/qemu-ga -m virtio-serial -p /dev/virtio-ports/org.qemu.guest_agent.0";
+      Restart = "always";
+      RestartSec = "5s";
+    };
+  };
+
+  # XXX This is rather sad, but Qemu can't ignore the mount and then we can't
+  # freeze the filesystem properly. :(
+  # Would need qemu to help here and notice that this is the same device as
+  # the root.
+  nix.readOnlyStore = false;
+
   boot.blacklistedKernelModules = [ "bochs_drm" ];
   boot.initrd.supportedFilesystems = [ "xfs" ];
   boot.kernelParams = [
diff --git a/nixos/modules/flyingcircus/packages/default.nix b/nixos/modules/flyingcircus/packages/default.nix
index aaf63980e385..f4c5d53e3169 100644
--- a/nixos/modules/flyingcircus/packages/default.nix
+++ b/nixos/modules/flyingcircus/packages/default.nix
@@ -1,6 +1,5 @@
 { ... }:
 
-
 {
   nixpkgs.config.packageOverrides = pkgs: rec {
 
@@ -10,6 +9,10 @@
     nagiosplugin = pkgs.callPackage ./nagiosplugin.nix { };
 
     percona = pkgs.callPackage ./percona.nix { boost = boost159; };
+    qemu = pkgs.callPackage ./qemu-2.5.nix {
+      inherit (pkgs.darwin.apple_sdk.frameworks) CoreServices Cocoa;
+      x86Only = true;
+    };
 
     sensu = pkgs.callPackage ./sensu { };
     uchiwa = pkgs.callPackage ./uchiwa { };
diff --git a/nixos/modules/flyingcircus/packages/no-etc-install.patch b/nixos/modules/flyingcircus/packages/no-etc-install.patch
new file mode 100644
index 000000000000..944546196fc8
--- /dev/null
+++ b/nixos/modules/flyingcircus/packages/no-etc-install.patch
@@ -0,0 +1,11 @@
+--- a/Makefile
++++ b/Makefile
+@@ -418,7 +418,7 @@
+
+
+ install: all $(if $(BUILD_DOCS),install-doc) \
+-install-datadir install-localstatedir
++install-datadir
+ ifneq ($(TOOLS),)
+    $(call install-prog,$(TOOLS),$(DESTDIR)$(bindir))
+ endif
diff --git a/nixos/modules/flyingcircus/packages/qemu-2.5.nix b/nixos/modules/flyingcircus/packages/qemu-2.5.nix
new file mode 100644
index 000000000000..158231a6e646
--- /dev/null
+++ b/nixos/modules/flyingcircus/packages/qemu-2.5.nix
@@ -0,0 +1,79 @@
+{ stdenv, fetchurl, python, zlib, pkgconfig, glib, ncurses, perl, pixman
+, vde2, alsaLib, texinfo, libuuid, flex, bison, lzo, snappy
+, libaio, gnutls, nettle
+, makeWrapper
+, attr, libcap, libcap_ng
+, CoreServices, Cocoa, rez, setfile
+, numaSupport ? stdenv.isLinux, numactl
+, seccompSupport ? stdenv.isLinux, libseccomp
+, pulseSupport ? !stdenv.isDarwin, libpulseaudio
+, sdlSupport ? !stdenv.isDarwin, SDL
+, vncSupport ? true, libjpeg, libpng
+, spiceSupport ? !stdenv.isDarwin, spice, spice_protocol, usbredir
+, x86Only ? false
+}:
+
+with stdenv.lib;
+let
+  version = "2.5.0";
+  audio = optionalString (hasSuffix "linux" stdenv.system) "alsa,"
+    + optionalString pulseSupport "pa,"
+    + optionalString sdlSupport "sdl,";
+in
+
+stdenv.mkDerivation rec {
+  name = "qemu-" + stdenv.lib.optionalString x86Only "x86-only-" + version;
+
+  src = fetchurl {
+    url = "http://wiki.qemu.org/download/qemu-${version}.tar.bz2";
+    sha256 = "1m3j6xl7msrniidkvr5pw9d44yba5m7hm42xz8xy77v105s8hhrl";
+  };
+
+  buildInputs =
+    [ python zlib pkgconfig glib ncurses perl pixman
+      vde2 texinfo libuuid flex bison makeWrapper lzo snappy
+      gnutls nettle
+    ]
+    ++ optionals stdenv.isDarwin [ CoreServices Cocoa rez setfile ]
+    ++ optionals seccompSupport [ libseccomp ]
+    ++ optionals numaSupport [ numactl ]
+    ++ optionals pulseSupport [ libpulseaudio ]
+    ++ optionals sdlSupport [ SDL ]
+    ++ optionals vncSupport [ libjpeg libpng ]
+    ++ optionals spiceSupport [ spice_protocol spice usbredir ]
+    ++ optionals stdenv.isLinux [ alsaLib libaio libcap_ng libcap attr ];
+
+  enableParallelBuilding = true;
+
+  patches = [ ./no-etc-install.patch ];
+
+  configureFlags =
+    [ "--smbd=smbd" # use `smbd' from $PATH
+      "--audio-drv-list=${audio}"
+      "--sysconfdir=/etc"
+      "--localstatedir=/var"
+    ]
+    ++ optional numaSupport "--enable-numa"
+    ++ optional seccompSupport "--enable-seccomp"
+    ++ optional spiceSupport "--enable-spice"
+    ++ optional x86Only "--target-list=i386-softmmu,x86_64-softmmu"
+    ++ optional stdenv.isDarwin "--enable-cocoa"
+    ++ optional stdenv.isLinux "--enable-linux-aio";
+
+  postInstall =
+    ''
+      # Add a ‘qemu-kvm’ wrapper for compatibility/convenience.
+      p="$out/bin/qemu-system-${if stdenv.system == "x86_64-linux" then "x86_64" else "i386"}"
+      if [ -e "$p" ]; then
+        makeWrapper "$p" $out/bin/qemu-kvm --add-flags "\$([ -e /dev/kvm ] && echo -enable-kvm)"
+      fi
+    '';
+
+  meta = with stdenv.lib; {
+    homepage = http://www.qemu.org/;
+    description = "A generic and open source machine emulator and virtualizer";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ viric eelco ];
+    platforms = platforms.linux ++ platforms.darwin;
+  };
+}
