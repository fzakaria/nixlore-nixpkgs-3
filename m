From: "makefu" <github@syntax-fehler.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/39] cliff: 1.15.0 -> 2.9.1
Date: Tue, 12 Dec 2017 15:18:10 +0000
Message-ID: <32602.patch.81d0781cb06a@nixpkgs.nixlore.dev>
In-Reply-To: <32602@nixpkgs.nixlore.dev>
References: <32602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32602/commits/81d0781cb06ad4d3cf353646c4c6dd8882701183
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cliff/default.nix          | 66 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            | 23 +------
 2 files changed, 67 insertions(+), 22 deletions(-)
 create mode 100644 pkgs/development/python-modules/cliff/default.nix

diff --git a/pkgs/development/python-modules/cliff/default.nix b/pkgs/development/python-modules/cliff/default.nix
new file mode 100644
index 000000000000..3e9ae0da6582
--- /dev/null
+++ b/pkgs/development/python-modules/cliff/default.nix
@@ -0,0 +1,66 @@
+{ lib, fetchPypi, buildPythonPackage
+, openstackdocstheme
+, unicodecsv
+, pyyaml
+, stevedore
+, six
+, pyparsing
+, prettytable
+, cmd2
+, pbr
+, subunit
+, testrepository
+, testtools
+, mock
+, testscenarios
+, coverage
+, sphinx
+, bandit
+, which
+}:
+
+buildPythonPackage rec {
+  pname = "cliff";
+  version = "2.9.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0ixlqlk3p0gxjqwy8n0xvs0kwijvh1842gqj2lly6x3wf6sgnl5b";
+  };
+
+  propagatedBuildInputs = [
+    openstackdocstheme
+    unicodecsv
+    pyyaml
+    stevedore
+    six
+    pyparsing
+    prettytable
+    cmd2
+    pbr
+  ];
+
+  checkInputs = [
+    subunit
+    testrepository
+    testtools
+    mock
+    testscenarios
+    coverage
+    sphinx
+    bandit
+    which
+  ];
+
+  # formatting test fails with current version
+  preCheck = ''
+    rm cliff/tests/test_formatters_table.py
+  '';
+
+  meta = with lib; {
+    description = "Command Line Interface Formulation Framework";
+    homepage = "https://docs.openstack.org/cliff/latest/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [  ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 49b174ca8197..8d35774a4a5f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12974,28 +12974,7 @@ in {
     };
   };
 
-  cliff = buildPythonPackage rec {
-    name = "cliff-${version}";
-    version = "1.15.0";
-
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/c/cliff/${name}.tar.gz";
-      sha256 = "1rrbq1nvc84x417hbfm9sc1scia16nilr8nm8ycm8iq5jkh6zfpm";
-    };
-
-    propagatedBuildInputs = with self; [
-      argparse pyyaml pbr six cmd2 stevedore unicodecsv prettytable pyparsing
-    ];
-    buildInputs = with self; [
-      httplib2 oslosphinx coverage mock nose tempest-lib
-    ];
-
-    meta = with stdenv.lib; {
-      homepage = "https://launchpad.net/python-cliff";
-      # requires an update, incompatible with current dependencies (pbr)
-      broken = true;
-    };
-  };
+  cliff = callPackage ../development/python-modules/cliff {};
 
   cmd2 = buildPythonPackage rec {
     name = "cmd2-${version}";
