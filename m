From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/21] pythonPackages.ansible-runner: init at 1.1.2
Date: Mon, 05 Nov 2018 22:54:43 +0000
Message-ID: <49807.patch.adf72b79fdf3@nixpkgs.nixlore.dev>
In-Reply-To: <49807@nixpkgs.nixlore.dev>
References: <49807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49807/commits/adf72b79fdf3745eb68ed9be00e7a873df1889f2
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ansible-runner/default.nix | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/ansible-runner/default.nix

diff --git a/pkgs/development/python-modules/ansible-runner/default.nix b/pkgs/development/python-modules/ansible-runner/default.nix
new file mode 100644
index 000000000000..53786c5db16a
--- /dev/null
+++ b/pkgs/development/python-modules/ansible-runner/default.nix
@@ -0,0 +1,39 @@
+{ stdenv
+, buildPythonPackage
+, fetchPypi
+, six
+, pyyaml
+, python-daemon
+, pexpect
+, psutil
+, pytest
+, mock
+, python
+}:
+
+buildPythonPackage rec {
+  pname = "ansible-runner";
+  version = "1.1.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "2376b39c7b4749e17e15a21844e37164d6df964c9f35f27aa679c0707b1f7b19";
+  };
+
+  checkInputs = [ pytest mock python ];
+  propagatedBuildInputs = [ six pyyaml python-daemon pexpect psutil ];
+
+  checkPhase = ''
+    pytest test
+  '';
+
+  # tests fail due to python location during test
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    description = "Stable and consistent interface abstraction to Ansible";
+    homepage = https://github.com/ansible/ansible-runner;
+    license = licenses.asl20;
+    maintainers = [ maintainers.costrouc ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b7cc9455f488..ab7176b18c02 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -184,6 +184,8 @@ in {
 
   ansible-kernel = callPackage ../development/python-modules/ansible-kernel { };
 
+  ansible-runner = callPackage ../development/python-modules/ansible-runner { };
+
   argon2_cffi = callPackage ../development/python-modules/argon2_cffi { };
 
   asana = callPackage ../development/python-modules/asana { };
