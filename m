From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] pythonPackages.whither: Inits at 0.3.2
Date: Sat, 14 Jul 2018 17:55:43 +0000
Message-ID: <43536.patch.2a11ebc258e8@nixpkgs.nixlore.dev>
In-Reply-To: <43536@nixpkgs.nixlore.dev>
References: <43536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43536/commits/2a11ebc258e87770b54ba3f30fcfe3c9fba9b3dd
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/whither/default.nix        | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/whither/default.nix

diff --git a/pkgs/development/python-modules/whither/default.nix b/pkgs/development/python-modules/whither/default.nix
new file mode 100644
index 000000000000..cb4ad2beab24
--- /dev/null
+++ b/pkgs/development/python-modules/whither/default.nix
@@ -0,0 +1,34 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, ruamel_yaml
+, pyqt5
+}:
+
+buildPythonPackage rec {
+  pname = "whither";
+  version = "0.3.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "07ybxf5280dq6ismmm38r6xkd4s395l3yi3h0df5ff41da0ra93h";
+  };
+
+
+  propagatedBuildInputs = [
+    ruamel_yaml
+    pyqt5
+  ];
+
+  # I'm not sure why we don't find PyQt5 here but there's a similar
+  # sed on other packages.
+  postPatch = "sed -i /PyQt5/d setup.py";
+
+
+  meta = with lib; {
+    homepage = "https://github.com/Antergos/whither";
+    description = "Universal Linux Application SDK";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ samueldr ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6ac09121fac2..a0c501ac96bf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18111,6 +18111,8 @@ EOF
   qiskit = callPackage ../development/python-modules/qiskit { };
 
   qasm2image = callPackage ../development/python-modules/qasm2image { };
+
+  whither = callPackage ../development/python-modules/whither { };
 });
 
 in fix' (extends overrides packages)
