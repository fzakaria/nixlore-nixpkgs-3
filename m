From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/37] pythonPackages.debtcollector: init at 1.20.0
Date: Tue, 11 Sep 2018 17:07:54 +0000
Message-ID: <46531.patch.79ee6610ce40@nixpkgs.nixlore.dev>
In-Reply-To: <46531@nixpkgs.nixlore.dev>
References: <46531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46531/commits/79ee6610ce40efecdd553e040679456e2dc92b00
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 - all tests pass
 - fetchPypi
 - full meta
---
 .../python-modules/debtcollector/default.nix  | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/debtcollector/default.nix

diff --git a/pkgs/development/python-modules/debtcollector/default.nix b/pkgs/development/python-modules/debtcollector/default.nix
new file mode 100644
index 000000000000..2e479b37c747
--- /dev/null
+++ b/pkgs/development/python-modules/debtcollector/default.nix
@@ -0,0 +1,43 @@
+{ stdenv
+, buildPythonPackage
+, fetchPypi
+, pbr
+, six
+, wrapt
+, funcsigs
+, hacking
+, coverage
+, subunit
+, sphinx
+, openstackdocstheme
+, stestr
+, testtools
+, fixtures
+, doc8
+, reno
+}:
+
+buildPythonPackage rec {
+  version = "1.20.0";
+  pname = "debtcollector";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "f48639881e0dd492e3576fd714e2a4e422492bb586b9f90affe0f093d7a09ac8";
+  };
+
+  checkInputs = [ hacking coverage subunit sphinx openstackdocstheme stestr testtools fixtures doc8 reno ];
+  propagatedBuildInputs = [ pbr six wrapt funcsigs ];
+
+  # relax hacking dependency contstraint
+  patchPhase = ''
+    sed -i 's/hacking<0.11,>=0.10.0/hacking>0.10.0/' test-requirements.txt
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = https://docs.openstack.org/debtcollector/latest;
+    description = "A collection of Python deprecation patterns and strategies that help you collect your technical debt in a non-destructive manner";
+    license = licenses.asl20;
+    maintainers = [ maintainers.costrouc ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b91d05ea1198..34779e6ec7a2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1231,6 +1231,8 @@ in {
 
   debian = callPackage ../development/python-modules/debian {};
 
+  debtcollector = callPackage ../development/python-modules/debtcollector { };
+
   defusedxml = callPackage ../development/python-modules/defusedxml {};
 
   dugong = callPackage ../development/python-modules/dugong {};
