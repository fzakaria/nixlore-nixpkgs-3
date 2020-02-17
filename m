From: "Farkas, Arnold" <arnold.farkas@worldquant.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.pydruid: init at 0.5.8
Date: Mon, 17 Feb 2020 09:09:37 +0000
Message-ID: <80345.patch.1e175f1592dc@nixpkgs.nixlore.dev>
In-Reply-To: <80345@nixpkgs.nixlore.dev>
References: <80345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80345/commits/1e175f1592dcd9b39ad83e74e3a36e613849f5cd
X-GitHub-Login: arnoldfarkas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pydruid/default.nix        | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100755 pkgs/development/python-modules/pydruid/default.nix

diff --git a/pkgs/development/python-modules/pydruid/default.nix b/pkgs/development/python-modules/pydruid/default.nix
new file mode 100755
index 000000000000..49721f7b4067
--- /dev/null
+++ b/pkgs/development/python-modules/pydruid/default.nix
@@ -0,0 +1,50 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pandas
+, prompt_toolkit
+, pycurl
+, pygments
+, pytest
+, pytestrunner
+, requests
+, six
+, sqlalchemy
+, tabulate
+, tornado
+}:
+
+buildPythonPackage rec {
+  pname = "pydruid";
+  version = "0.5.8";
+
+  src = fetchFromGitHub {
+    owner = "druid-io";
+    repo = pname;
+    rev = version;
+    sha256 = "0zb6zmklib26fzv5dvqzy0h0p1ljjgkklnjm66imc35mx5irpzcv";
+  };
+
+  patchPhase = ''
+    # timestamp is added to the end of the list, and dict keeps keys in insertion order
+    substituteInPlace tests/test_query.py --replace  \
+      "def expected_results_csv_reader():" "
+    EXPECTED_RESULTS_PANDAS = list(map(lambda x: dict(list(x.items())[1:] + [list(x.items())[0]]), EXPECTED_RESULTS_PANDAS))
+    def expected_results_csv_reader():"
+  '';
+ 
+  propagatedBuildInputs = [ pandas prompt_toolkit pycurl pygments requests six sqlalchemy tabulate tornado ];
+
+  checkInputs = [ pytest pytestrunner ];
+  
+  checkPhase = ''
+    pytest tests
+  '';
+
+  meta = with lib; {
+    description = "A Python connector for Druid";
+    homepage = "https://github.com/druid-io/pydruid";
+    license = licenses.asl20;
+    maintainers = [ maintainers.arnoldfarkas ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 148990650dd2..8ac4006b8324 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1066,6 +1066,8 @@ in {
 
   pydrive = callPackage ../development/python-modules/pydrive { };
 
+  pydruid = callPackage ../development/python-modules/pydruid { };
+
   pydy = callPackage ../development/python-modules/pydy { };
 
   pyexiv2 = disabledIf isPy3k (toPythonModule (callPackage ../development/python-modules/pyexiv2 {}));
