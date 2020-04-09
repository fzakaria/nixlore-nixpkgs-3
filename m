From: "Tyler Benster" <tbenst@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.hdmf: init at 1.6.1
Date: Thu, 09 Apr 2020 22:56:09 +0000
Message-ID: <84857.patch.cc984b763487@nixpkgs.nixlore.dev>
In-Reply-To: <84857@nixpkgs.nixlore.dev>
References: <84857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84857/commits/cc984b763487e7c789916885e789b4bd5cc59ed2
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/hdmf/default.nix           | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/hdmf/default.nix

diff --git a/pkgs/development/python-modules/hdmf/default.nix b/pkgs/development/python-modules/hdmf/default.nix
new file mode 100644
index 000000000000..04f037e18efb
--- /dev/null
+++ b/pkgs/development/python-modules/hdmf/default.nix
@@ -0,0 +1,34 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, h5py
+, numpy
+, scipy
+, pandas
+, ruamel_yaml
+}:
+
+buildPythonPackage rec {
+  pname = "hdmf";
+  version = "1.6.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "97327af064d398f97b1ceaaee02cea872654dccf6dd2dce106dc2f3ec85bed38";
+  };
+
+  propagatedBuildInputs = [
+    h5py
+    numpy
+    scipy
+    pandas
+    ruamel_yaml
+  ];
+
+  meta = with lib; {
+    description = "A package for standardizing hierarchical object data";
+    homepage = "https://github.com/hdmf-dev/hdmf";
+    license = licenses.bsd3;
+    maintainers = [ maintainers.tbenst ];
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 74c35edad8f6..01e00b1c917b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -672,6 +672,8 @@ in {
 
   parver = callPackage ../development/python-modules/parver { };
   arpeggio = callPackage ../development/python-modules/arpeggio { };
+  hdmf = callPackage ../development/python-modules/hdmf { };
+
   invoke = callPackage ../development/python-modules/invoke { };
 
   distorm3 = callPackage ../development/python-modules/distorm3 { };
