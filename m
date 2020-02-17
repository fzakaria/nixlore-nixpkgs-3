From: "Farkas, Arnold" <arnold.farkas@worldquant.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.spavro: init at 1.1.22
Date: Mon, 17 Feb 2020 08:48:22 +0000
Message-ID: <80338.patch.a32e4e55bb60@nixpkgs.nixlore.dev>
In-Reply-To: <80338@nixpkgs.nixlore.dev>
References: <80338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80338/commits/a32e4e55bb60b5bca6662dabf5af5cffa5aa7c07
X-GitHub-Login: arnoldfarkas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/spavro/default.nix         | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/spavro/default.nix

diff --git a/pkgs/development/python-modules/spavro/default.nix b/pkgs/development/python-modules/spavro/default.nix
new file mode 100644
index 000000000000..e2560173e162
--- /dev/null
+++ b/pkgs/development/python-modules/spavro/default.nix
@@ -0,0 +1,35 @@
+{ lib, buildPythonPackage, fetchFromGitHub, python, six }:
+
+buildPythonPackage rec {
+  pname = "spavro";
+  version = "1.1.22";
+  
+  src = fetchFromGitHub {
+    owner = "pluralsight";
+    repo = "spavro";
+    # version 1.1.22 is not tagged on GitHub
+    rev = "6a6c32d53e3b882964fbcbd9b4e3bfd071567be0";
+    sha256 = "0y1gnh282j9phq0rmj9zrr19wzgdwn5n5svqlpc8icx8z3slf7g0";
+  };
+  
+  propagatedBuildInputs = [ six ];
+  
+  # test_ipc.py:test_server_with_path depends on accessing an external server
+  patchPhase = ''
+    substituteInPlace test/test_ipc.py --replace \
+    "def test_server_with_path(self):" \
+    "@unittest.skip('depends on accessing an external server')
+      def test_server_with_path(self):"
+  '';
+  
+  checkPhase = ''
+    ${python.interpreter} -m unittest discover -s test 
+  '';
+  
+  meta = with lib; {
+    description = "(SP)eedier AVRO implementation using Cython";
+    homepage = "http://github.com/pluralsight/spavro";
+    license = licenses.asl20;
+    maintainers = [ maintainers.arnoldfarkas ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 148990650dd2..84d0f7a8b241 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1394,6 +1394,8 @@ in {
 
   sparse = callPackage ../development/python-modules/sparse { };
 
+  spavro =  callPackage ../development/python-modules/spavro { };
+
   spglib = callPackage ../development/python-modules/spglib { };
 
   sshpubkeys = callPackage ../development/python-modules/sshpubkeys { };
