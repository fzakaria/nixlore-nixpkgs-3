From: "Shea Levy" <shea@shealevy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/41] Remove iwlwifi kernelPackage and feature
Date: Tue, 26 Mar 2013 01:51:14 +0000
Message-ID: <412.patch.a924b4eca153@nixpkgs.nixlore.dev>
In-Reply-To: <412@nixpkgs.nixlore.dev>
References: <412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412/commits/a924b4eca153ce6c1941fd0a62ba221f8d8ab8ae
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All of our kernels except the ancient 2.6.15 have iwlwifi built-in, and
nothing actually checks for features.iwlwifi any more. If there is a
real user out there using 2.6.15 that needs iwlwifi, I'll fix it and owe
them a beverage of their choice.

Signed-off-by: Shea Levy <shea@shealevy.com>
---
 doc/package-notes.xml                         | 11 +----
 pkgs/os-specific/linux/iwlwifi/default.nix    | 40 -------------------
 pkgs/os-specific/linux/kernel/generic.nix     |  2 +-
 .../os-specific/linux/kernel/linux-2.6.32.nix |  2 -
 .../os-specific/linux/kernel/linux-2.6.35.nix |  2 -
 pkgs/os-specific/linux/kernel/linux-3.0.nix   |  2 -
 pkgs/os-specific/linux/kernel/linux-3.2.nix   |  2 -
 pkgs/os-specific/linux/kernel/linux-3.4.nix   |  1 -
 pkgs/os-specific/linux/kernel/linux-3.7.nix   |  1 -
 pkgs/os-specific/linux/kernel/linux-3.8.nix   |  1 -
 pkgs/os-specific/linux/kernel/linux-3.9.nix   |  1 -
 .../linux/kernel/linux-rpi-3.6.nix            |  1 -
 pkgs/top-level/all-packages.nix               |  2 -
 pkgs/top-level/release-python.nix             |  1 -
 14 files changed, 3 insertions(+), 66 deletions(-)
 delete mode 100644 pkgs/os-specific/linux/iwlwifi/default.nix

diff --git a/doc/package-notes.xml b/doc/package-notes.xml
index 6dae036b3382..f0e3a408a3fc 100644
--- a/doc/package-notes.xml
+++ b/doc/package-notes.xml
@@ -32,15 +32,8 @@ extra options to be concatenated to the kernel configuration file
 <varname>features</varname> specifying whether optional functionality
 is or isn’t enabled.  This is used in NixOS to implement
 kernel-specific behaviour.  For instance, if the kernel has the
-<varname>iwlwifi</varname> feature (i.e. has built-in support for
-Intel wireless chipsets), then NixOS doesn’t have to build the
-external <varname>iwlwifi</varname> package:
-
-<programlisting>
-modulesTree = [kernel]
-  ++ pkgs.lib.optional (!kernel.features ? iwlwifi) kernelPackages.iwlwifi
-  ++ ...;
-</programlisting>
+<varname>efiBootStub</varname> feature (i.e. the kernel is an EFI
+application), then NixOS be installed on efi machines.
 
 </para>
 
diff --git a/pkgs/os-specific/linux/iwlwifi/default.nix b/pkgs/os-specific/linux/iwlwifi/default.nix
deleted file mode 100644
index 1a28720f0042..000000000000
--- a/pkgs/os-specific/linux/iwlwifi/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{stdenv, fetchurl, kernelDev}:
-
-let version = "1.2.25"; in
-
-stdenv.mkDerivation rec {
-  name = "iwlwifi-${version}-${kernelDev.version}";
-
-  src = fetchurl {
-    url = "http://www.intellinuxwireless.org/iwlwifi/downloads/iwlwifi-${version}.tgz";
-    sha256 = "09fjy0swcyd77fdp8x2825wj5cd73hwbzl8mz9sy2ha21p1qwq1d";
-  };
-
-  preBuild = ''
-    substituteInPlace scripts/generate_compatible \
-      --replace '/usr/bin/env /bin/bash' $shell
-    substituteInPlace Makefile \
-      --replace /sbin/depmod true
-
-    # Urgh, we need the complete kernel sources for some header
-    # files.  So unpack the original kernel source tarball and copy
-    # the configured include directory etc. on top of it.
-    kernelVersion=$(cd ${kernelDev}/lib/modules && ls)
-    kernelBuild=$(echo ${kernelDev}/lib/modules/$kernelVersion/source)
-    tar xvfj ${kernelDev.src}
-    kernelSource=$(echo $(pwd)/linux-*)
-    cp -prd $kernelBuild/* $kernelSource
-
-    makeFlags=KSRC=$kernelSource
-    make $makeFlags || true
-    make $makeFlags
-
-    installFlags=KMISC=$out/lib/modules/$kernelVersion/misc
-  ''; # */
-
-  meta = {
-    description = "Intel Wireless WiFi Link drivers for Linux";
-    homepage = http://www.intellinuxwireless.org/;
-    license = "GPLv2";
-  };
-}
diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
index e5874f973c08..f9852f732716 100644
--- a/pkgs/os-specific/linux/kernel/generic.nix
+++ b/pkgs/os-specific/linux/kernel/generic.nix
@@ -16,7 +16,7 @@
   configCross ? {}
 
 , # An attribute set whose attributes express the availability of
