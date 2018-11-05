From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/21] pythonPackages.jupyter-c-kernel: init at 1.2.2
Date: Mon, 05 Nov 2018 22:54:44 +0000
Message-ID: <49807.patch.219a7a6a0cb0@nixpkgs.nixlore.dev>
In-Reply-To: <49807@nixpkgs.nixlore.dev>
References: <49807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49807/commits/219a7a6a0cb078c03ebfe9d558a3ab2d0d3e925d
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../jupyter-c-kernel/default.nix              | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/jupyter-c-kernel/default.nix

diff --git a/pkgs/development/python-modules/jupyter-c-kernel/default.nix b/pkgs/development/python-modules/jupyter-c-kernel/default.nix
new file mode 100644
index 000000000000..30100c230e83
--- /dev/null
+++ b/pkgs/development/python-modules/jupyter-c-kernel/default.nix
@@ -0,0 +1,40 @@
+{ stdenv
+, buildPythonPackage
+, fetchPypi
+, writeText
+, python
+, isPy27
+}:
+
+let kernelSpecFile = writeText "kernel.json" (builtins.toJSON {
+       argv = [ "${python.interpreter}" "-m" "jupyter_c_kernel" "-f" "{connection_file}" ];
+       display_name = "C";
+       language = "c";
+    });
+in
+buildPythonPackage rec {
+  pname = "jupyter_c_kernel";
+  version = "1.2.2";
+  disabled = isPy27;
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "e4b34235b42761cfc3ff08386675b2362e5a97fb926c135eee782661db08a140";
+  };
+
+  # install kernel manually
+  postInstall = ''
+    mkdir -p $out/share/jupyter/kernels/C/
+    ln -s ${kernelSpecFile} $out/share/jupyter/kernels/C/kernel.json
+  '';
+
+  # no tests available
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    description = "Minimalistic C kernel for Jupyter";
+    homepage = https://github.com/brendanrius/jupyter-c-kernel/;
+    license = licenses.mit;
+    maintainers = [ maintainers.costrouc ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ab7176b18c02..e608d63adf9f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2608,6 +2608,8 @@ in {
 
   jupyter_core = callPackage ../development/python-modules/jupyter_core { };
 
+  jupyter-c-kernel = callPackage ../development/python-modules/jupyter-c-kernel { };
+
   jupyter-repo2docker = callPackage ../development/python-modules/jupyter-repo2docker {
     pkgs-docker = pkgs.docker;
   };
