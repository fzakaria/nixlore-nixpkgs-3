From: "Gerd Sattler" <gerd@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] applespi: init at latest git master
Date: Wed, 05 Dec 2018 02:06:43 +0000
Message-ID: <51539.patch.39614fec7aa6@nixpkgs.nixlore.dev>
In-Reply-To: <51539@nixpkgs.nixlore.dev>
References: <51539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51539/commits/39614fec7aa67b3365f84c92bc4126f3b80b256c
X-GitHub-Login: justgerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Git master because there is no stable release yet
---
 pkgs/os-specific/linux/applespi/default.nix | 41 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/os-specific/linux/applespi/default.nix

diff --git a/pkgs/os-specific/linux/applespi/default.nix b/pkgs/os-specific/linux/applespi/default.nix
new file mode 100644
index 000000000000..285375229473
--- /dev/null
+++ b/pkgs/os-specific/linux/applespi/default.nix
@@ -0,0 +1,41 @@
+{ fetchFromGitHub, stdenv,
+
+# Kernel dependencies
+kernel
+}:
+
+with stdenv.lib;
+
+assert kernel != null;
+
+stdenv.mkDerivation rec {
+  name = "applespi-master-${hash}-${kernel.version}";
+  hash = "aeb7ca96eaf7c82418eb967aba5d991a33006899";
+
+  src = fetchFromGitHub {
+    owner = "cb22";
+    repo = "macbook12-spi-driver";
+    rev = "${hash}";
+    sha256 = "04hcy8cfm2kdrqs1cyd9s37x4qh5az5vdy477y5lfw2f33rwid1l";
+  };
+
+  nativeBuildInputs = kernel.moduleBuildDependencies;
+
+  enableParallelBuilding = true;
+ 
+  preConfigure = ''
+    export INSTALL_MOD_PATH="$out"
+  '';
+
+  makeFlags = [
+    "KDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+  ];
+
+  meta = {
+    description = "WIP input driver for the SPI touchpad / keyboard found in the 12\" MacBook (MacBook8,1 + MacBook9,1)";
+
+    homepage = "https://github.com/cb22/macbook12-spi-driver";
+    platforms = platforms.linux;
+    license = licenses.gpl2;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cc18e0a06111..ceeae6809c08 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14445,6 +14445,8 @@ with pkgs;
 
     amdgpu-pro = callPackage ../os-specific/linux/amdgpu-pro { };
 
+    applespi = callPackage ../os-specific/linux/applespi {};
+
     batman_adv = callPackage ../os-specific/linux/batman-adv {};
 
     bcc = callPackage ../os-specific/linux/bcc {