-  # certain features in this kernel.  E.g. `{iwlwifi = true;}'
+  # certain features in this kernel.  E.g. `{efiBootStub = true;}'
   # indicates a kernel that provides Intel wireless support.  Used in
   # NixOS to implement kernel-specific behaviour.
   features ? {}
diff --git a/pkgs/os-specific/linux/kernel/linux-2.6.32.nix b/pkgs/os-specific/linux/kernel/linux-2.6.32.nix
index 57b16c791cf1..340ea8870a61 100644
--- a/pkgs/os-specific/linux/kernel/linux-2.6.32.nix
+++ b/pkgs/os-specific/linux/kernel/linux-2.6.32.nix
@@ -207,8 +207,6 @@ import ./generic.nix (
 
     config = configWithPlatform stdenv.platform;
     configCross = configWithPlatform stdenv.cross.platform;
-
-    features.iwlwifi = true;
   }
 
   // removeAttrs args ["extraConfig"]
diff --git a/pkgs/os-specific/linux/kernel/linux-2.6.35.nix b/pkgs/os-specific/linux/kernel/linux-2.6.35.nix
index 1b8f9fded70a..486242d840c1 100644
--- a/pkgs/os-specific/linux/kernel/linux-2.6.35.nix
+++ b/pkgs/os-specific/linux/kernel/linux-2.6.35.nix
@@ -214,8 +214,6 @@ import ./generic.nix (
 
     config = configWithPlatform stdenv.platform;
     configCross = configWithPlatform stdenv.cross.platform;
-
-    features.iwlwifi = true;
   }
 
   // removeAttrs args ["extraConfig"]
diff --git a/pkgs/os-specific/linux/kernel/linux-3.0.nix b/pkgs/os-specific/linux/kernel/linux-3.0.nix
index 9273a28f3784..38966c507cbc 100644
--- a/pkgs/os-specific/linux/kernel/linux-3.0.nix
+++ b/pkgs/os-specific/linux/kernel/linux-3.0.nix
@@ -237,8 +237,6 @@ import ./generic.nix (
 
     config = configWithPlatform stdenv.platform;
     configCross = configWithPlatform stdenv.cross.platform;
-
-    features.iwlwifi = true;
   }
 
   // removeAttrs args ["extraConfig"]
diff --git a/pkgs/os-specific/linux/kernel/linux-3.2.nix b/pkgs/os-specific/linux/kernel/linux-3.2.nix
index 72767f9cf4c0..d4a9f75a786c 100644
--- a/pkgs/os-specific/linux/kernel/linux-3.2.nix
+++ b/pkgs/os-specific/linux/kernel/linux-3.2.nix
@@ -246,8 +246,6 @@ import ./generic.nix (
 
     config = configWithPlatform stdenv.platform;
     configCross = configWithPlatform stdenv.cross.platform;
-
-    features.iwlwifi = true;
   }
 
   // removeAttrs args ["extraConfig"]
