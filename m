From: "Matt Huszagh" <huszaghmatt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] pythonPackages.python-openems: init at 0.0.33
Date: Sun, 22 Sep 2019 20:01:48 +0000
Message-ID: <69262.patch.6b8a978a80e8@nixpkgs.nixlore.dev>
In-Reply-To: <69262@nixpkgs.nixlore.dev>
References: <69262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69262/commits/6b8a978a80e863c6f164fe199b8cd7c616da1639
X-GitHub-Login: matthuszagh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-openems/default.nix | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/python-openems/default.nix

diff --git a/pkgs/development/python-modules/python-openems/default.nix b/pkgs/development/python-modules/python-openems/default.nix
new file mode 100644
index 000000000000..51662a1306aa
--- /dev/null
+++ b/pkgs/development/python-modules/python-openems/default.nix
@@ -0,0 +1,42 @@
+{ stdenv, buildPythonPackage, fetchFromGitHub
+, python, pythonPackages, cython
+, openems, csxcad, boost
+}:
+
+buildPythonPackage rec {
+  pname = "python-openems";
+  version = "0.0.33";
+
+  src = fetchFromGitHub {
+    owner = "thliebig";
+    repo = "openEMS";
+    rev = "ffcf5ee0a64b2c64be306a3154405b0f13d5fbba";
+    sha256 = "1c8wlv0caxlhpicji26k93i9797f1alz6g2kc3fi18id0b0bjgha";
+  };
+
+  sourceRoot = "source/python";
+
+  buildInputs = [
+    cython
+    boost
+  ];
+
+  propagatedBuildInputs = [
+    openems
+    csxcad
+    python
+    pythonPackages.python-csxcad
+    pythonPackages.numpy
+    pythonPackages.h5py
+  ];
+
+  setupPyBuildFlags = "-I${openems}/include -L${openems}/lib -R${openems}/lib";
+
+  meta = with stdenv.lib; {
+    description = "Python interface to OpenEMS";
+    homepage = http://openems.de/index.php/Main_Page.html;
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ matthuszagh ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 986ed8ddda45..58341c1845b8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4544,6 +4544,8 @@ in {
 
   python-oauth2 = callPackage ../development/python-modules/python-oauth2 { };
 
+  python-openems = callPackage ../development/python-modules/python-openems { };
+
   python-csxcad = callPackage ../development/python-modules/python-csxcad { };
 
   python_openzwave = callPackage ../development/python-modules/python_openzwave {
