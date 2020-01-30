From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/lsb.nix: init
Date: Thu, 30 Jan 2020 01:03:52 +0000
Message-ID: <78798.patch.e2aaf5eacda7@nixpkgs.nixlore.dev>
In-Reply-To: <78798@nixpkgs.nixlore.dev>
References: <78798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78798/commits/e2aaf5eacda7ccf83d1e8ace6418c184d433bb02
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add an LSB module to run binaries built for other distros. Two
sub-options are available:

  - enableDesktop: add extra desktop libraries like gtk & qt
  - support32Bit: support 32-bit binaries
---
 nixos/modules/config/lsb.nix  | 128 ++++++++++++++++++++++++++++++++++
 nixos/modules/module-list.nix |   1 +
 2 files changed, 129 insertions(+)
 create mode 100644 nixos/modules/config/lsb.nix

diff --git a/nixos/modules/config/lsb.nix b/nixos/modules/config/lsb.nix
new file mode 100644
index 000000000000..c8240c2e5883
--- /dev/null
+++ b/nixos/modules/config/lsb.nix
@@ -0,0 +1,128 @@
+{ config, pkgs, lib, ... }:
+
+{
+
+  options = {
+    environment.lsb.enable = lib.mkOption {
+      type = lib.types.bool;
+      description = ''
+        Enable approximate LSB binary compatibility. This allows
+        binaries that run on other distros to run on NixOS.
+      '';
+      default = false;
+    };
+
+    environment.lsb.enableDesktop = lib.mkOption {
+      type = lib.types.bool;
+      description = ''
+        Enable LSB Desktop extensions.
+      '';
+      default = true;
+    };
+
+    environment.lsb.support32Bit = lib.mkOption {
+      type = lib.types.bool;
+      description = ''
+         Enable LSB binary compatibility.
+       '';
+      default = false;
+    };
+  };
+
+  config = let
+    # based on LSB 5.0
+    # reference: http://refspecs.linuxfoundation.org/LSB_5.0.0/LSB-Common/LSB-Common/requirements.html#RLIBRARIES
+
+    libsFromPkgs = pkgs: with pkgs; [
+      # Core
+      glibc gcc.cc zlib ncurses5 linux-pam nspr nspr nss openssl
+
+      # Runtime Languages
+      libxml2 libxslt
+
+      # Bonus (not in LSB)
+      bzip2 curl expat libusb1 libcap dbus
+
+    ] ++ lib.optionals config.environment.lsb.enableDesktop [
+      # Desktop
+
+      ## Graphics Libraries (X11)
+      xorg.libX11 xorg.libxcb xorg.libSM xorg.libICE xorg.libXt
+      xorg.libXft xorg.libXrender xorg.libXext xorg.libXi xorg.libXtst
+      libxkbcommon
+
+      ## OpenGL Libraries
+      libGL libGLU
+
+      ## Misc. desktop
+      libpng12 libjpeg fontconfig freetype libtiff cairo pango atk
+
+      ## GTK+ Stack Libraries
+      gtk2 gdk-pixbuf glib dbus-glib
+
+      ## Qt Libraries
+      qt4
+
+      ## Sound libraries
+      alsaLib openal
+
+      ## SDL
+      SDL SDL_image SDL_mixer SDL_ttf SDL2 SDL2_image SDL2_mixer SDL2_ttf
+
+      # Imaging
+      cups libsane
+
+      # Trial Use
+      libpng15 gtk3
+
+    ];
+
+    base-libs32 = pkgs.buildEnv {
+      name = "fhs-base-libs32";
+      paths = map lib.getLib (libsFromPkgs pkgs.pkgsi686Linux);
+      extraOutputsToInstall = ["lib"];
+      pathsToLink = ["/lib"];
+      ignoreCollisions = true;
+    };
+
+    base-libs64 = pkgs.buildEnv {
+      name = "fhs-base-libs64";
+      paths = map lib.getLib (libsFromPkgs pkgs);
+      extraOutputsToInstall = ["lib"];
+      pathsToLink = ["/lib"];
+      ignoreCollisions = true;
+    };
+  in lib.mkIf config.environment.lsb.enable ({
+    environment.sessionVariables.LD_LIBRARY_PATH =
+      "${base-libs64}/lib${lib.optionalString config.environment.lsb.support32Bit ":${base-libs32}/lib"}";
+
+    environment.systemPackages = with pkgs; [
+      # Core
+      bc gnum4 man lsb-release file psmisc ed gettext util-linux
+
+      # Languages
+      python2 perl python3
+
+      # Misc.
+      pciutils which usbutils
+
+      # Bonus
+      bzip2
+    ] ++ lib.optionals config.environment.lsb.enableDesktop [
+      # Desktop
+      xdg_utils xorg.xrandr fontconfig cups
+
+      # Imaging
+      foomatic_filters ghostscript
+    ];
+
+    environment.ld-linux = true;
+  } // lib.mkIf config.environment.lsb.enableDesktop {
+    hardware.opengl.enable = lib.mkDefault true;
+    hardware.pulseaudio.enable = lib.mkDefault true;
+  } // lib.mkIf (config.environment.lsb.support32Bit && config.environment.lsb.enableDesktop) {
+    hardware.opengl.driSupport32Bit = lib.mkDefault true;
+    hardware.pulseaudio.support32Bit = lib.mkDefault true;
+  });
+
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 53b10ec39ef7..bbb51db486d3 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -20,6 +20,7 @@
   ./config/krb5/default.nix
   ./config/ldap.nix
   ./config/locale.nix
+  ./config/lsb.nix
   ./config/malloc.nix
   ./config/networking.nix
   ./config/no-x-libs.nix
