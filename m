From: "Tobias Happ" <tobias.happ@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] pythonPackages.pyvirtualdisplay: init at 0.2.3
Date: Sun, 23 Jun 2019 15:42:54 +0000
Message-ID: <63692.patch.43a1ed0415e0@nixpkgs.nixlore.dev>
In-Reply-To: <63692@nixpkgs.nixlore.dev>
References: <63692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63692/commits/43a1ed0415e0901a081d3762c845f76d2c052e27
X-GitHub-Login: Gerschtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pyvirtualdisplay/default.nix              | 29 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyvirtualdisplay/default.nix

diff --git a/pkgs/development/python-modules/pyvirtualdisplay/default.nix b/pkgs/development/python-modules/pyvirtualdisplay/default.nix
new file mode 100644
index 000000000000..ad8081f28ec1
--- /dev/null
+++ b/pkgs/development/python-modules/pyvirtualdisplay/default.nix
@@ -0,0 +1,29 @@
+{ stdenv, buildPythonPackage, fetchPypi, EasyProcess, entrypoint2, pathpy
+, pillow, pyscreenshot, nose
+}:
+
+buildPythonPackage rec {
+  pname = "PyVirtualDisplay";
+  version = "0.2.3";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1ankzn4d3akm3dkbsl1w988kjgad07lp3brh1kkwn9v75pm073b5";
+  };
+
+  propagatedBuildInputs = [ EasyProcess ];
+  checkInputs = [ entrypoint2 nose pathpy pillow pyscreenshot ];
+
+  checkPhase = ''
+    runHook preCheck
+    nosetests -v .
+    runHook postCheck
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Python wrapper for Xvfb, Xephyr and Xvnc";
+    homepage = https://github.com/ponty/pyvirtualdisplay;
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ gerschtli ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 58da4127f59b..6d1060c6e784 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1136,6 +1136,8 @@ in {
 
   pyvcd = callPackage ../development/python-modules/pyvcd { };
 
+  pyvirtualdisplay = callPackage ../development/python-modules/pyvirtualdisplay { };
+
   pyvoro = callPackage ../development/python-modules/pyvoro { };
 
   relatorio = callPackage ../development/python-modules/relatorio { };
