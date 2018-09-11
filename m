From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/37] pythonPackages.reno: init at 2.10.0
Date: Tue, 11 Sep 2018 17:07:52 +0000
Message-ID: <46531.patch.e9a742a9f691@nixpkgs.nixlore.dev>
In-Reply-To: <46531@nixpkgs.nixlore.dev>
References: <46531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46531/commits/e9a742a9f691b1b1f48a26c40ca8c8707661aa58
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 - fetchPypi
 - full meta
 - tests mostly run but requires git repository for full testing not
   pypi release
---
 .../python-modules/reno/default.nix           | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/reno/default.nix

diff --git a/pkgs/development/python-modules/reno/default.nix b/pkgs/development/python-modules/reno/default.nix
new file mode 100644
index 000000000000..50baf4a2e01c
--- /dev/null
+++ b/pkgs/development/python-modules/reno/default.nix
@@ -0,0 +1,40 @@
+{ stdenv
+, buildPythonPackage
+, fetchPypi
+, pbr
+, pyyaml
+, six
+, dulwich
+, hacking
+, mock
+, coverage
+, subunit
+, openstackdocstheme
+, testrepository
+, testscenarios
+, testtools
+, sphinx
+}:
+
+buildPythonPackage rec {
+  version = "2.10.0";
+  pname = "reno";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "11335394139e57bf14856a233d4b02689f3290b9be09d91c1909dc4cada48822";
+  };
+
+  checkInputs = [ hacking mock coverage subunit openstackdocstheme testrepository testscenarios testtools sphinx ];
+  propagatedBuildInputs = [ pbr pyyaml six dulwich ];
+
+  # checks require git repository
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    homepage = https://docs.openstack.org/reno/latest/;
+    description = "RElease NOtes manager";
+    license = licenses.asl20;
+    maintainers = [ maintainers.costrouc ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2f5f9bdee750..43203cfedd2c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11186,6 +11186,8 @@ in {
     };
   };
 
+  reno = callPackage ../development/python-modules/reno { };
+
   reportlab = callPackage ../development/python-modules/reportlab { };
 
   requests2 = throw "requests2 has been deprecated. Use requests instead.";
