From: "Daiderd Jordan" <daiderd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.pynvim: use msgpack 1.0.0
Date: Mon, 24 Feb 2020 07:49:13 +0000
Message-ID: <80934.patch.fe719d023c41@nixpkgs.nixlore.dev>
In-Reply-To: <80934@nixpkgs.nixlore.dev>
References: <80934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80934/commits/fe719d023c41b9d87bcbb1a03b1bbacdeed5d944
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updating the default version currently breaks a number of other
packages.
---
 .../python-modules/msgpack/1.0.0.nix          | 28 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  6 +++-
 2 files changed, 33 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/msgpack/1.0.0.nix

diff --git a/pkgs/development/python-modules/msgpack/1.0.0.nix b/pkgs/development/python-modules/msgpack/1.0.0.nix
new file mode 100644
index 000000000000..8095c151da7c
--- /dev/null
+++ b/pkgs/development/python-modules/msgpack/1.0.0.nix
@@ -0,0 +1,28 @@
+{ buildPythonPackage
+, fetchPypi
+, pytest
+, lib
+}:
+
+buildPythonPackage rec {
+  pname = "msgpack";
+  version = "1.0.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1h5mxh84rcw04dvxy1qbfn2hisavfqgilh9k09rgyjhd936dad4m";
+  };
+
+  checkPhase = ''
+    py.test
+  '';
+
+  checkInputs = [ pytest ];
+
+  meta = {
+    homepage = https://github.com/msgpack/msgpack-python;
+    description = "MessagePack serializer implementation for Python";
+    license = lib.licenses.asl20;
+    # maintainers =  ?? ;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3b5e60ae9607..d9d31dea3020 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4346,6 +4346,8 @@ in {
 
   msgpack = callPackage ../development/python-modules/msgpack {};
 
+  msgpack_1_0_0 = callPackage ../development/python-modules/msgpack/1.0.0.nix {};
+
   msgpack-numpy = callPackage ../development/python-modules/msgpack-numpy {};
 
   msrplib = callPackage ../development/python-modules/msrplib { };
@@ -6468,7 +6470,9 @@ in {
 
   trollius = callPackage ../development/python-modules/trollius {};
 
-  pynvim = callPackage ../development/python-modules/pynvim {};
+  pynvim = callPackage ../development/python-modules/pynvim {
+    msgpack = self.msgpack_1_0_0;
+  };
 
   typogrify = callPackage ../development/python-modules/typogrify { };
 
