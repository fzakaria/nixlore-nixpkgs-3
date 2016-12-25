From: "Rory McNamara" <git@rorym.cnamara.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] pythonPackages.aniso8601: init at 1.2.0
Date: Sun, 25 Dec 2016 00:54:22 +0000
Message-ID: <21398.patch.da473505d5f4@nixpkgs.nixlore.dev>
In-Reply-To: <21398@nixpkgs.nixlore.dev>
References: <21398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21398/commits/da473505d5f43d51275f3c12195220c537b19dc7
X-GitHub-Login: psychomario
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aniso8601/default.nix      | 25 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/python-modules/aniso8601/default.nix

diff --git a/pkgs/development/python-modules/aniso8601/default.nix b/pkgs/development/python-modules/aniso8601/default.nix
new file mode 100644
index 000000000000..fee941876db6
--- /dev/null
+++ b/pkgs/development/python-modules/aniso8601/default.nix
@@ -0,0 +1,25 @@
+{
+stdenv, pkgs, python, wrapPython, buildPythonPackage,
+dateutil, pytest
+}:
+
+buildPythonPackage rec {
+  pname = "aniso8601";
+  name = "${pname}-${version}";
+  version = "1.2.0";
+  src = pkgs.fetchurl {
+    url = "mirror://pypi/a/${pname}/${name}.tar.gz";
+    sha256 = "1m2d83rm684xdf54ynfd9lv3slv7bkqq6pcirh2aibvl4pw0092h";
+  };
+  checkPhase = ''
+    py.test
+  '';
+  meta = with stdenv.lib; {
+    description = "A library for parsing ISO 8601 strings";
+    homepage    = "https://bitbucket.org/nielsenb/aniso8601";
+    license     = licenses.bsd3;
+    platforms   = platforms.linux;
+  };
+  propagatedBuildInputs = [ dateutil pytest ];
+  maintainer = with stdenv.lib.maintainers; [ psychomario ];
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 60d897520f36..afa384342e93 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -31771,6 +31771,8 @@ EOF
 
   Flask-RESTful = callPackage ../development/python-modules/Flask-RESTful { };
 
+  aniso8601 = callPackage ../development/python-modules/aniso8601 { };
+
 });
 
 in fix' (extends overrides packages)
