From: "blanky0230" <blanky0230@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] tuxedo-keyboar: create and register module for tuxedo-keyboard driver.
Date: Thu, 21 Nov 2019 22:25:31 +0000
Message-ID: <73885.patch.b9dd30d02678@nixpkgs.nixlore.dev>
In-Reply-To: <73885@nixpkgs.nixlore.dev>
References: <73885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73885/commits/b9dd30d02678fd0f3e59afb2c02d13039aac4380
X-GitHub-Login: blanky0230
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  1 +
 nixos/modules/hardware/tuxedo-keyboard.nix    | 39 ++++++++++++++++++
 nixos/modules/module-list.nix                 |  1 +
 .../firmware/tuxedo-keyboard/default.nix      | 41 -------------------
 .../linux/tuxedo-keyboard/default.nix         | 31 ++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +-
 6 files changed, 73 insertions(+), 42 deletions(-)
 create mode 100644 nixos/modules/hardware/tuxedo-keyboard.nix
 delete mode 100644 pkgs/os-specific/linux/firmware/tuxedo-keyboard/default.nix
 create mode 100644 pkgs/os-specific/linux/tuxedo-keyboard/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index aeba86736228..999989187890 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -948,6 +948,7 @@
   blanky0230 = {
     email = "blanky0230@gmail.com";
     github = "blanky0230";
+    githubId = 5700358;
     name = "Thomas Blank";
   };
   blitz = {
diff --git a/nixos/modules/hardware/tuxedo-keyboard.nix b/nixos/modules/hardware/tuxedo-keyboard.nix
new file mode 100644
index 000000000000..6096d4dd9b8e
--- /dev/null
+++ b/nixos/modules/hardware/tuxedo-keyboard.nix
@@ -0,0 +1,39 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let 
+  cfg = config.hardware.tuxedo-keyboard;
+  tuxedo-keyboard = config.boot.kernelPackages.tuxedo-keyboard;
+in
+  {
+    options.hardware.tuxedo-keyboard = {
+      enable = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Enables the tuxedo-keyboard driver.
+          
+          To configure the driver, pass the options to the <option>boot.kernelParams</option> configuration.
+          There are several parameters you can change. It's best to check at the source code description which options are supported.
+          You can find all the supported parameters at: <link xlink:href="https://github.com/tuxedocomputers/tuxedo-keyboard#kernelparam" />
+
+          In order to use the <literal>custom</literal> lighting with the maximumg brightness and a color of <literal>0xff0a0a</literal> one would put pass <option>boot.kernelParams</option> like this:
+
+          <programlisting>
+          boot.kernelParams = [
+           "tuxedo_keyboard.mode=0"
+           "tuxedo_keyboard.brightness=255"
+           "tuxedo_keyboard.color_left=0xff0a0a"
+          ];
+          </programlisting>
+        '';
+      };
+    };
+
+    config = mkIf cfg.enable 
+    {
+         boot.kernelModules = ["tuxedo_keyboard"];
+         boot.extraModulePackages = [ tuxedo-keyboard ];
+    };
+  }
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 6b578cd5619f..a0e2c57a3c2f 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -62,6 +62,7 @@
   ./hardware/printers.nix
   ./hardware/raid/hpsa.nix
   ./hardware/steam-hardware.nix
+  ./hardware/tuxedo-keyboard.nix
   ./hardware/usb-wwan.nix
   ./hardware/onlykey.nix
   ./hardware/video/amdgpu.nix
diff --git a/pkgs/os-specific/linux/firmware/tuxedo-keyboard/default.nix b/pkgs/os-specific/linux/firmware/tuxedo-keyboard/default.nix
deleted file mode 100644
index 4c049eebf541..000000000000
--- a/pkgs/os-specific/linux/firmware/tuxedo-keyboard/default.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{ stdenv, fetchFromGitHub, kernel, kmod }:
-
-# TODO: look at the other kernel modules packages and see if you find improvements to do
-
-stdenv.mkDerivation rec {
-  name = "tuxedo-keyboard-${kernel.version}-${version}";
-  version = "2019-08-26";
-
-  src = fetchFromGitHub {
-    owner = "tuxedocomputers";
-    repo = "tuxedo-keyboard";
-    rev = "d65e76e84cfd8169591fc2a0a7c9219fa19da1b5";
-    sha256 = "1s48qpwybwh5pwqas2d1v2a7x4r97sm4hr9i4902r1d7h384bv17";
-  };
-  
-
-  unpackPhase = ''
-    mkdir -p $out/build/src
-    cp -r $src/* $out/build
-  '';
-
-  patchPhase = ''
-    export KDIR=hello
-    substituteInPlace Makefile --replace /lib/modules/ "${kernel.dev}/lib/modules/"
-    substituteInPlace Makefile --replace '$(shell uname -r)' "${kernel.modDirVersion}"
-    substituteInPlace Makefile --replace './src' 'src'
-  '';
-
-  installPhase = ''
-    mkdir -p "$out/lib/modules/${kernel.modDirVersion}"
-    cp $out/build/src/tuxedo_keyboard.ko $out/lib/modules/${kernel.modDirVersion}
-    rm -rf $out/build
-  '';
-
-  meta = {
-    description = "Full color keyboard driver for tuxedo computers laptops";
-    homepage = "https://github.com/tuxedocomputers/tuxedo-keyboard/";
-    platforms = stdenv.lib.platforms.linux;
-    maintainers = [ stdenv.lib.maintainers.blanky0230 ];
-  };
-}
diff --git a/pkgs/os-specific/linux/tuxedo-keyboard/default.nix b/pkgs/os-specific/linux/tuxedo-keyboard/default.nix
new file mode 100644
index 000000000000..ed5990ff4c9f
--- /dev/null
+++ b/pkgs/os-specific/linux/tuxedo-keyboard/default.nix
@@ -0,0 +1,31 @@
+{ stdenv, fetchFromGitHub, kernel, kmod }:
+
+stdenv.mkDerivation rec {
+  name = "tuxedo-keyboard-${kernel.version}-${version}";
+  version = "2019-08-26";
+
+  src = fetchFromGitHub {
+    owner = "tuxedocomputers";
+    repo = "tuxedo-keyboard";
+    rev = "d65e76e84cfd8169591fc2a0a7c9219fa19da1b5";
+    sha256 = "1s48qpwybwh5pwqas2d1v2a7x4r97sm4hr9i4902r1d7h384bv17";
+  };
+
+  preConfigure = ''
+    substituteInPlace Makefile --replace '/lib/modules/' "${kernel.dev}/lib/modules/"
+    substituteInPlace Makefile --replace '$(shell uname -r)' "${kernel.modDirVersion}"
+  '';
+
+  installPhase = ''
+    mkdir -p "$out/lib/modules/${kernel.modDirVersion}"
+    mv src/tuxedo_keyboard.ko $out/lib/modules/${kernel.modDirVersion}
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Full color keyboard driver for tuxedo computers laptops";
+    homepage = "https://github.com/tuxedocomputers/tuxedo-keyboard/";
+    license = licenses.gpl2;
+    platforms = platforms.linux;
+    maintainers = [ maintainers.blanky0230 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2933c84782ee..9e0d629bda4c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16341,7 +16341,7 @@ in
 
     facetimehd = callPackage ../os-specific/linux/facetimehd { };
 
-    tuxedo-keyboard = callPackage ../os-specific/linux/firmware/tuxedo-keyboard { };
+    tuxedo-keyboard = callPackage ../os-specific/linux/tuxedo-keyboard { };
 
     jool = callPackage ../os-specific/linux/jool { };
 
