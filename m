From: "Sasha Delly" <shura.sdll@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] morfessor: init at 2.0.2a4
Date: Mon, 15 May 2017 14:34:36 +0000
Message-ID: <25804.patch.7592c4323b85@nixpkgs.nixlore.dev>
In-Reply-To: <25804@nixpkgs.nixlore.dev>
References: <25804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25804/commits/7592c4323b85eef11466592d533567adbd7a890e
X-GitHub-Login: aptlin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/morfessor/default.nix      | 27 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/python-modules/morfessor/default.nix

diff --git a/pkgs/development/python-modules/morfessor/default.nix b/pkgs/development/python-modules/morfessor/default.nix
new file mode 100644
index 000000000000..7a9942d5b3df
--- /dev/null
+++ b/pkgs/development/python-modules/morfessor/default.nix
@@ -0,0 +1,27 @@
+{ stdenv
+, buildPythonPackage
+, fetchPypi
+, python
+}:
+
+buildPythonPackage rec {
+  name = "${pname}-${version}";
+  pname = "Morfessor";
+  version = "2.0.2a4";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1c0qbr241vs7zamj6s3l14fgw3ssca4b58kx351jvgc1pypb70s3";
+  };
+
+  checkPhase = ''
+    ${python.interpreter} setup.py test
+  '';
+  
+  meta = with stdenv.lib; {
+    description = "Python Implementation and Extensions for Morfessor Baseline, a tool for unsupervised and semi-supervised morphological segmentation";
+    homepage = https://morfessor.readthedocs.org/;
+    license = licenses.bsdOriginal;
+    maintainers = with maintainers; [ sdll ];
+    };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 54bbfb0e1989..95867e8ba2f2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -31354,6 +31354,8 @@ EOF
 
   pyemd = callPackage ../development/python-modules/pyemd { };
 
+  morfessor = callPackage ../development/python-modules/morfessor { };
+
 });
 
 in fix' (extends overrides packages)
