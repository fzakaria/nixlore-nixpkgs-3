From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/21] pythonPackages.asteval: init at 0.9.13
Date: Mon, 05 Nov 2018 22:54:55 +0000
Message-ID: <49807.patch.53676223cc55@nixpkgs.nixlore.dev>
In-Reply-To: <49807@nixpkgs.nixlore.dev>
References: <49807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49807/commits/53676223cc557de4e8b1c5683a147f4db4d02b69
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/asteval/default.nix        | 31 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/python-modules/asteval/default.nix

diff --git a/pkgs/development/python-modules/asteval/default.nix b/pkgs/development/python-modules/asteval/default.nix
new file mode 100644
index 000000000000..8f09bddc0e37
--- /dev/null
+++ b/pkgs/development/python-modules/asteval/default.nix
@@ -0,0 +1,31 @@
+{ stdenv
+, buildPythonPackage
+, fetchPypi
+, numpy
+, six
+, pytest
+}:
+
+buildPythonPackage rec {
+  pname = "asteval";
+  version = "0.9.13";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "8faf9f92b2b0d2ed376dc149d6bab2e01f614f6994722be9c16f982cbdd07c99";
+  };
+
+  checkInputs = [ pytest ];
+  propagatedBuildInputs = [ numpy six ];
+
+  checkPhase = ''
+    pytest tests
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Safe, minimalistic evaluator of python expression using ast module";
+    homepage = http://github.com/newville/asteval;
+    license = licenses.mit;
+    maintainers = [ maintainers.costrouc ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2eec448f00bf..b13375d7556f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -780,6 +780,8 @@ in {
 
   asgiref = callPackage ../development/python-modules/asgiref { };
 
+  asteval = callPackage ../development/python-modules/asteval { };
+
   python-editor = callPackage ../development/python-modules/python-editor { };
 
   python-gnupg = callPackage ../development/python-modules/python-gnupg {};
