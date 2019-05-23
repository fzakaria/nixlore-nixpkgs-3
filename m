From: "Roman Kuznetsov" <roman@kuznero.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/15] pythonPackages.flask-mongoengine: init at 0.9.5
Date: Thu, 23 May 2019 22:12:35 +0000
Message-ID: <61977.patch.597875f3269a@nixpkgs.nixlore.dev>
In-Reply-To: <61977@nixpkgs.nixlore.dev>
References: <61977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61977/commits/597875f3269a2f7ed3eeb7c0f4f45633060d8f98
X-GitHub-Login: kuznero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../flask-mongoengine/default.nix             | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/flask-mongoengine/default.nix

diff --git a/pkgs/development/python-modules/flask-mongoengine/default.nix b/pkgs/development/python-modules/flask-mongoengine/default.nix
new file mode 100644
index 000000000000..92f606ebcc61
--- /dev/null
+++ b/pkgs/development/python-modules/flask-mongoengine/default.nix
@@ -0,0 +1,42 @@
+{ stdenv
+, buildPythonPackage
+, python
+, fetchPypi
+, flask
+, flask_wtf
+, rednose
+, six
+, mongoengine
+}:
+
+buildPythonPackage rec {
+  pname = "flask-mongoengine";
+  version = "0.9.5";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1hcg2kz88ih2350pmfdkqjpvf4nh09fqn3sckdzc7qjbzkm6lhhg";
+  };
+
+  buildInputs = [
+    flask
+    flask_wtf
+    rednose
+    six
+    mongoengine
+  ];
+
+  doCheck = false;
+
+  propagatedBuildInputs = [
+    flask
+    mongoengine
+  ];
+
+  meta = with stdenv.lib; {
+    description = "A Flask extension that provides integration with MongoEngine";
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ kuznero ];
+    homepage = https://github.com/mongoengine/flask-mongoengine;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d0364a17cc74..8a9fbab83430 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2663,6 +2663,8 @@ in {
 
   flask-peewee = callPackage ../development/python-modules/flask-peewee { };
 
+  flask-mongoengine = callPackage ../development/python-modules/flask-mongoengine { };
+
   pony = callPackage ../development/python-modules/pony { };
 
   mongoengine = callPackage ../development/python-modules/mongoengine { };
