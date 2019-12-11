From: "tbenst" <lensman@tylerbenster.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] pythonPackages.pynwb: init at 1.1.2
Date: Wed, 11 Dec 2019 06:55:52 +0000
Message-ID: <75482.patch.29c87f7580ec@nixpkgs.nixlore.dev>
In-Reply-To: <75482@nixpkgs.nixlore.dev>
References: <75482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75482/commits/29c87f7580ecd75e148ceb6f4de39bf9ab729f3f
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix                              |  5 ++
 .../python-modules/pynwb/default.nix          | 64 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 71 insertions(+)
 create mode 100644 pkgs/development/python-modules/pynwb/default.nix

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 986b7fa1fdd9..d65ab8838788 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -100,6 +100,11 @@ lib.mapAttrs (n: v: v // { shortName = n; }) {
     fullName = ''BSD 3-clause "New" or "Revised" License'';
   };
 
+  bsd3-lbnl = spdx {
+    spdxId = "BSD-3-Clause-LBNL";
+    fullName = ''Lawrence Berkeley National Labs BSD variant license'';
+  };
+
   bsdOriginal = spdx {
     spdxId = "BSD-4-Clause";
     fullName = ''BSD 4-clause "Original" or "Old" License'';
diff --git a/pkgs/development/python-modules/pynwb/default.nix b/pkgs/development/python-modules/pynwb/default.nix
new file mode 100644
index 000000000000..ab476258764d
--- /dev/null
+++ b/pkgs/development/python-modules/pynwb/default.nix
@@ -0,0 +1,64 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, chardet
+, h5py
+, hdmf
+, numpy
+, pandas
+, python-dateutil
+, ruamel_yaml
+, six
+, unittest2
+}:
+
+buildPythonPackage rec {
+  pname = "pynwb";
+  version = "1.1.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "35955986ab44849776809bcbb65880d5baed44aebaff5f0eb85eabc7b1c3a1f0";
+  };
+
+
+  # # Package conditions to handle
+  # # might have to sed setup.py and egg.info in patchPhase
+  # # sed -i "s/<package>.../<package>/"
+  # hdmf (==1.3.3)
+  patchPhase = ''
+    substituteInPlace requirements.txt \
+      --replace "chardet==3.0.4" "chardet" \
+      --replace "h5py==2.10.0" "h5py" \
+      --replace "hdmf==1.3.3" "hdmf" \
+      --replace "numpy==1.17.2" "numpy" \
+      --replace "pandas==0.25.1" "pandas" \
+      --replace "python-dateutil==2.8.0" "python-dateutil" \
+      --replace "ruamel.yaml==0.16.5" "ruamel.yaml" \
+      --replace "six==1.12.0" "six"
+    rm tests/build_fake_data.py
+    rm tests/build_fake_extension.py
+  '';
+
+  # doCheck = false;
+
+  checkInputs = [ unittest2 ];
+
+  propagatedBuildInputs = [
+    chardet
+    h5py
+    hdmf
+    numpy
+    pandas
+    python-dateutil
+    ruamel_yaml
+    six
+  ];
+
+  meta = with lib; {
+    description = "Package for working with Neurodata stored in the NWB format";
+    homepage = https://github.com/NeurodataWithoutBorders/pynwb;
+    license = licenses.bsd3-lbnl;
+    maintainers = [ maintainers.tbenst ];
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9b4552205d8f..ed3191fd604b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -896,6 +896,8 @@ in {
 
   pdfx = callPackage ../development/python-modules/pdfx { };
 
+  pynwb = callPackage ../development/python-modules/pynwb { };
+
   pyperf = callPackage ../development/python-modules/pyperf { };
 
   pefile = callPackage ../development/python-modules/pefile { };
