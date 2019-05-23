From: "Roman Kuznetsov" <roman@kuznero.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/15] pythonPackages.flask-peewee: init at 3.0.3
Date: Thu, 23 May 2019 22:12:33 +0000
Message-ID: <61977.patch.35a6aa814e17@nixpkgs.nixlore.dev>
In-Reply-To: <61977@nixpkgs.nixlore.dev>
References: <61977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61977/commits/35a6aa814e176baff90a31bc5cab881ee625e43d
X-GitHub-Login: kuznero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/flask-peewee/default.nix   | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/flask-peewee/default.nix

diff --git a/pkgs/development/python-modules/flask-peewee/default.nix b/pkgs/development/python-modules/flask-peewee/default.nix
new file mode 100644
index 000000000000..7ae01762c052
--- /dev/null
+++ b/pkgs/development/python-modules/flask-peewee/default.nix
@@ -0,0 +1,35 @@
+{ stdenv
+, buildPythonPackage
+, python
+, fetchPypi
+, flask
+, wtf-peewee
+}:
+
+buildPythonPackage rec {
+  pname = "flask-peewee";
+  version = "3.0.3";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0z9v068367jd72mbr1m87xpdlsc9hwxq5shkrw9sjswpqhx4h29c";
+  };
+
+  buildInputs = [
+    wtf-peewee
+  ];
+
+  doCheck = false;
+
+  propagatedBuildInputs = [
+    flask
+    wtf-peewee
+  ];
+
+  meta = with stdenv.lib; {
+    description = "flask integration for peewee, including admin, authentication, rest api and more";
+    license = licenses.mit;
+    maintainers = with maintainers; [ kuznero ];
+    homepage = https://github.com/coleifer/flask-peewee;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 23ea869b3c44..d0364a17cc74 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2661,6 +2661,8 @@ in {
 
   flask-babelex = callPackage ../development/python-modules/flask-babelex { };
 
+  flask-peewee = callPackage ../development/python-modules/flask-peewee { };
+
   pony = callPackage ../development/python-modules/pony { };
 
   mongoengine = callPackage ../development/python-modules/mongoengine { };
