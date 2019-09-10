From: "Pamplemousse" <xav.maso@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.z3-solver: init at 4.8.5.0
Date: Tue, 10 Sep 2019 16:24:30 +0000
Message-ID: <68430.patch.e9c4c67f6138@nixpkgs.nixlore.dev>
In-Reply-To: <68430@nixpkgs.nixlore.dev>
References: <68430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68430/commits/e9c4c67f6138763550c7d80968af1cf73e1318c9
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/z3-solver/default.nix      | 31 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/python-modules/z3-solver/default.nix

diff --git a/pkgs/development/python-modules/z3-solver/default.nix b/pkgs/development/python-modules/z3-solver/default.nix
new file mode 100644
index 000000000000..7270ad6dc443
--- /dev/null
+++ b/pkgs/development/python-modules/z3-solver/default.nix
@@ -0,0 +1,31 @@
+{ buildPythonPackage
+, fetchPypi
+, lib
+, setuptools
+}:
+
+buildPythonPackage rec {
+  pname = "z3-solver";
+  version = "4.8.5.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0qpfhpdvlmif94ckbf5lwqfn0jv9j8f5ph38pqlzp60w4lh80xpj";
+  };
+
+  propagatedBuildInputs = [ setuptools ];
+
+  setupPyBuildFlags = [
+     "--plat-name x86_64-linux"
+   ];
+
+  # tests require other angr related components
+  doCheck = false;
+
+  meta = with lib; {
+    description = "angr's version of the python binding for the Z3 theorem prover";
+    homepage = "https://github.com/angr/z3";
+    license = licenses.mit;
+    maintainers = [ maintainers.pamplemousse ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c7183f7a7934..a46fb55191c7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6196,6 +6196,8 @@ in {
     inherit python;
   })).python;
 
+  z3-solver = callPackage ../development/python-modules/z3-solver { };
+
   zeroc-ice = callPackage ../development/python-modules/zeroc-ice { };
 
   zm-py = callPackage ../development/python-modules/zm-py { };
