From: "Matt Huszagh" <huszaghmatt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] pythonPackages.python-csxcad: init at 0.6.2
Date: Sun, 22 Sep 2019 20:01:47 +0000
Message-ID: <69262.patch.b99ce3e251f8@nixpkgs.nixlore.dev>
In-Reply-To: <69262@nixpkgs.nixlore.dev>
References: <69262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69262/commits/b99ce3e251f8d179b4e9e2801cdee22f1eccd6d4
X-GitHub-Login: matthuszagh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-csxcad/default.nix  | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/python-csxcad/default.nix

diff --git a/pkgs/development/python-modules/python-csxcad/default.nix b/pkgs/development/python-modules/python-csxcad/default.nix
new file mode 100644
index 000000000000..0e66130ae8b3
--- /dev/null
+++ b/pkgs/development/python-modules/python-csxcad/default.nix
@@ -0,0 +1,40 @@
+{ stdenv, buildPythonPackage, fetchFromGitHub
+, python, pythonPackages, cython
+, openems, csxcad
+}:
+
+buildPythonPackage rec {
+  pname = "python-csxcad";
+  version = "0.6.2";
+
+  src = fetchFromGitHub {
+    owner = "thliebig";
+    repo = "CSXCAD";
+    rev = "55899d0fc3dbfc2eb3ec60af9783925926e661a9";
+    sha256 = "18h10575c8k0bx7l0pk5ksqfc1vvnsg98br2987y8x4jmrw2jy50";
+  };
+
+  sourceRoot = "source/python";
+
+  buildInputs = [
+    cython
+  ];
+
+  propagatedBuildInputs = [
+    openems
+    csxcad
+    python
+    pythonPackages.numpy
+    pythonPackages.matplotlib
+  ];
+
+  setupPyBuildFlags = "-I${openems}/include -L${openems}/lib -R${openems}/lib";
+
+  meta = with stdenv.lib; {
+    description = "Python interface to CSXCAD";
+    homepage = http://openems.de/index.php/Main_Page.html;
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ matthuszagh ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f5a435174db2..986ed8ddda45 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4544,6 +4544,8 @@ in {
 
   python-oauth2 = callPackage ../development/python-modules/python-oauth2 { };
 
+  python-csxcad = callPackage ../development/python-modules/python-csxcad { };
+
   python_openzwave = callPackage ../development/python-modules/python_openzwave {
     inherit (pkgs) pkgconfig;
   };
