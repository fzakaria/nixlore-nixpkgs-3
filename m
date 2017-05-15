From: "Sasha Delly" <shura.sdll@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] preshed: init at 1.0.0
Date: Mon, 15 May 2017 01:16:06 +0000
Message-ID: <25791.patch.bd0f1a9a1a49@nixpkgs.nixlore.dev>
In-Reply-To: <25791@nixpkgs.nixlore.dev>
References: <25791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25791/commits/bd0f1a9a1a49697fee939378dd945d0beab09a38
X-GitHub-Login: aptlin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/preshed/default.nix        | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/preshed/default.nix

diff --git a/pkgs/development/python-modules/preshed/default.nix b/pkgs/development/python-modules/preshed/default.nix
new file mode 100644
index 000000000000..d82408e620ea
--- /dev/null
+++ b/pkgs/development/python-modules/preshed/default.nix
@@ -0,0 +1,37 @@
+{ stdenv
+, buildPythonPackage
+, fetchPypi
+, pytest
+, cython
+, cymem
+, python
+}:
+buildPythonPackage rec {
+  name = "${pname}-${version}";
+  pname = "preshed";
+  version = "1.0.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1pdl4p2d32ficfh18xdkgsj6ajzdxc6mxhhf84z0wq1l8viskcx6";
+  };
+
+  propagatedBuildInputs = [
+   cython
+   cymem
+  ];
+  buildInputs = [
+    pytest
+  ];
+
+  checkPhase = ''
+    ${python.interpreter} setup.py test
+  '';
+  
+  meta = with stdenv.lib; {
+    description = "Cython hash tables that assume keys are pre-hashed";
+    homepage = https://github.com/explosion/preshed;
+    license = licenses.mit;
+    maintainers = with maintainers; [ sdll ];
+    };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6bf828903cde..aaae695ee606 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -31352,8 +31352,12 @@ EOF
 
   murmurhash = callPackage ../development/python-modules/murmurhash { };      
 
+
   plac = callPackage ../development/python-modules/plac { };        
 
+
+  preshed = callPackage ../development/python-modules/preshed { };
+
 });
 
 in fix' (extends overrides packages)
