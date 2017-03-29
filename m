From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] flask_openid: init at 1.2.5
Date: Wed, 29 Mar 2017 23:00:27 +0000
Message-ID: <24458.patch.1e1b4138a570@nixpkgs.nixlore.dev>
In-Reply-To: <24458@nixpkgs.nixlore.dev>
References: <24458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24458/commits/1e1b4138a570bee053c1e0bb8db227c72e48db2e
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/flask-openid/default.nix   | 23 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/python-modules/flask-openid/default.nix

diff --git a/pkgs/development/python-modules/flask-openid/default.nix b/pkgs/development/python-modules/flask-openid/default.nix
new file mode 100644
index 000000000000..16d7635ccb3c
--- /dev/null
+++ b/pkgs/development/python-modules/flask-openid/default.nix
@@ -0,0 +1,23 @@
+{ lib, fetchPypi, buildPythonPackage, isPy3k, flask, python-openid, python3-openid }:
+
+buildPythonPackage rec {
+  pname = "Flask-OpenID";
+  version = "1.2.5";
+  name  = "${pname}-${version}";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1aycwmwi7ilcaa5ab8hm0bp6323zl8z25q9ha0gwrl8aihfgx3ss";
+  };
+
+  # there don't appear to be any tests
+  doCheck = false;
+
+  propagatedBuildInputs = [ flask ] ++ (if isPy3k then [ python3-openid ] else [ python-openid ]);
+
+  meta = {
+    homepage = "https://github.com/mitsuhiko/flask-openid/";
+    description = "OpenID support for Flask";
+    license = lib.licenses.bsd3;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 03a7a0c82af7..7e51a2b042cb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11509,6 +11509,8 @@ in {
 
   flask_oauthlib = callPackage ../development/python-modules/flask-oauthlib.nix { };
 
+  flask_openid = callPackage ../development/python-modules/flask-openid { };
+
   flask_principal = buildPythonPackage rec {
     name = "Flask-Principal-${version}";
     version = "0.4.0";