diff --git a/pkgs/os-specific/linux/kernel/linux-3.4.nix b/pkgs/os-specific/linux/kernel/linux-3.4.nix
index e621355fe370..84d056bbc66f 100644
--- a/pkgs/os-specific/linux/kernel/linux-3.4.nix
+++ b/pkgs/os-specific/linux/kernel/linux-3.4.nix
@@ -253,7 +253,6 @@ import ./generic.nix (
     config = configWithPlatform stdenv.platform;
     configCross = configWithPlatform stdenv.cross.platform;
 
-    features.iwlwifi = true;
     features.efiBootStub = true;
     features.needsCifsUtils = true;
     features.netfilterRPFilter = true;
diff --git a/pkgs/os-specific/linux/kernel/linux-3.7.nix b/pkgs/os-specific/linux/kernel/linux-3.7.nix
index b50a8ac57582..be73d35ae3f0 100644
--- a/pkgs/os-specific/linux/kernel/linux-3.7.nix
+++ b/pkgs/os-specific/linux/kernel/linux-3.7.nix
@@ -260,7 +260,6 @@ import ./generic.nix (
     config = configWithPlatform stdenv.platform;
     configCross = configWithPlatform stdenv.cross.platform;
 
-    features.iwlwifi = true;
     features.efiBootStub = true;
     features.needsCifsUtils = true;
     features.canDisableNetfilterConntrackHelpers = true;
diff --git a/pkgs/os-specific/linux/kernel/linux-3.8.nix b/pkgs/os-specific/linux/kernel/linux-3.8.nix
index 549a88925788..918f307aea4c 100644
--- a/pkgs/os-specific/linux/kernel/linux-3.8.nix
+++ b/pkgs/os-specific/linux/kernel/linux-3.8.nix
@@ -260,7 +260,6 @@ import ./generic.nix (
     config = configWithPlatform stdenv.platform;
     configCross = configWithPlatform stdenv.cross.platform;
 
-    features.iwlwifi = true;
     features.efiBootStub = true;
     features.needsCifsUtils = true;
     features.canDisableNetfilterConntrackHelpers = true;
diff --git a/pkgs/os-specific/linux/kernel/linux-3.9.nix b/pkgs/os-specific/linux/kernel/linux-3.9.nix
index 825199b6f690..55da5ca03f28 100644
--- a/pkgs/os-specific/linux/kernel/linux-3.9.nix
+++ b/pkgs/os-specific/linux/kernel/linux-3.9.nix
@@ -261,7 +261,6 @@ import ./generic.nix (
     config = configWithPlatform stdenv.platform;
     configCross = configWithPlatform stdenv.cross.platform;
 
-    features.iwlwifi = true;
     features.efiBootStub = true;
     features.needsCifsUtils = true;
     features.canDisableNetfilterConntrackHelpers = true;
diff --git a/pkgs/os-specific/linux/kernel/linux-rpi-3.6.nix b/pkgs/os-specific/linux/kernel/linux-rpi-3.6.nix
index add114f7ccb2..9bdd81ae1824 100644
--- a/pkgs/os-specific/linux/kernel/linux-rpi-3.6.nix
+++ b/pkgs/os-specific/linux/kernel/linux-rpi-3.6.nix
@@ -27,7 +27,6 @@ import ./generic.nix (
     config = configWithPlatform stdenv.platform;
     configCross = configWithPlatform stdenv.cross.platform;
 
-    features.iwlwifi = true;
     #features.efiBootStub = true;
     #features.needsCifsUtils = true;
     #features.canDisableNetfilterConntrackHelpers = true;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a4d697fa5a85..a7b46def6dca 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5975,8 +5975,6 @@ let
 
     iscsitarget = callPackage ../os-specific/linux/iscsitarget { };
 
-    iwlwifi = callPackage ../os-specific/linux/iwlwifi { };
-
     iwlwifi4965ucode =
       if builtins.compareVersions self.kernel.version "2.6.27" == 0
          || builtins.compareVersions self.kernel.version "2.6.27" == 1
diff --git a/pkgs/top-level/release-python.nix b/pkgs/top-level/release-python.nix
index f1610f123cfb..f24888034f5a 100644
--- a/pkgs/top-level/release-python.nix
+++ b/pkgs/top-level/release-python.nix
@@ -1092,7 +1092,6 @@ in
     exmap = { type = "job"; systems = ["x86_64-linux"]; schedulingPriority = 4; };
     frandom = { type = "job"; systems = ["x86_64-linux"]; schedulingPriority = 4; };
     iscsitarget = { type = "job"; systems = ["x86_64-linux"]; schedulingPriority = 4; };
-    iwlwifi = { type = "job"; systems = ["x86_64-linux"]; schedulingPriority = 4; };
     klibc = { type = "job"; systems = ["x86_64-linux"]; schedulingPriority = 4; };
     kqemu = { type = "job"; systems = ["x86_64-linux"]; schedulingPriority = 4; };
     ndiswrapper = { type = "job"; systems = ["x86_64-linux"]; schedulingPriority = 4; };
