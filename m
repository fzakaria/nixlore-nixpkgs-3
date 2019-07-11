From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pythonPackages.cliff: init at 2.15.0
Date: Thu, 11 Jul 2019 19:10:35 +0000
Message-ID: <64642.patch.cc76c2729ca6@nixpkgs.nixlore.dev>
In-Reply-To: <64642@nixpkgs.nixlore.dev>
References: <64642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64642/commits/cc76c2729ca6777915426436ab86c28d2e37c9b4
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cliff/default.nix          | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/cliff/default.nix

diff --git a/pkgs/development/python-modules/cliff/default.nix b/pkgs/development/python-modules/cliff/default.nix
new file mode 100644
index 000000000000..3ba442d0d869
--- /dev/null
+++ b/pkgs/development/python-modules/cliff/default.nix
@@ -0,0 +1,45 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pbr
+, prettytable
+, pyparsing
+, six
+, stevedore
+, pyyaml
+, unicodecsv
+, cmd2
+}:
+
+buildPythonPackage rec {
+  pname = "cliff";
+  version = "2.15.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "fe044273539250a99a5b9915843902e40e4e9b32ac5698c1fae89e31200d649f";
+  };
+
+  propagatedBuildInputs = [
+    pbr
+    prettytable
+    pyparsing
+    six
+    stevedore
+    pyyaml
+    cmd2
+    unicodecsv
+  ];
+
+  # test dependencies are complex
+  # and would require about 20 packages
+  # to be added
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Command Line Interface Formulation Framework";
+    homepage = https://docs.openstack.org/cliff/latest/;
+    license = licenses.asl20;
+    maintainers = [ maintainers.costrouc ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index baa5f318cc45..35b98cbbd88b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -331,6 +331,8 @@ in {
 
   clikit = callPackage ../development/python-modules/clikit { };
 
+  cliff = callPackage ../development/python-modules/cliff { };
+
   clustershell = callPackage ../development/python-modules/clustershell { };
 
   cozy = callPackage ../development/python-modules/cozy { };
