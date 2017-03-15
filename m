From: "Antoine Eiche" <lewo@abesis.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.pycassa: init at 1.11.2
Date: Wed, 15 Mar 2017 13:52:22 +0000
Message-ID: <23920.patch.4f12c107c19f@nixpkgs.nixlore.dev>
In-Reply-To: <23920@nixpkgs.nixlore.dev>
References: <23920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23920/commits/4f12c107c19fcd97ace251122b177df5609b323e
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pycassa/default.nix        | 24 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/python-modules/pycassa/default.nix

diff --git a/pkgs/development/python-modules/pycassa/default.nix b/pkgs/development/python-modules/pycassa/default.nix
new file mode 100644
index 000000000000..e5db0d7c931f
--- /dev/null
+++ b/pkgs/development/python-modules/pycassa/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, buildPythonPackage, fetchurl, thrift, isPy3k }:
+
+buildPythonPackage rec {
+  version = "1.11.2";
+  name = "pycassa-${version}";
+  src = fetchurl {
+    url = "mirror://pypi/p/pycassa/${name}.tar.gz";
+    sha256 = "1nsqjzgn6v0rya60dihvbnrnq1zwaxl2qwf0sr08q9qlkr334hr6";
+  };
+
+  disabled = isPy3k;
+
+  # Tests are not executed since they require a cassandra up and
+  # running
+  doCheck = false;
+
+  propagatedBuildInputs = [ thrift ];
+
+  meta = {
+    description = "pycassa is a python client library for Apache Cassandra";
+    homepage = http://github.com/pycassa/pycassa;
+    license = stdenv.licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 99a797ea509a..2dab3f7d15b6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8948,6 +8948,8 @@ in {
     };
   };
 
+  pycassa = callPackage ../development/python-modules/pycassa { };
+
    pybluez = buildPythonPackage rec {
     version = "unstable-20160819";
     pname = "pybluez";
