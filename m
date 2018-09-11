From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/37] pythonPackages.openstackdocstheme: init at 1.23.2
Date: Tue, 11 Sep 2018 17:07:51 +0000
Message-ID: <46531.patch.a0ba13315f24@nixpkgs.nixlore.dev>
In-Reply-To: <46531@nixpkgs.nixlore.dev>
References: <46531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46531/commits/a0ba13315f24545de1af159f92ac5df91d9daaaa
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 - fetchPypi
 - full meta
 - no need for tests on sphinx theme
---
 .../openstackdocstheme/default.nix            | 31 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/python-modules/openstackdocstheme/default.nix

diff --git a/pkgs/development/python-modules/openstackdocstheme/default.nix b/pkgs/development/python-modules/openstackdocstheme/default.nix
new file mode 100644
index 000000000000..150ee8ac46fa
--- /dev/null
+++ b/pkgs/development/python-modules/openstackdocstheme/default.nix
@@ -0,0 +1,31 @@
+{ stdenv
+, buildPythonPackage
+, fetchPypi
+, pbr
+, dulwich
+, hacking
+, sphinx
+}:
+
+buildPythonPackage rec {
+  version = "1.23.2";
+  pname = "openstackdocstheme";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "2390515687231ad199dfdcda742c677bc080fe6839c04fb22e367427863f114b";
+  };
+
+  checkInputs = [ hacking sphinx ];
+  propagatedBuildInputs = [ pbr dulwich ];
+
+  # hacking version is old
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    homepage = https://docs.openstack.org/openstackdocstheme/latest/;
+    description = "OpenStack Docs Theme";
+    license = licenses.asl20;
+    maintainers = [ maintainers.costrouc ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index add2c14f4eea..2f5f9bdee750 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1712,6 +1712,8 @@ in {
 
   openidc-client = callPackage ../development/python-modules/openidc-client {};
 
+  openstackdocstheme = callPackage ../development/python-modules/openstackdocstheme { };
+
   idna = callPackage ../development/python-modules/idna { };
 
   mahotas = buildPythonPackage rec {
