From: "Sergey Mironov" <grrwlf@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] pythonPackages.onnx: init at 1.2.2
Date: Sat, 30 Jun 2018 08:19:07 +0000
Message-ID: <42807.patch.cf8de8022ecc@nixpkgs.nixlore.dev>
In-Reply-To: <42807@nixpkgs.nixlore.dev>
References: <42807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42807/commits/cf8de8022ecc0d98df015173ac80b21487a1bb5d
X-GitHub-Login: sergei-mironov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/onnx/default.nix           | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/onnx/default.nix

diff --git a/pkgs/development/python-modules/onnx/default.nix b/pkgs/development/python-modules/onnx/default.nix
new file mode 100644
index 000000000000..4828a41b6924
--- /dev/null
+++ b/pkgs/development/python-modules/onnx/default.nix
@@ -0,0 +1,43 @@
+{ stdenv
+, lib
+, fetchPypi
+, buildPythonPackage
+, protobufc
+, protobuf
+, cmake
+, pytestrunner
+, numpy
+, typing
+, typing-extensions
+}:
+
+buildPythonPackage rec {
+  pname = "onnx";
+  version = "1.2.2";
+
+  # FIXME: Disable mypy suport due to build failures, see
+  # https://github.com/NixOS/nixpkgs/pull/42807 for details
+  CMAKE_ARGS="-DONNX_GEN_PB_TYPE_STUBS=Off";
+
+  # FIXME: mypy and typing-extensions are intended to produce typing stubs.
+  # Sadly, they dont go saying `Failed to generate mypy stubs: No module
+  # named 'google.protobuf.compiler'`
+  nativeBuildInputs = [ cmake protobufc pytestrunner ];
+  propagatedBuildInputs = [ protobuf numpy typing typing-extensions ];
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1kyj0ivxdbi86mkq78wwm8hbgvl24xn5w8r1fvb5grd8md36xl4g";
+  };
+
+  # FIXME: Workaround 'ERROR: file not found: onnx/examples'. Maybe one shold
+  # try `fetchgit` instead of `fetchPypi`.
+  doCheck = false;
+
+  meta = {
+    homepage = https://onnx.ai;
+    description = "Open Neural Network Exchange";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ smironov ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f8decde80a5a..ed72ffbd1bbb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1620,6 +1620,8 @@ in {
 
   onkyo-eiscp = callPackage ../development/python-modules/onkyo-eiscp { };
 
+  onnx = callPackage ../development/python-modules/onnx { };
+
   pyunifi = callPackage ../development/python-modules/pyunifi { };
 
   tablib = callPackage ../development/python-modules/tablib { };
