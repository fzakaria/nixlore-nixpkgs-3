From: "Roman Kuznetsov" <roman@kuznero.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/15] pythonPackages.flask-paranoid: init at 0.2.0
Date: Thu, 23 May 2019 22:12:27 +0000
Message-ID: <61977.patch.955aae667720@nixpkgs.nixlore.dev>
In-Reply-To: <61977@nixpkgs.nixlore.dev>
References: <61977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61977/commits/955aae6677204b2a927cace9483b4ce79c0721f0
X-GitHub-Login: kuznero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/flask-paranoid/default.nix | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/flask-paranoid/default.nix

diff --git a/pkgs/development/python-modules/flask-paranoid/default.nix b/pkgs/development/python-modules/flask-paranoid/default.nix
new file mode 100644
index 000000000000..ac0bf13307ac
--- /dev/null
+++ b/pkgs/development/python-modules/flask-paranoid/default.nix
@@ -0,0 +1,38 @@
+{ stdenv
+, buildPythonPackage
+, python
+, fetchPypi
+, flask
+}:
+
+buildPythonPackage rec {
+  pname = "Flask-Paranoid";
+  version = "0.2.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0jf7f31pwiqd6dwhiyhwcix1c9d7l5aam93q2pqm80ifcibr5vm2";
+  };
+
+  propagatedBuildInputs = [
+    flask
+  ];
+
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    description = "Simple user session protection";
+    longDescription = ''
+      When a client connects to an application, a "paranoid" token will be
+      generated according to the IP address and user agent. In all subsequent
+      requests, the token will be recalculated and checked against the one
+      computed for the first request. If the session cookie is stolen and the
+      attacker tries to use it from another location, the generated token will
+      be different, and in that case the extension will clear the session and
+      block the request.
+    '';
+    license = licenses.mit;
+    maintainers = with maintainers; [ kuznero ];
+    homepage = https://github.com/miguelgrinberg/flask-paranoid;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b253d39e807e..81f29aa9c50b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2687,6 +2687,8 @@ in {
 
   flask-paginate = callPackage ../development/python-modules/flask-paginate { };
 
+  flask-paranoid = callPackage ../development/python-modules/flask-paranoid { };
+
   flask_principal = callPackage ../development/python-modules/flask-principal { };
 
   flask-pymongo = callPackage ../development/python-modules/Flask-PyMongo { };
