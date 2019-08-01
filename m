From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] pythonPackages.xmlschema: init at 1.0.13
Date: Thu, 01 Aug 2019 20:31:17 +0000
Message-ID: <65750.patch.a7279ea9dc22@nixpkgs.nixlore.dev>
In-Reply-To: <65750@nixpkgs.nixlore.dev>
References: <65750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65750/commits/a7279ea9dc2258dcca834983567bb26e8168e021
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/xmlschema/default.nix      | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/xmlschema/default.nix

diff --git a/pkgs/development/python-modules/xmlschema/default.nix b/pkgs/development/python-modules/xmlschema/default.nix
new file mode 100644
index 000000000000..c021bde60cd8
--- /dev/null
+++ b/pkgs/development/python-modules/xmlschema/default.nix
@@ -0,0 +1,39 @@
+{ lib, buildPythonPackage, fetchFromGitHub
+, elementpath
+, pytest
+}:
+
+buildPythonPackage rec {
+  version = "1.0.13";
+  pname = "xmlschema";
+
+  src = fetchFromGitHub {
+    owner = "sissaschool";
+    repo = "xmlschema";
+    rev = "v${version}";
+    sha256 = "182439gqhlxhr9rdi9ak33z4ffy1w9syhykkckkl6mq050c80qdr";
+  };
+
+  propagatedBuildInputs = [ elementpath ];
+
+  checkInputs = [ pytest ];
+
+  # Ignore broken fixtures, and tests for files which don't exist.
+  # For darwin, we need to explicity say we can't reach network
+  checkPhase = ''
+    substituteInPlace xmlschema/tests/__init__.py \
+      --replace "SKIP_REMOTE_TESTS = " "SKIP_REMOTE_TESTS = True #"
+    pytest . \
+      --ignore=xmlschema/tests/test_factory.py \
+      --ignore=xmlschema/tests/test_validators.py \
+      --ignore=xmlschema/tests/test_schemas.py \
+      -k 'not element_tree_import_script'
+  '';
+
+  meta = with lib; {
+    description = "XML Schema validator and data conversion library for Python";
+    homepage = "https://github.com/sissaschool/xmlschema";
+    license = licenses.mit;
+    maintainers = with maintainers; [ jonringer ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c79605656482..d7b317d444b3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4949,6 +4949,8 @@ in {
 
   xml2rfc = callPackage ../development/python-modules/xml2rfc { };
 
+  xmlschema = callPackage ../development/python-modules/xmlschema { };
+
   xmltodict = callPackage ../development/python-modules/xmltodict { };
 
   xarray = callPackage ../development/python-modules/xarray { };
