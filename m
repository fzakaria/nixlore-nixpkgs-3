From: "Kristoffer" <kristoffer@microdisko.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs/applespi: add experimental Linux support for MacBook keyboards and touchpads
Date: Mon, 11 Mar 2019 17:43:01 +0000
Message-ID: <57419.patch.7ae9a881375b@nixpkgs.nixlore.dev>
In-Reply-To: <57419@nixpkgs.nixlore.dev>
References: <57419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57419/commits/7ae9a881375b7ee63236a8f91cb6f283bfe5bcb4
X-GitHub-Login: krav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/applespi/default.nix | 38 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/os-specific/linux/applespi/default.nix

diff --git a/pkgs/os-specific/linux/applespi/default.nix b/pkgs/os-specific/linux/applespi/default.nix
new file mode 100644
index 000000000000..90cf18fa8def
--- /dev/null
+++ b/pkgs/os-specific/linux/applespi/default.nix
@@ -0,0 +1,38 @@
+{ stdenv, fetchgit, pkgs }:
+let
+  version = "git";
+  kernel = pkgs.linux;
+in
+stdenv.mkDerivation {
+  name = "applespi-${version}-${kernel.version}";
+
+  src = fetchgit {
+    url = "https://github.com/cb22/macbook12-spi-driver.git";
+    rev = "aeb7ca96eaf7c82418eb967aba5d991a33006899";
+    sha256 = "04hcy8cfm2kdrqs1cyd9s37x4qh5az5vdy477y5lfw2f33rwid1l";
+  };
+
+  nativeBuildInputs = kernel.moduleBuildDependencies;
+
+  makeFlags = "KDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build";
+
+  installPhase = ''
+    install -D -m 755 -t $out/lib/modules/${kernel.version}/kernel/drivers/input/misc/ applespi.ko
+  '';
+
+  meta = {
+    description = "Experimental input driver for the SPI touchpad and keyboard found in some MacBooks";
+    longDescription = ''
+      To have the keyboard enabled during boot add the following to configuration.nix,
+ 
+        boot = {
+          initrd.availableKernelModules = [ "crc16" "spi_pxa2xx_platform" "spi_pxa2xx_pci" "intel_lpss_pci" ];
+          extraModulePackages = with pkgs; [ applespi ];
+          initrd.kernelModules = [ "applespi" ];
+        }
+    '';
+    homepage = https://github.com/cb22/macbook12-spi-driver;
+    license = pkgs.licenses.gpl2;
+    maintainers = [ pkgs.maintainers.krav ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d8784161a8fe..11975a19421c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1737,6 +1737,8 @@ in
 
   appleseed = callPackage ../tools/graphics/appleseed { };
 
+  applespi = callPackage ../os-specific/linux/applespi {};
+
   arping = callPackage ../tools/networking/arping { };
 
   arpoison = callPackage ../tools/networking/arpoison { };
