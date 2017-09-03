From: "Josef Kemetmueller" <josef.kemetmueller@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] pythonPackages.fiona: init at 1.7.9
Date: Sun, 03 Sep 2017 21:11:04 +0000
Message-ID: <28953.patch.aad9a691ab89@nixpkgs.nixlore.dev>
In-Reply-To: <28953@nixpkgs.nixlore.dev>
References: <28953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28953/commits/aad9a691ab8905031c499f6cabd7284e596a079d
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fiona/default.nix          | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/fiona/default.nix

diff --git a/pkgs/development/python-modules/fiona/default.nix b/pkgs/development/python-modules/fiona/default.nix
new file mode 100644
index 000000000000..42e8e423bdda
--- /dev/null
+++ b/pkgs/development/python-modules/fiona/default.nix
@@ -0,0 +1,41 @@
+{ stdenv, buildPythonPackage, fetchPypi,
+  six, cligj, munch, click-plugins, enum34, pytest, nose,
+  gdal
+}:
+
+buildPythonPackage rec {
+  pname = "Fiona";
+  version = "1.7.9";
+  name = "${pname}-${version}";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1fmdgpfnifaqfqwkfiwkpk19wmpi9avmh8a7jqylqi578jvp3fwi";
+  };
+
+  buildInputs = [
+    gdal
+  ];
+
+  propagatedBuildInputs = [
+    six
+    cligj
+    munch
+    click-plugins
+    enum34
+  ];
+
+  checkInputs = [
+    pytest
+    nose
+  ];
+
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    description = "OGR's neat, nimble, no-nonsense API for Python";
+    homepage = http://toblerity.org/fiona/;
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ knedlsepp ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ea0527d8cc22..80dcfa5662f5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9917,6 +9917,8 @@ in {
     };
   };
 
+  fiona = callPackage ../development/python-modules/fiona { gdal = pkgs.gdal; };
+
   flake8 = callPackage ../development/python-modules/flake8 { };
 
   flake8-blind-except = callPackage ../development/python-modules/flake8-blind-except { };
