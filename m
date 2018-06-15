From: "Volth" <volth@webmaster.ms>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] anbox: init at 10.1
Date: Fri, 15 Jun 2018 18:45:47 +0000
Message-ID: <42076.patch.b1dc84b6a0e9@nixpkgs.nixlore.dev>
In-Reply-To: <42076@nixpkgs.nixlore.dev>
References: <42076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42076/commits/b1dc84b6a0e9fcbde9e95422341ffbc05b25033d
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/virtualisation/anbox.nix        |  47 ++++++
 .../virtualization/anbox/default.nix          | 158 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   4 +
 4 files changed, 210 insertions(+)
 create mode 100644 nixos/modules/virtualisation/anbox.nix
 create mode 100644 pkgs/applications/virtualization/anbox/default.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 71e0bf1461f3..1564b31637ff 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -779,6 +779,7 @@
   ./tasks/trackpoint.nix
   ./tasks/powertop.nix
   ./testing/service-runner.nix
+  ./virtualisation/anbox.nix
   ./virtualisation/container-config.nix
   ./virtualisation/containers.nix
   ./virtualisation/docker.nix
diff --git a/nixos/modules/virtualisation/anbox.nix b/nixos/modules/virtualisation/anbox.nix
new file mode 100644
index 000000000000..a489ffa63f7d
--- /dev/null
+++ b/nixos/modules/virtualisation/anbox.nix
@@ -0,0 +1,47 @@
+# Systemd services for anbox.
+
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+
+  cfg = config.virtualisation.anbox;
+
+  kernelPackages = config.boot.kernelPackages;
+
+in
+
+{
+  ###### interface
+
+  options.virtualisation.anbox = {
+    enable = mkEnableOption "Anbox Container Management Daemon";
+  };
+
+  ###### implementation
+
+  config = mkIf cfg.enable {
+    virtualisation.lxc.enable = true;
+
+    environment.systemPackages = [ pkgs.anbox.exe ];
+
+    boot.kernelModules = [ "ashmem" "binder" ];
+    boot.extraModulePackages = with kernelPackages.anbox; [ ashmem binder ];
+
+    services.udev.extraRules = ''
+      KERNEL=="binder", MODE="0666"
+      KERNEL=="ashmem", MODE="0666"
+    '';
+
+    systemd.services.anbox-container-manager = {
+      description = "Anbox Container Management Daemon";
+
+      wantedBy = [ "multi-user.target" ];
+      after = [ "systemd-udev-settle.service" ];
+
+      serviceConfig.ExecStart = "${pkgs.anbox.exe}/bin/anbox container-manager --data-path=/var/lib/anbox --android-image=${pkgs.anbox.image} --privileged";
+    };
+  };
+
+}
diff --git a/pkgs/applications/virtualization/anbox/default.nix b/pkgs/applications/virtualization/anbox/default.nix
new file mode 100644
index 000000000000..ebfd45a5f508
--- /dev/null
+++ b/pkgs/applications/virtualization/anbox/default.nix
@@ -0,0 +1,158 @@
+{ stdenv, fetchurl, fetchpatch, fetchFromGitHub, fetchbzr, cmake, pkgconfig, boost, libxml2, dbus, gtest, gmock
+, lcov, SDL2, mesa_glu, protobuf, lxc, glm, xorg, linuxPackages, pythonPackages, bash, coreutils, python2, SDL2_image
+, makeWrapper, libglvnd, kernel ? null, systemd }:
+
+let
+  properties-cpp = stdenv.mkDerivation rec {
+    name = "properties-cpp-${rev}";
+    rev = "0.0.1+14.10.20140730-0ubuntu1";
+    src = fetchbzr {
+      url = "http://bazaar.launchpad.net/~phablet-team/properties-cpp/trunk";
+      inherit rev;
+      sha256 = "03lf092r71pnvqypv5rg27qczvfbbblrrc3nz6m9mp7j4yfp012w";
+    };
+    nativeBuildInputs = [ cmake pkgconfig pythonPackages.gcovr lcov ];
+    preConfigure = ''
+      substituteInPlace CMakeLists.txt --replace 'include(cmake/PrePush.cmake)' "" # skip making .deb
+      # Don't build tests
+      truncate -s 0 tests/CMakeLists.txt
+    '';
+  };
+
+  process-cpp = stdenv.mkDerivation rec {
+    name = "process-cpp-${version}";
+    version = "3.0.1";
+    src = fetchurl {
+      url = "https://launchpad.net/ubuntu/+archive/primary/+files/process-cpp_${version}.orig.tar.gz";
+      sha256 = "0ssap5i0y8qqkzcwh6bg0mybdr4gqg075if9j5vgblwr9qw3vl9k";
+    };
+    nativeBuildInputs = [ cmake pkgconfig ];
+    propagatedBuildInputs = [ boost properties-cpp ];
+    buildInputs = [ gtest ];
+    cmakeFlags = "-DGMOCK_SOURCE_DIR=${gmock.src}";
+    postInstall = ''
+      rm -rf $out/include/{gmock,gtest} $out/lib/lib{gmock,gtest}{,_main}.a
+    '';
+  };
+
+  dbus-cpp = stdenv.mkDerivation rec {
+    name = "dbus-cpp-${rev}";
+    rev = "5.0.0+18.04.20171031-0ubuntu1";
+    src = fetchbzr {
+      url = "http://bazaar.launchpad.net/~phablet-team/dbus-cpp/trunk";
+      inherit rev;
+      sha256 = "1q3k5d5xm3y1k7b5r6jmd0m2kllivz3fxb57qmzzgzf8rab66l8c";
+    };
+    nativeBuildInputs = [ cmake pkgconfig ];
+    propagatedBuildInputs = [ process-cpp libxml2 dbus ];
+    buildInputs = [ gtest ];
+    preConfigure = ''
+      substituteInPlace CMakeLists.txt --replace 'include(cmake/PrePush.cmake)' "" # skip making .deb
+      # Don't build tests
+      truncate -s 0 tests/CMakeLists.txt
+    '';
+    cmakeFlags = "-DDBUS_CPP_VERSION_MAJOR=5 -DDBUS_CPP_VERSION_MINOR=0 -DDBUS_CPP_VERSION_PATCH=0 -DGMOCK_SOURCE_DIR=${gmock.src}";
+    NIX_CFLAGS_COMPILE = "-Wno-error";
+    postInstall = ''
+      rm -rf $out/include/{gmock,gtest} $out/lib/lib{gmock,gtest}{,_main}.a $out/libexec
+    '';
+    patches = [
+      (fetchpatch {
+        url = "https://aur.archlinux.org/cgit/aur.git/plain/boost-asio-1-66.patch?h=dbus-cpp";
+        name = "boost-asio-1-66.patch";
+        sha256 = "11byp28rnjnxsxj99jl04my5v5j7fs62r02dcgpdr3ncfc9vqj9b";
+      })
+    ];
+  };
+
+  rev = "69e75c9";
+  version = "10.1-unstable-${rev}";
+  src = fetchFromGitHub {
+    owner = "anbox";
+    repo = "anbox";
+    inherit rev;
+    sha256 = "151c657iza46v7nr443b0ryqb0vd6nz6yrk17wpb9xwb3y853qk5";
+  };
+  modules_src = fetchFromGitHub {
+    owner = "anbox";
+    repo = "anbox-modules";
+    rev = "5635fc41a23ba415af41f80d12251a74f91ffbb6";
+    sha256 = "0gds35svblkrgynii8j5b9mfm5n8r9rq8ddmx38v5z7qlmdnlr6y";
+  };
+  meta = with stdenv.lib; {
+    homepage = "http://anbox.io";
+    description = "Container based approach to boot a full Android system";
+    license = licenses.gpl3;
+    platforms = platforms.linux;
+    maintainers = [ maintainers.bkchr ];
+  };
+in {
+  ashmem = stdenv.mkDerivation {
+    name = "anbox-ashmem-${version}";
+    inherit meta;
+    src = modules_src;
+    sourceRoot = "source/ashmem";
+    hardeningDisable = [ "pic" ];
+    makeFlags = "KERNEL_SRC=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build DESTDIR=$(out)";
+    nativeBuildInputs = kernel.moduleBuildDependencies;
+    postInstall = ''
+      mkdir -p $out/lib/modules/${kernel.modDirVersion}/extra/anbox
+      mv $out/ashmem_linux.ko $out/lib/modules/${kernel.modDirVersion}/extra/anbox/ashmem.ko
+    '';
+  };
+
+  binder = stdenv.mkDerivation {
+    name = "anbox-binder-${version}";
+    inherit meta;
+    src = modules_src;
+    sourceRoot = "source/binder";
+    hardeningDisable = [ "pic" ];
+    makeFlags = "KERNEL_SRC=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build DESTDIR=$(out)";
+    nativeBuildInputs = kernel.moduleBuildDependencies;
+    postInstall = ''
+      mkdir -p $out/lib/modules/${kernel.modDirVersion}/extra/anbox
+      mv $out/binder_linux.ko $out/lib/modules/${kernel.modDirVersion}/extra/anbox/binder.ko
+    '';
+  };
+
+  exe = stdenv.mkDerivation {
+    name = "anbox-${version}";
+    inherit src meta;
+  
+    nativeBuildInputs = [ cmake pkgconfig ];
+
+    buildInputs = [
+      boost SDL2 mesa_glu glm protobuf dbus-cpp lxc
+      gtest xorg.libpthreadstubs xorg.libXdmcp SDL2_image
+      makeWrapper
+    ];
+
+    preConfigure = ''
+      # Don't build tests
+      truncate -s 0 cmake/FindGMock.cmake
+      truncate -s 0 tests/CMakeLists.txt
+
+      substituteInPlace scripts/gen-emugl-entries.py --replace '/usr/bin/env python2' "${python2}/bin/python"
+    '';
+    cmakeFlags = "-DCMAKE_INSTALL_LIBDIR=lib";
+  
+    postInstall = ''
+      cat > $out/bin/runme <<EOF
+      #!${bash}/bin/bash
+
+      $out/bin/anbox session-manager &
+      ${coreutils}/bin/sleep 2
+
+      $out/bin/anbox launch --package=org.anbox.appmgr --component=org.anbox.appmgr.AppViewActivity
+      EOF
+      chmod +x $out/bin/runme
+
+      wrapProgram "$out/bin/anbox" --prefix LD_LIBRARY_PATH : ${stdenv.lib.makeLibraryPath [libglvnd]}
+    '';
+  };
+
+  anbox-image = fetchurl {
+    url = "https://build.anbox.io/android-images/2018/06/12/android_amd64.img";
+    sha256 = "5c4b8f7caeaf604770e37a29b65c7711b26d009a548b4fac8dfb77585e56dc73";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 01539ccda6f9..7a959d340059 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13634,6 +13634,8 @@ with pkgs;
 
     amdgpu-pro = callPackage ../os-specific/linux/amdgpu-pro { };
 
+    anbox = callPackage ../applications/virtualization/anbox { };
+
     batman_adv = callPackage ../os-specific/linux/batman-adv {};
 
     bcc = callPackage ../os-specific/linux/bcc {
@@ -14897,6 +14899,8 @@ with pkgs;
   android-studio = androidStudioPackages.stable;
   android-studio-preview = androidStudioPackages.beta;
 
+  anbox = callPackage ../applications/virtualization/anbox { };
+
   antfs-cli = callPackage ../applications/misc/antfs-cli {};
 
   antimony = libsForQt5.callPackage ../applications/graphics/antimony {};
