From: "tbenst" <lensman@tylerbenster.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] pythonPackages.hdmf: init at 1.3.3
Date: Wed, 11 Dec 2019 06:55:53 +0000
Message-ID: <75482.patch.5e5e7cd0451c@nixpkgs.nixlore.dev>
In-Reply-To: <75482@nixpkgs.nixlore.dev>
References: <75482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75482/commits/5e5e7cd0451c54088300775a29c1cfdd6fe22491
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/hdmf/default.nix           | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/hdmf/default.nix

diff --git a/pkgs/development/python-modules/hdmf/default.nix b/pkgs/development/python-modules/hdmf/default.nix
new file mode 100644
index 000000000000..30e091426514
--- /dev/null
+++ b/pkgs/development/python-modules/hdmf/default.nix
@@ -0,0 +1,42 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, chardet
+, h5py
+, numpy
+, scipy
+, pandas
+, ruamel_yaml
+, six
+, unittest2
+}:
+
+buildPythonPackage rec {
+  pname = "hdmf";
+  version = "1.3.3";
+  # pynwb depends on 1.3.3. 1.4 does not work
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0r3wj5pifhzfa773lnkl7garc18svfvpk5y5p0d0ww4xc2hab1k1";
+  };
+
+  checkInputs = [ unittest2 ];
+
+  propagatedBuildInputs = [
+    chardet
+    h5py
+    numpy
+    scipy
+    pandas
+    ruamel_yaml
+    six
+  ];
+
+  meta = with lib; {
+    description = "A package for standardizing hierarchical object data";
+    homepage = "https://github.com/hdmf-dev/hdmf";
+    license = licenses.bsd3-lbnl;
+    maintainers = [ maintainers.tbenst ];
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ed3191fd604b..21f0ee5f230e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -595,6 +595,8 @@ in {
 
   parver = callPackage ../development/python-modules/parver { };
   arpeggio = callPackage ../development/python-modules/arpeggio { };
+  hdmf = callPackage ../development/python-modules/hdmf { };
+
   invoke = callPackage ../development/python-modules/invoke { };
 
   distorm3 = callPackage ../development/python-modules/distorm3 { };
