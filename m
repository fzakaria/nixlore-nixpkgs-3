From: "Rory McNamara" <git@rorym.cnamara.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] pythonPackages.Flask-RESTful: init at 0.3.5
Date: Sun, 25 Dec 2016 00:54:21 +0000
Message-ID: <21398.patch.8269f59069a8@nixpkgs.nixlore.dev>
In-Reply-To: <21398@nixpkgs.nixlore.dev>
References: <21398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21398/commits/8269f59069a8bb0efc879c5dc6fa3456ec3562f4
X-GitHub-Login: psychomario
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/Flask-RESTful/default.nix  | 23 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/python-modules/Flask-RESTful/default.nix

diff --git a/pkgs/development/python-modules/Flask-RESTful/default.nix b/pkgs/development/python-modules/Flask-RESTful/default.nix
new file mode 100644
index 000000000000..b3f9d1cb5412
--- /dev/null
+++ b/pkgs/development/python-modules/Flask-RESTful/default.nix
@@ -0,0 +1,23 @@
+{
+stdenv, pkgs, python, wrapPython, buildPythonPackage,
+flask, pytz, six, aniso8601, itsdangerous, click, jinja2, werkzeug, dateutil, nose
+}:
+
+buildPythonPackage rec {
+  pname = "Flask-RESTful";
+  name = "${pname}-${version}";
+  version = "0.3.5";
+  src = pkgs.fetchurl {
+    url = "mirror://pypi/F/${pname}/${name}.tar.gz";
+    sha256 = "0hjcmdb56b7z4bkw848lxfkyrpnkwzmqn2dgnlv12mwvjpzsxr6c";
+  };
+  PYTHON_EGG_CACHE = "`pwd`/.egg-cache";
+  meta = with stdenv.lib; {
+    description = "Simple framework for creating REST APIs";
+    homepage    = "https://github.com/flask-restful/flask-restful/";
+    license     = licenses.bsd3;
+    platforms   = platforms.linux;
+  };
+  propagatedBuildInputs = [ flask pytz six aniso8601 itsdangerous click jinja2 werkzeug dateutil nose ];
+  maintainer = with stdenv.lib.maintainers; [ psychomario ];
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8656c6e3aa45..60d897520f36 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -31769,6 +31769,8 @@ EOF
 
   blessed = callPackage ../development/python-modules/blessed { };
 
+  Flask-RESTful = callPackage ../development/python-modules/Flask-RESTful { };
+
 });
 
 in fix' (extends overrides packages)
