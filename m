From: "Jussi Maki" <jussi.maki@vilea.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open-vm-tools: Add support for kernel modules
Date: Tue, 26 May 2015 10:57:33 +0000
Message-ID: <8004.patch.5f2dd8327df6@nixpkgs.nixlore.dev>
In-Reply-To: <8004@nixpkgs.nixlore.dev>
References: <8004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8004/commits/5f2dd8327df615f79374c75a890eff2472d65c45
X-GitHub-Login: joamaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/vmware-guest.nix | 18 ++++++-
 .../virtualization/open-vm-tools/default.nix  | 54 ++++++++++++++++---
 pkgs/top-level/all-packages.nix               |  4 +-
 3 files changed, 66 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/virtualisation/vmware-guest.nix b/nixos/modules/virtualisation/vmware-guest.nix
index 3f19f6a28b2b..c27aae0a99c6 100644
--- a/nixos/modules/virtualisation/vmware-guest.nix
+++ b/nixos/modules/virtualisation/vmware-guest.nix
@@ -4,11 +4,20 @@ with lib;
 
 let
   cfg = config.services.vmwareGuest;
-  open-vm-tools = pkgs.open-vm-tools;
+  open-vm-tools = pkgs.open-vm-tools.override {
+    kernel = if cfg.enableModules then config.boot.kernelPackages.kernel else null;
+  };
 in
 {
   options = {
-    services.vmwareGuest.enable = mkEnableOption "Enable VMWare Guest Support";
+    services.vmwareGuest = { 
+      enable = mkEnableOption "Enable VMWare Guest Support";
+
+      enableModules = mkOption {
+        default = false;
+        description = "Enable kernel modules to support additional hardware and shared folders";
+      };
+    };
   };
 
   config = mkIf cfg.enable {
@@ -17,6 +26,11 @@ in
       message = "VMWare guest is not currently supported on ${pkgs.stdenv.system}";
     } ];
 
+    boot = mkIf cfg.enableModules {
+       extraModulePackages = [ open-vm-tools ];
+       kernelModules = [ "vmhgfs" ];
+    };
+
     environment.systemPackages = [ open-vm-tools ];
 
     systemd.services.vmware =
diff --git a/pkgs/applications/virtualization/open-vm-tools/default.nix b/pkgs/applications/virtualization/open-vm-tools/default.nix
index 4f32ec55a0e1..70128e45af15 100644
--- a/pkgs/applications/virtualization/open-vm-tools/default.nix
+++ b/pkgs/applications/virtualization/open-vm-tools/default.nix
@@ -1,15 +1,19 @@
-{ stdenv, lib, fetchurl, makeWrapper, autoconf, automake,
+{ stdenv, lib, fetchurl, fetchpatch, makeWrapper, autoconf, automake,
   libmspack, openssl, pam, xercesc, icu, libdnet, procps, 
   x11, libXinerama, libXi, libXrender, libXrandr, libXtst,
-  pkgconfig, glib, gtk, gtkmm }:
+  pkgconfig, glib, gtk, gtkmm,
+  
+  kernel ? null,
+}:
 
 let
   majorVersion = "9.10";
   minorVersion = "0";
   patchSet = "2476743";
   version = "${majorVersion}.${minorVersion}-${patchSet}";
+  patchBaseUrl = "https://raw.githubusercontent.com/davispuh/open-vm-tools-dkms/0a796b509ab5c99f72e4502396f3bf9906f24642/";
 
