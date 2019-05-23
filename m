From: "Roman Kuznetsov" <roman@kuznero.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/15] pythonPackages.flask-gravatar: init at 0.5.0
Date: Thu, 23 May 2019 22:12:39 +0000
Message-ID: <61977.patch.3b7e169603f0@nixpkgs.nixlore.dev>
In-Reply-To: <61977@nixpkgs.nixlore.dev>
References: <61977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61977/commits/3b7e169603f0f9a3d2739978242a6bf3c53e6bca
X-GitHub-Login: kuznero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/flask-gravatar/default.nix | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/flask-gravatar/default.nix

diff --git a/pkgs/development/python-modules/flask-gravatar/default.nix b/pkgs/development/python-modules/flask-gravatar/default.nix
new file mode 100644
index 000000000000..f059a77350a1
--- /dev/null
+++ b/pkgs/development/python-modules/flask-gravatar/default.nix
@@ -0,0 +1,46 @@
+{ stdenv
+, buildPythonPackage
+, python
+, fetchPypi
+, flask
+, pytest
+, pytest-runner
+, pytestcov
+, pytestpep8
+, pydocstyle
+, isort
+, check-manifest
+}:
+
+buildPythonPackage rec {
+  pname = "Flask-Gravatar";
+  version = "0.5.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1qb2ylirjajdqsmldhwfdhf8i86k7vlh3y4gnqfqj4n6q8qmyrk0";
+  };
+
+  buildInputs = [
+    pytest
+    pytest-runner
+    pytestcov
+    pytestpep8
+    pydocstyle
+    isort
+    check-manifest
+  ];
+
+  doCheck = false;
+
+  propagatedBuildInputs = [
+    flask
+  ];
+
+  meta = with stdenv.lib; {
+    description = "This is small and simple integration gravatar into flask";
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ kuznero ];
+    homepage = https://github.com/zzzsochi/Flask-Gravatar;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8d142bec2993..6251f1c8ff06 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2663,6 +2663,8 @@ in {
 
   flask-babelex = callPackage ../development/python-modules/flask-babelex { };
 
+  flask-gravatar = callPackage ../development/python-modules/flask-gravatar { };
+
   flask-peewee = callPackage ../development/python-modules/flask-peewee { };
 
   flask-mongoengine = callPackage ../development/python-modules/flask-mongoengine { };
