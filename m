From: "Bignaux Ronan" <ronan@aimao.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] indicator-cpufreq: init at bzr 98
Date: Thu, 27 Feb 2020 11:51:01 +0000
Message-ID: <81174.patch.eb29b828cf47@nixpkgs.nixlore.dev>
In-Reply-To: <81174@nixpkgs.nixlore.dev>
References: <81174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81174/commits/eb29b828cf47ea5e6f17af48b42dd4cd0d52bd5d
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/indicator-cpufreq/default.nix       | 39 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/os-specific/linux/indicator-cpufreq/default.nix

diff --git a/pkgs/os-specific/linux/indicator-cpufreq/default.nix b/pkgs/os-specific/linux/indicator-cpufreq/default.nix
new file mode 100644
index 000000000000..8163dde68a46
--- /dev/null
+++ b/pkgs/os-specific/linux/indicator-cpufreq/default.nix
@@ -0,0 +1,39 @@
+{ stdenv, cpufrequtils, lib, fetchbzr, gobject-introspection
+  , intltool, glib, python3, wrapGAppsHook }:
+
+python3.pkgs.buildPythonApplication {
+  name = "indicator-cpufreq-98";
+  src = fetchbzr {
+    url = lp:indicator-cpufreq;
+    rev = "98";
+    sha256 = "0h54mxqy0xi73vn3q7vx99lhry38ysfhfd5rnbcyhf5lvm4xrj8i";
+  };
+
+  patchPhase = ''
+    substituteInPlace data/com.ubuntu.IndicatorCpufreqSelector.service \
+      --replace /usr $out
+    substituteInPlace indicator_cpufreq/cpufreq.py \
+      --replace find_library\(\"cpufreq\"\) \"$(realpath ${lib.makeLibraryPath [cpufrequtils]}/libcpufreq.so)\"
+  '';
+
+  nativeBuildInputs = with python3.pkgs;  [
+
+    distutils_extra
+    intltool
+    wrapGAppsHook
+    #wrapPython
+  ];
+
+  propagatedBuildInputs = with python3.pkgs; [
+    dbus-python pygobject3 glib gobject-introspection ];
+
+  doCheck = false;
+
+  meta = {
+    homepage = https://launchpad.net/indicator-cpufreq;
+    description = "Indicator applet for displaying and changing CPU frequency on-the-fly";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ genesis ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dbe63bdee2dd..e9425bebebc3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16317,6 +16317,8 @@ in
     openssl = openssl_1_0_2;
   };
 
+  indicator-cpufreq = callPackage ../os-specific/linux/indicator-cpufreq { };
+
   intel2200BGFirmware = callPackage ../os-specific/linux/firmware/intel2200BGFirmware { };
 
   intel-compute-runtime = callPackage ../os-specific/linux/intel-compute-runtime { };
