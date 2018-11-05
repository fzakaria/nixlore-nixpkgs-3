From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/21] pythonPackages.ipydatawidgets: init at 4.0.0
Date: Mon, 05 Nov 2018 22:54:52 +0000
Message-ID: <49807.patch.692408d17dbf@nixpkgs.nixlore.dev>
In-Reply-To: <49807@nixpkgs.nixlore.dev>
References: <49807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49807/commits/692408d17dbf013dda398e3ed01e58844c543215
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ipydatawidgets/default.nix | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/ipydatawidgets/default.nix

diff --git a/pkgs/development/python-modules/ipydatawidgets/default.nix b/pkgs/development/python-modules/ipydatawidgets/default.nix
new file mode 100644
index 000000000000..eb6571b2aafa
--- /dev/null
+++ b/pkgs/development/python-modules/ipydatawidgets/default.nix
@@ -0,0 +1,39 @@
+{ stdenv
+, buildPythonPackage
+, fetchPypi
+, traittypes
+, six
+, numpy
+, ipywidgets
+, nbval
+, pytest
+, matplotlib
+}:
+
+buildPythonPackage rec {
+  pname = "ipydatawidgets";
+  version = "4.0.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "b88219b58c3bb61d1af960860b62838fdcc6401d4e1b4449b4c93738858dd32d";
+  };
+
+  passthru = {
+    jupyterlabExtensions = [ "jupyterlab-datawidgets" ];
+  };
+
+  checkInputs = [ nbval pytest ];
+  propagatedBuildInputs = [ traittypes six numpy ipywidgets ];
+
+  checkPhase = ''
+    pytest ipydatawidgets
+  '';
+
+  meta = with stdenv.lib; {
+    description = "A set of widgets to help facilitate reuse of large datasets across widgets";
+    homepage = https://github.com/vidartf/ipydatawidgets;
+    license = licenses.bsdOriginal;
+    maintainers = [ maintainers.costrouc ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2596703e0259..46c10f438bc0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2564,6 +2564,8 @@ in {
 
   ipython_genutils = callPackage ../development/python-modules/ipython_genutils { };
 
+  ipydatawidgets = callPackage ../development/python-modules/ipydatawidgets { };
+
   ipywidgets = callPackage ../development/python-modules/ipywidgets { };
 
   ipywebrtc = callPackage ../development/python-modules/ipywebrtc { };
