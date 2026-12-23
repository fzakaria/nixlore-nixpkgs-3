From: "wucke13" <wucke13+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux_tinyconfig: init
Date: Wed, 23 Dec 2026 13:05:38 +0000
Message-ID: <606403.patch.f00bd0e389c5@nixpkgs.nixlore.dev>
In-Reply-To: <606403@nixpkgs.nixlore.dev>
References: <606403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606403/commits/f00bd0e389c5ec03048eb51139f26375f1d9765e
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223130538.fL295tyyuv77kouREgnhyeIJuELTyGspZgmWYgzxNPQ@z>

Adds a truly minimal linux kernel build via the generic Linux builder
infrastructure.

Signed-off-by: wucke13 <wucke13+github@gmail.com>
---
 pkgs/os-specific/linux/kernel/tinyconfig.nix | 18 ++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  3 +++
 pkgs/top-level/linux-kernels.nix             |  2 ++
 3 files changed, 23 insertions(+)
 create mode 100644 pkgs/os-specific/linux/kernel/tinyconfig.nix

diff --git a/pkgs/os-specific/linux/kernel/tinyconfig.nix b/pkgs/os-specific/linux/kernel/tinyconfig.nix
new file mode 100644
index 000000000000..d288b90023e6
--- /dev/null
+++ b/pkgs/os-specific/linux/kernel/tinyconfig.nix
@@ -0,0 +1,18 @@
+{
+  buildLinux,
+  lib,
+  linux,
+}:
+
+buildLinux {
+  inherit (linux) src version;
+  autoModules = false;
+  kernelPreferBuiltin = true;
+  # only use our `structuredExtraConfig`, don't inject stuff from `hostPlatform.linux-kernel.extraConfig`
+  enableCommonConfig = false;
+  defconfig = "tinyconfig";
+  structuredExtraConfig = with lib.kernel; {
+    MODULES = no;
+  };
+  ignoreConfigErrors = false;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a82362873bd6..f8932ede57eb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7035,6 +7035,9 @@ with pkgs;
   linuxPackages_testing = linuxKernel.packages.linux_testing;
   linux_testing = linuxKernel.kernels.linux_testing;
 
+  # Tinyconfig kernel
+  linux_tinyconfig = linuxKernel.kernels.linux_tinyconfig;
+
   # zen-kernel
   linuxPackages_zen = linuxKernel.packages.linux_zen;
   linux_zen = linuxPackages_zen.kernel;
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 3582561c40f5..4823908fa634 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -111,6 +111,8 @@ in
 
         linux_latest = packageAliases.linux_latest.kernel;
 
+        linux_tinyconfig = callPackage ../os-specific/linux/kernel/tinyconfig.nix { };
+
         linux_zen = callPackage ../os-specific/linux/kernel/zen-kernels.nix {
           kernelPatches = [
             kernelPatches.bridge_stp_helper
