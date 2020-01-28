From: "Farkas, Arnold" <arnold.farkas@worldquant.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.xmlrunner: init at 1.7.7
Date: Tue, 28 Jan 2020 09:59:22 +0000
Message-ID: <78695.patch.5978cbe61861@nixpkgs.nixlore.dev>
In-Reply-To: <78695@nixpkgs.nixlore.dev>
References: <78695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78695/commits/5978cbe61861b70dfce1a884ec42cbf821fa76c0
X-GitHub-Login: arnoldfarkas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/xmlrunner/default.nix      | 21 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/development/python-modules/xmlrunner/default.nix

diff --git a/pkgs/development/python-modules/xmlrunner/default.nix b/pkgs/development/python-modules/xmlrunner/default.nix
new file mode 100644
index 000000000000..b3e55a2e80bc
--- /dev/null
+++ b/pkgs/development/python-modules/xmlrunner/default.nix
@@ -0,0 +1,21 @@
+{ lib, buildPythonPackage, fetchPypi }:
+
+buildPythonPackage rec {
+  pname = "xmlrunner";
+  version = "1.7.7";
+  
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "5a6113d049eca7646111ee657266966e5bbfb0b5ceb2e83ee0772e16d7110f39";
+  };
+  
+  # No test is implemented for this package
+  doCheck = false;
+  
+  meta = with lib; {
+    description = "PyUnit-based test runner with JUnit like XML reporting";
+    homepage = "https://github.com/pycontribs/xmlrunner";
+    license = licenses.lgpl2;
+    maintainers = [ maintainers.arnoldfarkas ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index df480391e13d..b0456fdeba4a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5671,6 +5671,8 @@ in {
 
   xml2rfc = callPackage ../development/python-modules/xml2rfc { };
 
+  xmlrunner = callPackage ../development/python-modules/xmlrunner { };
+
   xmlschema = callPackage ../development/python-modules/xmlschema { };
 
   xmltodict = callPackage ../development/python-modules/xmltodict { };