-in stdenv.mkDerivation {
+in stdenv.mkDerivation rec {
   name = "open-vm-tools-${version}";
   src = fetchurl {
     url = "mirror://sourceforge/project/open-vm-tools/open-vm-tools/stable-${majorVersion}.x/open-vm-tools-${version}.tar.gz";
@@ -20,20 +24,58 @@ in stdenv.mkDerivation {
     [ autoconf automake makeWrapper libmspack openssl pam xercesc icu libdnet procps
       pkgconfig glib gtk gtkmm x11 libXinerama libXi libXrender libXrandr libXtst ];
 
-  patchPhase = ''
+  patches = [
+    (fetchpatch {
+      url = patchBaseUrl + "0001-Fix-vmxnet-module-on-kernels-3.16.patch";
+      sha256 = "0z72ffj7prinq4qb9hd4vjy7lwsic1c5rq5isc6ppvhnsmcj7g74";
+    })
+    (fetchpatch {
+      url = patchBaseUrl + "0002-Fix-d_alias-to-d_u.d_alias-for-kernel-3.18.patch";
+      sha256 = "1mzd57m86kdxy9zs9jfb20j1mp97fixbxkv4fjbi2sw2ia2n8bdn";
+    })
+    (fetchpatch {
+      url = patchBaseUrl + "0003-Fix-f_dentry-msghdr-kernel-3.19.patch";
+      sha256 = "07qbcv77jxqnkamdd0ar7qv8fvxqsdjdv4nfk5qr50bvzgqp1g45";
+    })
+    (fetchpatch {
+      url = patchBaseUrl + "0004-Support-backing-dev-info-kernel-4.0.patch";
+      sha256 = "0zqsjskfpi8fbmgqymnxsb35cf9x220rzlymckiyv7yzdgy2avvy";
+    })
+  ];
+
+  patchFlags = "-d . -Np2";
+   
+  prePatch = ''
+     # Do not treat compile warnings as errors
      sed -i s,-Werror,,g configure.ac
+     
+     # Do not check that kernel directory exits under lib/modules/.../build
+     sed -i '/if test.*LINUXDIR\/kernel/,/fi/d'  configure.ac
+     
+     # Fix install locations
      sed -i 's,^confdir = ,confdir = ''${prefix},' scripts/Makefile.am
      sed -i 's,etc/vmware-tools,''${prefix}/etc/vmware-tools,' services/vmtoolsd/Makefile.am
+  '' + 
+   (if kernel != null
+    then "sed -i 's,$(MODULES_DIR),$(out)/lib/modules/${kernel.modDirVersion},' modules/Makefile.am"
+    else "");
+
+  postPatch = ''
+     # Move compat_dentry.h into proper place
+     mv modules/linux/vmhgfs/shared/* modules/linux/shared/
   '';
 
   preConfigure = "autoreconf";
-  configureFlags = "--without-kernel-modules --without-xmlsecurity";
+  configureFlags = "--without-xmlsecurity --without-root-privileges " +
+    (if kernel != null
+     then "--with-linuxdir=${kernel.dev}/lib/modules/${kernel.modDirVersion}" 
+     else "--without-kernel-modules");
 
   meta = with stdenv.lib; {
     homepage = "https://github.com/vmware/open-vm-tools";
     description = "Set of tools for VMWare guests to improve host-guest interaction";
     longDescription = ''
-      A set of services and modules that enable several features in VMware products for 
+      A set of services and utilities that enable several features in VMware products for 
       better management of, and seamless user interactions with, guests. 
     '';
     license = licenses.gpl2;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1b8c86c5723c..d45ebf713285 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9612,14 +9612,13 @@ let
 
     klibcShrunk = lowPrio (callPackage ../os-specific/linux/klibc/shrunk.nix { });
 
-
     /* compiles but has to be integrated into the kernel somehow
        Let's have it uncommented and finish it..
     */
     ndiswrapper = callPackage ../os-specific/linux/ndiswrapper { };
 
     netatop = callPackage ../os-specific/linux/netatop { };
-
+    
     perf = callPackage ../os-specific/linux/kernel/perf.nix { };
 
     phc-intel = callPackage ../os-specific/linux/phc-intel { };
@@ -9796,6 +9795,7 @@ let
   open-vm-tools = callPackage ../applications/virtualization/open-vm-tools {
     inherit (xlibs) libXinerama libXi libXrender libXrandr libXtst;
     inherit (gnome) gtk gtkmm;
+    kernel = null;
   };
 
   gocode = callPackage ../development/tools/gocode { };
