From: "Sasha Delly" <shura.sdll@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] smart_open: init at 1.5.2
Date: Mon, 15 May 2017 14:34:32 +0000
Message-ID: <25804.patch.3d7791313984@nixpkgs.nixlore.dev>
In-Reply-To: <25804@nixpkgs.nixlore.dev>
References: <25804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25804/commits/3d7791313984f0cc2677329e15b5999a655314c4
X-GitHub-Login: aptlin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/smart_open/default.nix     | 65 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 67 insertions(+)
 create mode 100644 pkgs/development/python-modules/smart_open/default.nix

diff --git a/pkgs/development/python-modules/smart_open/default.nix b/pkgs/development/python-modules/smart_open/default.nix
new file mode 100644
index 000000000000..d43faa2822b0
--- /dev/null
+++ b/pkgs/development/python-modules/smart_open/default.nix
@@ -0,0 +1,65 @@
+{ stdenv
+, buildPythonPackage
+, fetchFromGitHub
+, fetchPypi
+, python
+, requests
+, boto
+, moto
+, responses
+, isPy3k
+, mock
+}:
+let
+  bz2file = buildPythonPackage rec {
+    name = "${pname}-${version}";
+    pname = "bz2file";
+    version = "0.98";
+
+    src = fetchPypi {
+      inherit pname version;      
+      sha256 = "126s53fkpx04f33a829yqqk8fj4png3qwg4m66cvlmhmwc8zihb4";
+    };
+
+    # fails to find a test.support module
+    doCheck = false;
+
+    meta = with stdenv.lib; {
+      description = "a Python library for reading and writing bzip2-compressed files";
+      homepage = https://github.com/nvawda/bz2file;
+      license = licenses.asl20;
+      maintainers = with maintainers; [ sdll ];
+    };    
+  };
+in buildPythonPackage rec {
+  name = "${pname}-${version}";
+  pname = "smart_open";
+  version = "1.5.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1nkw6i9ijmbmx01j8ssb3n7v2va9in2y5z3ksficcxyh62mdf7i3";
+  };
+
+  propagatedBuildInputs = [
+    boto
+    requests
+    bz2file
+  ];
+  buildInputs = [
+    mock
+    moto
+    responses    
+  ];
+
+  checkPhase = ''
+    ${python.interpreter} setup.py test
+  '';
+  
+  meta = with stdenv.lib; {
+    description = "Utils for streaming large files (S3, HDFS, gzip, bz2...)";
+    homepage = https://github.com/RaRe-Technologies/smart_open;
+    license = licenses.mit;
+    maintainers = with maintainers; [ sdll ];
+    };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index db52731f0b23..ec600f6b5c79 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -31346,6 +31346,8 @@ EOF
 
   distro = callPackage ../development/python-modules/distro { };
 
+  smart_open = callPackage ../development/python-modules/smart_open { };  
+
 });
 
 in fix' (extends overrides packages)
