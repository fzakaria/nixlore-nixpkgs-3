From: "Vladimir Kirillov" <proger@wilab.org.ua>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] import sysdig 0.1.81
Date: Tue, 06 May 2014 19:01:03 +0000
Message-ID: <2544.patch.6deb2e7a8493@nixpkgs.nixlore.dev>
In-Reply-To: <2544@nixpkgs.nixlore.dev>
References: <2544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2544/commits/6deb2e7a8493c5c65715892c4d4b26b4c559d752
X-GitHub-Login: proger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to deploy,

```
    environment.systemPackages = [ pkgs.sysdig ];
    boot.extraModulePackages = [ pkgs.sysdig ];
    boot.kernelModules = [ "sysdig-probe" ];
```
---
 .../tools/analysis/sysdig/default.nix         | 32 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 +++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/tools/analysis/sysdig/default.nix

diff --git a/pkgs/development/tools/analysis/sysdig/default.nix b/pkgs/development/tools/analysis/sysdig/default.nix
new file mode 100644
index 000000000000..ae9bae911125
--- /dev/null
+++ b/pkgs/development/tools/analysis/sysdig/default.nix
@@ -0,0 +1,32 @@
+{ fetchgit, stdenv, kernel, cmake, perl }:
+
+stdenv.mkDerivation rec {
+  name = "sysdig-${version}-${kernel.version}";
+  version = "0.1.81";
+
+  src = fetchgit {
+    url = "https://github.com/draios/sysdig";
+    rev = "refs/tags/${version}";
+    sha256 = "1n7jgm6x9nvcwqf6y69bqh7fq24i1p1hsr0sy4gngf6flc70p9dl";
+  };
+
+  preConfigure = ''
+    export KERNELDIR="${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+    export INSTALL_MOD_PATH="$out"
+  '';
+
+  postInstall = ''
+    make install_driver
+  '';
+
+  buildInputs = [ kernel cmake perl ];
+
+  meta = {
+    description = "System-level exploration: capture system state and activity from a running Linux instance, then save, filter and analyze";
+    homepage = http://www.sysdig.org/;
+    license = "GPLv2";
+    maintainers = [ ];
+    platforms = stdenv.lib.platforms.linux;
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fc38595d3903..389bdc67a1cb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2032,6 +2032,10 @@ let
 
   sysbench = callPackage ../development/tools/misc/sysbench {};
 
+  sysdig = callPackage ../development/tools/analysis/sysdig/default.nix {
+    kernel = linux;
+  };
+
   system_config_printer = callPackage ../tools/misc/system-config-printer {
     libxml2 = libxml2Python;
    };
