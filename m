From: "Edmund Wu" <fangkazuto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.distribute: init at 0.7.3
Date: Sun, 28 Oct 2018 13:16:46 +0000
Message-ID: <49340.patch.d9294e641ad9@nixpkgs.nixlore.dev>
In-Reply-To: <49340@nixpkgs.nixlore.dev>
References: <49340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49340/commits/d9294e641ad9f695540a0d9943824dd3a7b112d9
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/distribute/default.nix     | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/distribute/default.nix

diff --git a/pkgs/development/python-modules/distribute/default.nix b/pkgs/development/python-modules/distribute/default.nix
new file mode 100644
index 000000000000..fb74f8ba4732
--- /dev/null
+++ b/pkgs/development/python-modules/distribute/default.nix
@@ -0,0 +1,41 @@
+{ stdenv, buildPythonPackage, fetchPypi
+, python, bootstrapped-pip
+, setuptools }:
+
+buildPythonPackage rec {
+  pname = "distribute";
+  version = "0.7.3";
+  format = "other";
+
+  src = fetchPypi {
+    inherit pname version;
+    extension = "zip";
+    sha256 = "0plc2dkmfd6p8lsqqvl1rryz03pf4i5198igml72zxywb78aiirx";
+  };
+
+  buildInputs = [
+    setuptools
+  ];
+
+  installPhase = ''
+    mkdir -p "$out/${python.sitePackages}"
+    export PYTHONPATH="$out/${python.sitePackages}:$PYTHONPATH"
+
+    mkdir -p dist
+    pushd dist
+
+    ${bootstrapped-pip}/bin/pip install *.whl --no-index --prefix=$out --no-cache --build tmpbuild ..
+    popd
+  '';
+
+  # No tests/ folder
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    description = "distribute legacy wrapper";
+    homepage = "https://pypi.org/project/distribute";
+    license = [
+      licenses.psfl
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 93aee66a567e..a4580f003963 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -324,6 +324,10 @@ in {
 
   distorm3 = callPackage ../development/python-modules/distorm3 { };
 
+  distribute = callPackage ../development/python-modules/distribute {
+    inherit (self) setuptools;
+  };
+
   distributed = callPackage ../development/python-modules/distributed { };
 
   docutils = callPackage ../development/python-modules/docutils { };
