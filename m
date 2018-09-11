From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/37] pythonPackages.daiquiri: init at 1.5.0
Date: Tue, 11 Sep 2018 17:07:45 +0000
Message-ID: <46531.patch.add5b4fbff6b@nixpkgs.nixlore.dev>
In-Reply-To: <46531@nixpkgs.nixlore.dev>
References: <46531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46531/commits/add5b4fbff6be231aecaacd8d1ab7d2705f4abf7
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 - all test pass
 - fetchPypi
 - full meta
---
 .../python-modules/daiquiri/default.nix       | 31 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/python-modules/daiquiri/default.nix

diff --git a/pkgs/development/python-modules/daiquiri/default.nix b/pkgs/development/python-modules/daiquiri/default.nix
new file mode 100644
index 000000000000..b1d5dbb5dfe1
--- /dev/null
+++ b/pkgs/development/python-modules/daiquiri/default.nix
@@ -0,0 +1,31 @@
+{ stdenv
+, buildPythonPackage
+, fetchPypi
+, pbr
+, pytest
+, python-json-logger
+}:
+
+buildPythonPackage rec {
+  version = "1.5.0";
+  pname = "daiquiri";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "8832f28e110165b905993b4bdab638a3c245f5671d5976f226f2628e7d2e7862";
+  };
+
+  checkInputs = [ pytest ];
+  propagatedBuildInputs = [ pbr python-json-logger ];
+
+  checkPhase = ''
+    py.test daiquiri
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = https://github.com/jd/daiquiri;
+    description = "Library to configure Python logging easily";
+    license = licenses.asl20;
+    maintainers = [ maintainers.costrouc ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bdf119564adf..3ae41753bb79 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -244,6 +244,8 @@ in {
 
   cozy = callPackage ../development/python-modules/cozy { };
 
+  daiquiri = callPackage ../development/python-modules/daiquiri { };
+
   dendropy = callPackage ../development/python-modules/dendropy { };
 
   dependency-injector = callPackage ../development/python-modules/dependency-injector { };
