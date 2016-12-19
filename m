From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@higgsboson.tk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wireguard: 0.0.20161209 -> 0.0.20161218
Date: Mon, 19 Dec 2016 07:48:36 +0000
Message-ID: <21277.patch.9522e59a3b5f@nixpkgs.nixlore.dev>
In-Reply-To: <21277@nixpkgs.nixlore.dev>
References: <21277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21277/commits/9522e59a3b5f4dd036433ea54f9eaa1e6adcb14c
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/wireguard.nix |  9 ++-
 .../linux/wireguard/0.0.20161209.nix          |  9 +++
 pkgs/os-specific/linux/wireguard/default.nix  | 59 -----------------
 pkgs/os-specific/linux/wireguard/generic.nix  | 65 +++++++++++++++++++
 pkgs/os-specific/linux/wireguard/latest.nix   |  7 ++
 pkgs/top-level/all-packages.nix               |  8 ++-
 6 files changed, 95 insertions(+), 62 deletions(-)
 create mode 100644 pkgs/os-specific/linux/wireguard/0.0.20161209.nix
 delete mode 100644 pkgs/os-specific/linux/wireguard/default.nix
 create mode 100644 pkgs/os-specific/linux/wireguard/generic.nix
 create mode 100644 pkgs/os-specific/linux/wireguard/latest.nix

diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
index 368d89e2e32e..59cfaeb31efa 100644
--- a/nixos/modules/services/networking/wireguard.nix
+++ b/nixos/modules/services/networking/wireguard.nix
@@ -14,6 +14,13 @@ let
 
     options = {
 
+      package = mkOption {
+        type = types.path;
+        default = pkgs.wireguard;
+        defaultText = "pkgs.wireguard";
+        description = "Used wireguard package";
+      };
+
       ips = mkOption {
         example = [ "192.168.2.1/24" ];
         default = [];
@@ -150,7 +157,7 @@ let
   '';
 
   ipCommand = "${pkgs.iproute}/bin/ip";
-  wgCommand = "${pkgs.wireguard}/bin/wg";
+  wgCommand = "${cfg.package}/bin/wg";
 
   generateUnit = name: values:
     nameValuePair "wireguard-${name}"
diff --git a/pkgs/os-specific/linux/wireguard/0.0.20161209.nix b/pkgs/os-specific/linux/wireguard/0.0.20161209.nix
new file mode 100644
index 000000000000..f9a4cf532fb9
--- /dev/null
+++ b/pkgs/os-specific/linux/wireguard/0.0.20161209.nix
@@ -0,0 +1,9 @@
+{ stdenv, fetchurl, libmnl, iproute, kernel ? null }:
+
+# 0.0.20161216 introduced a non-backwards protocol change.
+# this version is kept around to have a version compatible with nixos stable.
+import ./generic.nix {
+  version = "0.0.20161209";
+  sha256  = "caabb9bb471a262e178162c30b8b8524cc3a05e0e9daf23a921870a4106ec886";
+  inherit stdenv fetchurl libmnl iproute kernel;
+}
diff --git a/pkgs/os-specific/linux/wireguard/default.nix b/pkgs/os-specific/linux/wireguard/default.nix
deleted file mode 100644
index e1b17f8f9fcd..000000000000
--- a/pkgs/os-specific/linux/wireguard/default.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{ stdenv, fetchurl, libmnl, kernel ? null }:
-
-# module requires Linux >= 4.1 https://www.wireguard.io/install/#kernel-requirements
-assert kernel != null -> stdenv.lib.versionAtLeast kernel.version "4.1";
-
-let
-  name = "wireguard-${version}";
-
-  version = "0.0.20161209";
-
-  src = fetchurl {
-    url    = "https://git.zx2c4.com/WireGuard/snapshot/WireGuard-${version}.tar.xz";
-    sha256 = "11n8dq8a8w0qj8xg5np9w02kmk14hn5hphv2h4bjw9hs8yxvkaya";
-  };
-
-  meta = with stdenv.lib; {
-    homepage     = https://www.wireguard.io/;
-    downloadPage = https://git.zx2c4.com/WireGuard/refs/;
-    description  = "Fast, modern, secure VPN tunnel";
-    maintainers  = with maintainers; [ ericsagnes ];
-    license      = licenses.gpl2;
-    platforms    = platforms.linux;
-  };
-
-  module = stdenv.mkDerivation {
-    inherit src meta name;
-
-    preConfigure = ''
-      cd src
-      sed -i '/depmod/,+1d' Makefile
-    '';
-
-    hardeningDisable = [ "pic" ];
-
-    KERNELDIR = "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build";
-    INSTALL_MOD_PATH = "\${out}";
-
-    buildPhase = "make module";
-  };
-
-  tools = stdenv.mkDerivation {
-    inherit src meta name;
-
-    preConfigure = "cd src";
-
-    buildInputs = [ libmnl ];
-
-    makeFlags = [
-      "DESTDIR=$(out)"
-      "PREFIX=/"
-      "-C" "tools"
-    ];
-
-    buildPhase = "make tools";
-  };
-
-in if kernel == null
-   then tools
-   else module
diff --git a/pkgs/os-specific/linux/wireguard/generic.nix b/pkgs/os-specific/linux/wireguard/generic.nix
new file mode 100644
index 000000000000..e09114de6cbe
--- /dev/null
+++ b/pkgs/os-specific/linux/wireguard/generic.nix
@@ -0,0 +1,65 @@
+{ stdenv, fetchurl, libmnl, iproute, kernel ? null, version, sha256 }:
+
+# module requires Linux >= 4.1 https://www.wireguard.io/install/#kernel-requirements
+assert kernel != null -> stdenv.lib.versionAtLeast kernel.version "4.1";
+
+let
+  name = "wireguard-${version}";
+
+  src = fetchurl {
+    url    = "https://git.zx2c4.com/WireGuard/snapshot/WireGuard-${version}.tar.xz";
+    inherit sha256;
+  };
+
+  meta = with stdenv.lib; {
+    homepage     = https://www.wireguard.io/;
+    downloadPage = https://git.zx2c4.com/WireGuard/refs/;
+    description  = "Fast, modern, secure VPN tunnel";
+    maintainers  = with maintainers; [ ericsagnes mic92 ];
+    license      = licenses.gpl2;
+    platforms    = platforms.linux;
+  };
+
+  module = stdenv.mkDerivation {
+    inherit src meta name;
+
+    preConfigure = ''
+      cd src
+      sed -i '/depmod/,+1d' Makefile
+    '';
+
+    hardeningDisable = [ "pic" ];
+
+    KERNELDIR = "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build";
+    INSTALL_MOD_PATH = "\${out}";
+
+    buildPhase = "make module";
+  };
+
+  tools = stdenv.mkDerivation {
+    inherit src meta name;
+
+    preConfigure = "cd src";
+
+    buildInputs = [ libmnl ];
+
+    makeFlags = [
+      "DESTDIR=$(out)"
+      "PREFIX=/"
+      "-C" "tools"
+    ];
+
+    buildPhase = "make tools";
+    postInstall = ''
+      for i in ../contrib/examples/wg-config/*; do
+        dest="$out/bin/$(basename $i)"
+        install -m755 $i "$dest"
+        # avoid wrapper because tool resolve symlink to $0
+        sed -i "2iexport PATH=${iproute}/bin:\$PATH" "$dest"
+      done
+    '';
+  };
+
+in if kernel == null
+   then tools
+   else module
diff --git a/pkgs/os-specific/linux/wireguard/latest.nix b/pkgs/os-specific/linux/wireguard/latest.nix
new file mode 100644
index 000000000000..19b395000da7
--- /dev/null
+++ b/pkgs/os-specific/linux/wireguard/latest.nix
@@ -0,0 +1,7 @@
+{ stdenv, fetchurl, libmnl, iproute, kernel ? null }:
+
+import ./generic.nix {
+  version = "0.0.20161218";
+  sha256  = "d805035d3e99768e69d8cdeb8fb5250a59b994ce127fceb71a078582c30f5597";
+  inherit stdenv fetchurl libmnl iproute kernel;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 77aafb98822a..be85c09cd3b1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11213,7 +11213,9 @@ in
       virtualbox = pkgs.virtualboxHardened;
     };
 
-    wireguard = callPackage ../os-specific/linux/wireguard { };
+    # kept for backwards compatibility with nixos 16.03
+    wireguard_0_0_20161209 = callPackage ../os-specific/linux/wireguard/0.0.20161209.nix { };
+    wireguard = callPackage ../os-specific/linux/wireguard/latest.nix { };
 
     x86_energy_perf_policy = callPackage ../os-specific/linux/x86_energy_perf_policy { };
 
@@ -15261,7 +15263,9 @@ in
 
   wings = callPackage ../applications/graphics/wings { };
 
-  wireguard = callPackage ../os-specific/linux/wireguard { };
+  # kept for backwards compatibility with nixos 16.03
+  wireguard_0_0_20161209 = callPackage ../os-specific/linux/wireguard/0.0.20161209.nix { };
+  wireguard = callPackage ../os-specific/linux/wireguard/latest.nix { };
 
   wmname = callPackage ../applications/misc/wmname { };
 
