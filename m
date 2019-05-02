From: "Massimo Redaelli" <massimo@typish.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/14] pythonPackages.rules: init at 2.0.1
Date: Thu, 02 May 2019 16:23:58 +0000
Message-ID: <60775.patch.c2a20c7e2913@nixpkgs.nixlore.dev>
In-Reply-To: <60775@nixpkgs.nixlore.dev>
References: <60775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60775/commits/c2a20c7e2913a3746d0d992027f3f773dda281b5
X-GitHub-Login: mredaelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rules/default.nix          | 22 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/development/python-modules/rules/default.nix

diff --git a/pkgs/development/python-modules/rules/default.nix b/pkgs/development/python-modules/rules/default.nix
new file mode 100644
index 000000000000..876a3947f3d9
--- /dev/null
+++ b/pkgs/development/python-modules/rules/default.nix
@@ -0,0 +1,22 @@
+{ buildPythonPackage, fetchPypi, django, lib, coverage }:
+
+buildPythonPackage rec {
+  pname = "rules";
+  version = "2.0.1";
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1bixkim9a15ddrbispznrbd96j7dbibvd3v502jsabxgw43w8iys";
+  };
+
+  propagatedBuildInputs = [ django ];
+
+  checkInputs = [ coverage ];
+  checkPhase = "coverage run tests/manage.py test testsuite";
+
+  meta = with lib; {
+    description = "Awesome Django authorization, without the database";
+    license = licenses.mit;
+    homepage = https://github.com/dfunckt/django-rules;
+    maintainers = with maintainers; [ mredaelli ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7c68d34ec940..181ab38c4106 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4522,6 +4522,8 @@ in {
 
   ruamel_yaml = callPackage ../development/python-modules/ruamel_yaml { };
 
+  rules = callPackage ../development/python-modules/rules { };
+
   runsnakerun = callPackage ../development/python-modules/runsnakerun { };
 
   pysendfile = callPackage ../development/python-modules/pysendfile { };
