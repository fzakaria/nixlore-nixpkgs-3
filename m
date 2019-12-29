From: "wedens" <kirill.wedens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zenpower: init at 0.1.5
Date: Sun, 29 Dec 2019 09:53:34 +0000
Message-ID: <76634.patch.c9d4c78fa98c@nixpkgs.nixlore.dev>
In-Reply-To: <76634@nixpkgs.nixlore.dev>
References: <76634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76634/commits/c9d4c78fa98cd7b7d3644810f96703266323e5d2
X-GitHub-Login: wedens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/sensor/zenpower.nix  | 16 +++++++++
 pkgs/os-specific/linux/zenpower/default.nix | 37 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 3 files changed, 55 insertions(+)
 create mode 100644 nixos/modules/hardware/sensor/zenpower.nix
 create mode 100644 pkgs/os-specific/linux/zenpower/default.nix

diff --git a/nixos/modules/hardware/sensor/zenpower.nix b/nixos/modules/hardware/sensor/zenpower.nix
new file mode 100644
index 000000000000..6e36fabfffe7
--- /dev/null
+++ b/nixos/modules/hardware/sensor/zenpower.nix
@@ -0,0 +1,16 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+{
+  options = {
+    hardware.sensor.zenpower = {
+      enable = mkEnableOption "additional sensors for AMD Zen family CPUs";
+    };
+  };
+
+  config = mkIf config.hardware.sensor.zenpower.enable {
+    boot.kernelModules = [ "zenpower" ];
+    boot.blacklistedKernelModules = [ "k10temp" ];
+    boot.extraModulePackages = [ config.boot.kernelPackages.zenpower ];
+  };
+}
diff --git a/pkgs/os-specific/linux/zenpower/default.nix b/pkgs/os-specific/linux/zenpower/default.nix
new file mode 100644
index 000000000000..5036e2509c4c
--- /dev/null
+++ b/pkgs/os-specific/linux/zenpower/default.nix
@@ -0,0 +1,37 @@
+{ stdenv, fetchFromGitHub, kernel }:
+
+stdenv.mkDerivation rec {
+  name = "zenpower-${version}";
+  version = "0.1.5";
+
+  src = fetchFromGitHub {
+    owner = "ocerman";
+    repo = "zenpower";
+    rev = "3406cda35c44013a181a535e852c65985f45e242";
+    sha256 = "1ay1q666bc7czgc95invw523c0ds2gj85wxypc3wi418vfaha5vy";
+  };
+
+  hardeningDisable = [ "pic" ];
+
+  nativeBuildInputs = kernel.moduleBuildDependencies;
+
+  makeFlags = "KERNEL_MODULES=${kernel.dev}/lib/modules/${kernel.modDirVersion}/";
+
+  installPhase = let
+    modDestDir = "$out/lib/modules/${kernel.modDirVersion}/kernel/drivers/hwmon/zenpower";
+  in ''
+    mkdir -p ${modDestDir}
+    cp zenpower.ko ${modDestDir}
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Driver for reading sensors data for AMD Zen family CPUs.";
+    homepage = https://github.com/ocerman/zenpower;
+    license = licenses.unfree; # actually, not specified
+    maintainers = with maintainers; [ wedens ];
+    platforms = platforms.linux;
+    longDescription = ''
+      Zenpower is Linux kernel driver for reading temperature, voltage(SVI2), current(SVI2) and power(SVI2) for AMD Zen family CPUs.
+    '';
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bd7ab8885acc..e4989193b447 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16497,6 +16497,8 @@ in
 
      zfs = zfsStable;
 
+     zenpower = callPackage ../os-specific/linux/zenpower { };
+
      can-isotp = callPackage ../os-specific/linux/can-isotp { };
   });
 
