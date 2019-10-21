From: "exfalso" <0slemi0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] intel-aesmd: init at 2.3.1, 2.4.0, 2.5.0, 2.6.0, 2.7.0
Date: Mon, 21 Oct 2019 13:07:12 +0000
Message-ID: <71529.patch.72624919e331@nixpkgs.nixlore.dev>
In-Reply-To: <71529@nixpkgs.nixlore.dev>
References: <71529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71529/commits/72624919e331772dee7d4abe0cb98695fc36a34d
X-GitHub-Login: exFalso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 .../modules/services/hardware/intel-aesmd.nix | 43 +++++++++++++++++
 pkgs/development/libraries/protobuf/3.0.nix   |  6 +++
 pkgs/os-specific/linux/intel-aesmd/2.3.1.nix  |  7 +++
 pkgs/os-specific/linux/intel-aesmd/2.4.0.nix  |  7 +++
 pkgs/os-specific/linux/intel-aesmd/2.5.0.nix  |  7 +++
 pkgs/os-specific/linux/intel-aesmd/2.6.0.nix  |  7 +++
 pkgs/os-specific/linux/intel-aesmd/2.7.0.nix  |  7 +++
 .../linux/intel-aesmd/generic-2.3.1-2.7.0.nix | 48 +++++++++++++++++++
 .../intel-aesmd/generic-2.7.0-latest.nix      | 48 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  8 ++++
 11 files changed, 189 insertions(+)
 create mode 100644 nixos/modules/services/hardware/intel-aesmd.nix
 create mode 100644 pkgs/development/libraries/protobuf/3.0.nix
 create mode 100644 pkgs/os-specific/linux/intel-aesmd/2.3.1.nix
 create mode 100644 pkgs/os-specific/linux/intel-aesmd/2.4.0.nix
 create mode 100644 pkgs/os-specific/linux/intel-aesmd/2.5.0.nix
 create mode 100644 pkgs/os-specific/linux/intel-aesmd/2.6.0.nix
 create mode 100644 pkgs/os-specific/linux/intel-aesmd/2.7.0.nix
 create mode 100644 pkgs/os-specific/linux/intel-aesmd/generic-2.3.1-2.7.0.nix
 create mode 100644 pkgs/os-specific/linux/intel-aesmd/generic-2.7.0-latest.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 89876ef2bc7f..5c9bd611863c 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -333,6 +333,7 @@
   ./services/hardware/fwupd.nix
   ./services/hardware/illum.nix
   ./services/hardware/interception-tools.nix
+  ./services/hardware/intel-aesmd.nix
   ./services/hardware/irqbalance.nix
   ./services/hardware/lcd.nix
   ./services/hardware/lirc.nix
