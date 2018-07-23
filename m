From: "Andre Ryser" <andre.ryser@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python-cracklib: init at 2.9.3
Date: Mon, 23 Jul 2018 18:46:51 +0000
Message-ID: <44022.patch.390d2bc0d15b@nixpkgs.nixlore.dev>
In-Reply-To: <44022@nixpkgs.nixlore.dev>
References: <44022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44022/commits/390d2bc0d15bab07b69fe35b06eeb223141f6885
X-GitHub-Login: trizinix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  5 ++++
 .../python-modules/cracklib/default.nix       | 24 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++++
 3 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/python-modules/cracklib/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 5abce1fcfe94..815ccb39261a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4018,6 +4018,11 @@
     github = "hmuehlhans";
     name = "Hubert Mühlhans";
   };
+  trizinix = {
+    email = "trizinix@gmail.com";
+    github = "trizinix";
+    name = "Trizinix";
+  };
   troydm = {
     email = "d.geurkov@gmail.com";
     github = "troydm";
diff --git a/pkgs/development/python-modules/cracklib/default.nix b/pkgs/development/python-modules/cracklib/default.nix
new file mode 100644
index 000000000000..0fa081f7f68b
--- /dev/null
+++ b/pkgs/development/python-modules/cracklib/default.nix
@@ -0,0 +1,24 @@
+{ lib, buildPythonPackage, fetchPypi, cracklib }:
+
+buildPythonPackage rec {
+  pname = "cracklib";
+  version = "2.9.3";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "15ivsi7plmhyzgcyblqxsli42iyg0finhnf94dq3699vj10076b9";
+  };
+
+  # pypi archive doesn't contain the dictionary necessary to run tests
+  doCheck = false;
+
+  buildInputs = [ cracklib ];
+
+  meta = {
+    homepage = https://sourceforge.net/projects/cracklib/;
+    description = "A CPython extension module wrapping the libcrack library";
+    license = lib.licenses.lgpl3;
+    maintainers = with lib.maintainers; [ trizinix ];
+  };
+}
+
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 789a9076772b..f169ec118b9c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -238,6 +238,10 @@ in {
 
   clustershell = callPackage ../development/python-modules/clustershell { };
 
+  cracklib = callPackage ../development/python-modules/cracklib {
+    cracklib = pkgs.cracklib;
+  };
+
   dendropy = callPackage ../development/python-modules/dendropy { };
 
   dbf = callPackage ../development/python-modules/dbf { };
