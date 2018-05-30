From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] pythonPackages.cxxfilt: init at 0.1.0
Date: Wed, 30 May 2018 17:07:35 +0000
Message-ID: <41264.patch.389457597bc1@nixpkgs.nixlore.dev>
In-Reply-To: <41264@nixpkgs.nixlore.dev>
References: <41264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41264/commits/389457597bc13c0b038b7cf1aa5bef5405ec1e12
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cxxfilt/default.nix        | 27 +++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/development/python-modules/cxxfilt/default.nix

diff --git a/pkgs/development/python-modules/cxxfilt/default.nix b/pkgs/development/python-modules/cxxfilt/default.nix
new file mode 100644
index 000000000000..9c72677a8c6f
--- /dev/null
+++ b/pkgs/development/python-modules/cxxfilt/default.nix
@@ -0,0 +1,27 @@
+{ stdenv, fetchPypi, buildPythonPackage, setuptools_scm
+, pytest
+}:
+buildPythonPackage rec {
+  pname = "cxxfilt";
+  version = "0.1.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1mkxiaw8p9vwmk7np63hjnmkb327454jyrg8lcfbwfahmqk1zi3v";
+  };
+
+  buildInputs = [ setuptools_scm ];
+  # propagatedBuildInputs = [ cxxfilt pygccxml ];
+
+  checkInputs = [ pytest ];
+
+  meta = with stdenv.lib; {
+    homepage = https://github.com/afg984/python-cxxfilt;
+    description = "Demangling C++ symbols in Python";
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ teto ];
+  };
+}
+
+
+
