From: "Michael Hoang" <enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux-testing-drm-next: init at 5.5-2019-11-27
Date: Sat, 30 Nov 2019 01:28:35 +0000
Message-ID: <74717.patch.49e53970487a@nixpkgs.nixlore.dev>
In-Reply-To: <74717@nixpkgs.nixlore.dev>
References: <74717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74717/commits/49e53970487a64fd0692d9b5317842186597e64c
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/kernel/linux-testing-drm-next.nix   | 19 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  9 +++++++++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/os-specific/linux/kernel/linux-testing-drm-next.nix

diff --git a/pkgs/os-specific/linux/kernel/linux-testing-drm-next.nix b/pkgs/os-specific/linux/kernel/linux-testing-drm-next.nix
new file mode 100644
index 000000000000..141700816619
--- /dev/null
+++ b/pkgs/os-specific/linux/kernel/linux-testing-drm-next.nix
@@ -0,0 +1,19 @@
+{ stdenv, buildPackages, fetchgit, perl, buildLinux, modDirVersionArg ? null, ... } @ args:
+
+with stdenv.lib;
+
+buildLinux (args // rec {
+  version = "5.5-2019-11-27";
+  modDirVersion = "5.4.0-rc7";
+
+  src = fetchgit {
+    url = "https://anongit.freedesktop.org/git/drm/drm.git";
+    rev = "acc61b8929365e63a3e8c8c8913177795aa45594";
+    sha256 = "0zaxq57zz5jfyscfsq5gq0fx7mr2z9nqgyb2r0sydx33z7ddl4is";
+  };
+
+  extraMeta = {
+    branch = "drm-next";
+    hydraPlatforms = [];
+  };
+} // (args.argsOverride or {}))
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 87169b5296ce..09fab3f13e2e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16254,6 +16254,12 @@ in
       ];
   };
 
+  linux_testing_drm_next = callPackage ../os-specific/linux/kernel/linux-testing-drm-next.nix {
+    kernelPatches = [
+      kernelPatches.bridge_stp_helper
+    ];
+  };
+
   linux_hardkernel_4_14 = callPackage ../os-specific/linux/kernel/linux-hardkernel-4.14.nix {
     kernelPatches = [
       kernelPatches.bridge_stp_helper
@@ -16481,6 +16487,9 @@ in
   # Build a kernel with bcachefs module
   linuxPackages_testing_bcachefs = recurseIntoAttrs (linuxPackagesFor pkgs.linux_testing_bcachefs);
 
+  # Build a kernel for drm-next branch
+  linuxPackages_testing_drm_next = recurseIntoAttrs (linuxPackagesFor pkgs.linux_testing_drm_next);
+
   # Build a kernel for Xen dom0
   linuxPackages_xen_dom0 = recurseIntoAttrs (linuxPackagesFor (pkgs.linux.override { features.xen_dom0=true; }));
 
