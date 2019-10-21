From: "exfalso" <0slemi0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] intel-sgx: init at 2.6.0
Date: Mon, 21 Oct 2019 13:07:11 +0000
Message-ID: <71529.patch.9c434a1febc5@nixpkgs.nixlore.dev>
In-Reply-To: <71529@nixpkgs.nixlore.dev>
References: <71529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71529/commits/9c434a1febc53fdae98e677e284eb1478c8351d3
X-GitHub-Login: exFalso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/intel-sgx.nix         | 25 +++++++++++++++
 nixos/modules/module-list.nix                |  1 +
 pkgs/os-specific/linux/intel-sgx/default.nix | 32 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 4 files changed, 60 insertions(+)
 create mode 100644 nixos/modules/hardware/intel-sgx.nix
 create mode 100644 pkgs/os-specific/linux/intel-sgx/default.nix

diff --git a/nixos/modules/hardware/intel-sgx.nix b/nixos/modules/hardware/intel-sgx.nix
new file mode 100644
index 000000000000..9d66e59ace33
--- /dev/null
+++ b/nixos/modules/hardware/intel-sgx.nix
@@ -0,0 +1,25 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+let
+  cfg = config.hardware.cpu.intel.sgx;
+in
+{
+  options = {
+    hardware.cpu.intel.sgx = {
+      enable = mkOption {
+        default = false;
+        type = types.bool;
+        description = ''
+          Enable SGX.
+          This will allow SGX enclaves to be loaded, assuming SGX is enabled in the BIOS.
+        '';
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+     boot.kernelModules = [ "isgx" ];
+     boot.extraModulePackages = [ config.boot.kernelPackages.intel-sgx ];
+  };
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 4d177ae9699e..89876ef2bc7f 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -49,6 +49,7 @@
   ./hardware/cpu/intel-microcode.nix
   ./hardware/digitalbitbox.nix
   ./hardware/device-tree.nix
+  ./hardware/intel-sgx.nix
   ./hardware/sensor/iio.nix
   ./hardware/ksm.nix
   ./hardware/ledger.nix
diff --git a/pkgs/os-specific/linux/intel-sgx/default.nix b/pkgs/os-specific/linux/intel-sgx/default.nix
new file mode 100644
index 000000000000..ce76bb00cf86
--- /dev/null
+++ b/pkgs/os-specific/linux/intel-sgx/default.nix
@@ -0,0 +1,32 @@
+{ stdenv, pkgs, udev, fetchFromGitHub, kernel }:
+
+stdenv.mkDerivation rec {
+  name = "intel-sgx";
+  version = "2.6.0";
+
+  src = fetchFromGitHub {
+    owner  = "intel";
+    repo   = "linux-sgx-driver";
+    rev    = "4f5bb63a99b785f03bb6a03dc5402e99691b849b";
+    sha256 = "0fqa3zm00c331pnqh8850w9dnlspcv7gvbxdn4shg9wxhklbi7m3";
+  };
+
+  buildInputs = kernel.moduleBuildDependencies;
+  nativeBuildInputs = [ pkgs.kmod ];
+
+  makeFlags = [ "KDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build/" ];
+
+  installPhase = ''
+    mkdir -p "$out/lib/modules/${kernel.modDirVersion}/kernel/drivers/intel/sgx"
+    cp isgx.ko $out/lib/modules/${kernel.modDirVersion}/kernel/drivers/intel/sgx
+    rm -rf $out/build
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = https://github.com/intel/linux-sgx-driver;
+    description = "Intel SGX Driver";
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = with maintainers; [ exfalso ];
+    license = stdenv.lib.licenses.bsd3;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1b7fa581207e..1b40baf5d704 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16020,6 +16020,8 @@ in
 
     intel-speed-select = if stdenv.lib.versionAtLeast kernel.version "5.3" then callPackage ../os-specific/linux/intel-speed-select { } else null;
 
+    intel-sgx = callPackage ../os-specific/linux/intel-sgx { };
+
     ixgbevf = callPackage ../os-specific/linux/ixgbevf {};
 
     it87 = callPackage ../os-specific/linux/it87 {};
