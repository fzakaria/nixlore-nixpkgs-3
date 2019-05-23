From: "Roman Kuznetsov" <roman@kuznero.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/15] pythonPackages.flask-security: init at 3.0.0
Date: Thu, 23 May 2019 22:12:36 +0000
Message-ID: <61977.patch.5340a3fd085d@nixpkgs.nixlore.dev>
In-Reply-To: <61977@nixpkgs.nixlore.dev>
References: <61977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61977/commits/5340a3fd085d578b20955152eb8dc967fefd3ee5
X-GitHub-Login: kuznero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/flask-security/default.nix | 88 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 90 insertions(+)
 create mode 100644 pkgs/development/python-modules/flask-security/default.nix

diff --git a/pkgs/development/python-modules/flask-security/default.nix b/pkgs/development/python-modules/flask-security/default.nix
new file mode 100644
index 000000000000..008e6c0c6be6
--- /dev/null
+++ b/pkgs/development/python-modules/flask-security/default.nix
@@ -0,0 +1,88 @@
+{ stdenv
+, buildPythonPackage
+, python
+, fetchPypi
+, flask
+, flask-babelex
+, flask_login
+, flask_mail
+, flask-mongoengine
+, flask-peewee
+, flask_principal
+, flask_sqlalchemy
+, flask_wtf
+, pydocstyle
+, pytest
+, pytest-runner
+, pytest-translations
+, pytest-flakes
+, pytestcov
+, pytestpep8
+, passlib
+, pony
+, mongoengine
+, mock
+, isort
+, check-manifest
+}:
+
+buildPythonPackage rec {
+  pname = "Flask-Security";
+  version = "3.0.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0ck4ybpppka56cqv0s26h1jjq6sqvwmqfm85ylq9zy28b9gsl7fn";
+  };
+
+  buildInputs = [
+    pydocstyle
+    pytest
+    pytest-runner
+    pytest-translations
+    pytest-flakes
+    pytestcov
+    pytestpep8
+    flask-babelex
+    flask_login
+    flask-mongoengine
+    flask_mail
+    flask-peewee
+    flask_principal
+    flask_sqlalchemy
+    flask_wtf
+    passlib
+    pony
+    mongoengine
+    mock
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
+    description = "Quick and simple security for Flask applications";
+    longDescription = ''
+      Flask-Security allows you to quickly add common security mechanisms to your Flask application. They include:
+
+      1.  Session based authentication
+      2.  Role management
+      3.  Password hashing
+      4.  Basic HTTP authentication
+      5.  Token based authentication
+      6.  Token based account activation (optional)
+      7.  Token based password recovery / resetting (optional)
+      8.  User registration (optional)
+      9.  Login tracking (optional)
+      10. JSON/Ajax Support
+    '';
+    license = licenses.mit;
+    maintainers = with maintainers; [ kuznero ];
+    homepage = https://github.com/mattupstate/flask-security;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8a9fbab83430..e4958e7fee53 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2709,6 +2709,8 @@ in {
 
   flask-restplus = callPackage ../development/python-modules/flask-restplus { };
 
+  flask-security = callPackage ../development/python-modules/flask-security { };
+
   flask_script = callPackage ../development/python-modules/flask-script { };
 
   flask-silk = callPackage ../development/python-modules/flask-silk { };