diff --git a/nixos/modules/services/hardware/intel-aesmd.nix b/nixos/modules/services/hardware/intel-aesmd.nix
new file mode 100644
index 000000000000..11a578a0acaa
--- /dev/null
+++ b/nixos/modules/services/hardware/intel-aesmd.nix
@@ -0,0 +1,43 @@
+{ config, lib, pkgs, utils, ... }:
+
+with lib;
+
+let
+
+  cfg = config.services.intel-aesmd;
+
+in {
+
+  options.services.intel-aesmd = {
+    enable = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Enable Intel's Architectural Enclave Service Manager for Intel SGX
+      '';
+    };
+  };
+
+  options.services.intel-aesmd.package = mkOption {
+    type = types.package;
+    default = pkgs.intel-aesmd;
+    defaultText = "pkgs.intel-aesmd";
+    description = ''
+      aesmd derivation to use.
+    '';
+  };
+
+  config = mkIf cfg.enable {
+    users.groups.aesmd = {
+    };
+
+    users.users.aesmd = {
+      description = "aesmd user";
+    };
+
+    environment.systemPackages = [ cfg.package ];
+    systemd.packages = [ cfg.package ];
+    systemd.services.aesmd.wantedBy = [ "multi-user.target" ];
+    hardware.cpu.intel.sgx.enable = true;
+  };
+}
diff --git a/pkgs/development/libraries/protobuf/3.0.nix b/pkgs/development/libraries/protobuf/3.0.nix
new file mode 100644
index 000000000000..f80acf462b85
--- /dev/null
+++ b/pkgs/development/libraries/protobuf/3.0.nix
@@ -0,0 +1,6 @@
+{ callPackage, ... }:
+
+callPackage ./generic-v3.nix {
+  version = "3.0.0";
+  sha256 = "05qkcl96lkdama848m7q3nzzzdckjc158iiyvgmln0zi232xx7g7";
+}
diff --git a/pkgs/os-specific/linux/intel-aesmd/2.3.1.nix b/pkgs/os-specific/linux/intel-aesmd/2.3.1.nix
new file mode 100644
index 000000000000..63d13fc16b6d
--- /dev/null
+++ b/pkgs/os-specific/linux/intel-aesmd/2.3.1.nix
@@ -0,0 +1,7 @@
+{ callPackage, ... }:
+
+callPackage ./generic-2.3.1-2.7.0.nix {
+  version = "2.3.1";
+  url = "https://download.01.org/intel-sgx/linux-2.3.1/ubuntu18.04/libsgx-enclave-common_2.3.101.46683-1_amd64.deb";
+  sha256 = "027kkpljg1798rksx6262jngy7kzgjxz9swjgm0jwm6jdh0bna9b";
+}
diff --git a/pkgs/os-specific/linux/intel-aesmd/2.4.0.nix b/pkgs/os-specific/linux/intel-aesmd/2.4.0.nix
new file mode 100644
index 000000000000..e9e630a8a0e5
--- /dev/null
+++ b/pkgs/os-specific/linux/intel-aesmd/2.4.0.nix
@@ -0,0 +1,7 @@
+{ callPackage, ... }:
+
+callPackage ./generic-2.3.1-2.7.0.nix {
+  version = "2.4.0";
+  url = "https://download.01.org/intel-sgx/linux-2.4/ubuntu18.04-server/libsgx-enclave-common_2.4.100.48163-bionic1_amd64.deb";
+  sha256 = "1bl2rw229pndlji336dl9d25wdimhbv1bb53a3rbx4vxr0d1aihf";
+}
diff --git a/pkgs/os-specific/linux/intel-aesmd/2.5.0.nix b/pkgs/os-specific/linux/intel-aesmd/2.5.0.nix
new file mode 100644
index 000000000000..2319c5a59b56
--- /dev/null
+++ b/pkgs/os-specific/linux/intel-aesmd/2.5.0.nix
@@ -0,0 +1,7 @@
+{ callPackage, ... }:
+
+callPackage ./generic-2.3.1-2.7.0.nix {
+  version = "2.5.0";
+  url = "https://download.01.org/intel-sgx/linux-2.5/ubuntu18.04-server/libsgx-enclave-common_2.5.101.50123-bionic1_amd64.deb";
+  sha256 = "12pqkzz67xzrdpq31bc6a9kdkkza4s7mx2qadm0dwd6an236l2yh";
+}
diff --git a/pkgs/os-specific/linux/intel-aesmd/2.6.0.nix b/pkgs/os-specific/linux/intel-aesmd/2.6.0.nix
new file mode 100644
index 000000000000..feae1f62fe21
--- /dev/null
+++ b/pkgs/os-specific/linux/intel-aesmd/2.6.0.nix
@@ -0,0 +1,7 @@
+{ callPackage, ... }:
+
+callPackage ./generic-2.3.1-2.7.0.nix {
+  version = "2.6.0";
+  url = "https://download.01.org/intel-sgx/linux-2.6/ubuntu18.04-server/libsgx-enclave-common_2.6.100.51363-bionic1_amd64.deb";
+  sha256 = "1z3zhjx9xd1ja0160pj93smfjk3m94g7j2rb1rpz9siphp5q09d5";
+}
diff --git a/pkgs/os-specific/linux/intel-aesmd/2.7.0.nix b/pkgs/os-specific/linux/intel-aesmd/2.7.0.nix
new file mode 100644
index 000000000000..3f9f4d392b12
--- /dev/null
+++ b/pkgs/os-specific/linux/intel-aesmd/2.7.0.nix
@@ -0,0 +1,7 @@
+{ callPackage, ... }:
+
+callPackage ./generic-2.7.0-latest.nix {
+  version = "2.7.0";
+  url = "https://download.01.org/intel-sgx/latest/linux-latest/distro/ubuntu18.04-server/libsgx-enclave-common_2.7.100.4-bionic1_amd64.deb";
+  sha256 = "1wjrrl8xv64ic0w2pfk1qwpk0avhzssp0drcanzh89r3pqq4iknz";
+}
diff --git a/pkgs/os-specific/linux/intel-aesmd/generic-2.3.1-2.7.0.nix b/pkgs/os-specific/linux/intel-aesmd/generic-2.3.1-2.7.0.nix
new file mode 100644
index 000000000000..1341f14e17e1
--- /dev/null
+++ b/pkgs/os-specific/linux/intel-aesmd/generic-2.3.1-2.7.0.nix
@@ -0,0 +1,48 @@
+{ stdenv, pkgs, fetchurl, lib, version, url, sha256, ... }:
+stdenv.mkDerivation {
+  name = "aesmd";
+  version = version;
+  src = fetchurl {
+    url = url;
+    name = "aesmd.deb";
+    sha256 = sha256;
+  };
+
+  buildCommand = ''
+    set -euo pipefail
+    ar x $src
+    mkdir -p $out
+    tar -xaf data.tar.xz -C $out
+
+    AESM_PATH=$out/opt/intel/libsgx-enclave-common/aesm
+    mkdir -p $out/etc
+    cp -rf $AESM_PATH/conf/aesmd.conf $out/etc/aesmd.conf
+
+    patchelf \
+      --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
+      --set-rpath ${lib.makeLibraryPath (with pkgs; [ stdenv.cc.cc.lib openssl protobuf3_0 ])}:$AESM_PATH \
+      $AESM_PATH/aesm_service
+
+    mkdir -p $out/lib/systemd/system
+    cat $AESM_PATH/aesmd.service \
+     | sed 's:Type=forking:Type=simple:' \
+     | sed '/LD_LIBRARY_PATH=@aesm_folder@/d' \
+     | sed "/Type=simple/a Environment=LD_LIBRARY_PATH=$AESM_PATH:${lib.makeLibraryPath [ pkgs.openssl pkgs.protobuf3_0 pkgs.curl ]}" \
+     | sed "s:ExecStart=@aesm_folder@/aesm_service:ExecStart=@aesm_folder@/aesm_service --no-daemon:" \
+     | sed "s:@aesm_folder@:$AESM_PATH:" \
+     | sed '/linksgx.sh/d' \
+     | sed 's:/bin/mkdir:${pkgs.coreutils}/bin/mkdir:' \
+     | sed 's:/bin/chown:${pkgs.coreutils}/bin/chown:' \
+     | sed 's:/bin/chmod:${pkgs.coreutils}/bin/chmod:' \
+     | sed 's:/bin/kill:${pkgs.utillinux}/bin/kill:' \
+     > $out/lib/systemd/system/aesmd.service
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = https://github.com/intel/linux-sgx;
+    description = "Intel's Architectural Enclave Service Manager for Intel SGX";
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = with maintainers; [ exfalso ];
+    license = stdenv.lib.licenses.bsd3;
+  };
+}
diff --git a/pkgs/os-specific/linux/intel-aesmd/generic-2.7.0-latest.nix b/pkgs/os-specific/linux/intel-aesmd/generic-2.7.0-latest.nix
new file mode 100644
index 000000000000..d0ef5ab90d41
--- /dev/null
+++ b/pkgs/os-specific/linux/intel-aesmd/generic-2.7.0-latest.nix
@@ -0,0 +1,48 @@
+{ stdenv, pkgs, fetchurl, lib, version, url, sha256, ... }:
+stdenv.mkDerivation {
+  name = "aesmd";
+  version = version;
+  src = fetchurl {
+    url = url;
+    name = "aesmd.deb";
+    sha256 = sha256;
+  };
+
+  buildCommand = ''
+    set -euo pipefail
+    ar x $src
+    mkdir -p $out
+    tar -xaf data.tar.xz -C $out
+
+    AESM_PATH=$out/opt/intel/libsgx-enclave-common/aesm
+
+    patchelf \
+      --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
+      --set-rpath ${lib.makeLibraryPath (with pkgs; [ stdenv.cc.cc.lib openssl protobuf3_0 ])}:$AESM_PATH \
+      $AESM_PATH/aesm_service
+
+    mv $out/lib/systemd/system/aesmd.service $out/lib/systemd/system/aesmd.service.orig
+    cat $out/lib/systemd/system/aesmd.service.orig \
+     | sed 's:Type=forking:Type=simple:' \
+     | sed '/LD_LIBRARY_PATH=/d' \
+     | sed "s:ExecStartPre=/bin/mkdir -p /var/opt/aesmd/\n::" \
+     | sed "s:ExecStartPre=/bin/chmod 0755 /var/run/aesmd/:ExecStartPre=/bin/chmod 0755 /var/run/aesmd/\nExecStartPre=/bin/mkdir -p /var/opt/aesmd/:" \
+     | sed "/Type=simple/a Environment=LD_LIBRARY_PATH=/opt/intel/libsgx-enclave-common/aesm:${lib.makeLibraryPath [ pkgs.openssl pkgs.protobuf3_0 pkgs.curl ]}" \
+     | sed "s:aesm/aesm_service:aesm/aesm_service --no-daemon:" \
+     | sed "s:/opt/intel/libsgx-enclave-common/aesm:$AESM_PATH:" \
+     | sed '/linksgx.sh/d' \
+     | sed 's:/bin/mkdir:${pkgs.coreutils}/bin/mkdir:' \
+     | sed 's:/bin/chown:${pkgs.coreutils}/bin/chown:' \
+     | sed 's:/bin/chmod:${pkgs.coreutils}/bin/chmod:' \
+     | sed 's:/bin/kill:${pkgs.utillinux}/bin/kill:' \
+     > $out/lib/systemd/system/aesmd.service
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = https://github.com/intel/linux-sgx;
+    description = "Intel's Architectural Enclave Service Manager for Intel SGX";
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = with maintainers; [ exfalso ];
+    license = stdenv.lib.licenses.bsd3;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1b40baf5d704..b5aedc918672 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13209,6 +13209,7 @@ in
   protobuf3_7 = callPackage ../development/libraries/protobuf/3.7.nix { };
   protobuf3_6 = callPackage ../development/libraries/protobuf/3.6.nix { };
   protobuf3_1 = callPackage ../development/libraries/protobuf/3.1.nix { };
+  protobuf3_0 = callPackage ../development/libraries/protobuf/3.0.nix { };
   protobuf2_5 = callPackage ../development/libraries/protobuf/2.5.nix { };
 
   protobufc = callPackage ../development/libraries/protobufc/1.3.nix { };
@@ -15748,6 +15749,13 @@ in
 
   intel-ocl = callPackage ../os-specific/linux/intel-ocl { };
 
+  intel-aesmd = callPackage ../os-specific/linux/intel-aesmd/2.7.0.nix { };
+  intel-aesmd2_3_1 = callPackage ../os-specific/linux/intel-aesmd/2.3.1.nix { };
+  intel-aesmd2_4_0 = callPackage ../os-specific/linux/intel-aesmd/2.4.0.nix { };
+  intel-aesmd2_5_0 = callPackage ../os-specific/linux/intel-aesmd/2.5.0.nix { };
+  intel-aesmd2_6_0 = callPackage ../os-specific/linux/intel-aesmd/2.6.0.nix { };
+  intel-aesmd2_7_0 = callPackage ../os-specific/linux/intel-aesmd/2.7.0.nix { };
+
   iomelt = callPackage ../os-specific/linux/iomelt { };
 
   iotop = callPackage ../os-specific/linux/iotop { };
