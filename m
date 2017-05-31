From: "rnhmjoj" <micheleguerinirocco@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] pythonPackages.trezor: move expression to trezor/default.nix
Date: Wed, 31 May 2017 21:06:26 +0000
Message-ID: <26289.patch.93ff334d6d2f@nixpkgs.nixlore.dev>
In-Reply-To: <26289@nixpkgs.nixlore.dev>
References: <26289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26289/commits/93ff334d6d2f6d65b17dfd44f3eb9b66c2383abc
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/trezor.nix    | 26 -------------------
 .../python-modules/trezor/default.nix         | 26 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +-
 3 files changed, 27 insertions(+), 27 deletions(-)
 delete mode 100644 pkgs/development/python-modules/trezor.nix
 create mode 100644 pkgs/development/python-modules/trezor/default.nix

diff --git a/pkgs/development/python-modules/trezor.nix b/pkgs/development/python-modules/trezor.nix
deleted file mode 100644
index 70160dcb0f94..000000000000
--- a/pkgs/development/python-modules/trezor.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{ lib, fetchurl, buildPythonPackage, protobuf3_0, hidapi, ecdsa, mnemonic }:
-
-buildPythonPackage rec {
-  pname = "trezor";
-  version = "0.7.13";
-  name = "${pname}-${version}";
-
-  src = fetchurl {
-    url = "mirror://pypi/t/${pname}/${name}.tar.gz";
-    sha256 = "d05f388bb56b6f61cc727999cc725078575238a0b6172450322bc55c437fefe5";
-  };
-
-  propagatedBuildInputs = [ protobuf3_0 hidapi ];
-
-  buildInputs = [ ecdsa mnemonic ];
-
-  # There are no actual tests: "ImportError: No module named tests"
-  doCheck = false;
-
-  meta = {
-    description = "Python library for communicating with TREZOR Bitcoin Hardware Wallet";
-    homepage = https://github.com/trezor/python-trezor;
-    license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ np ];
-  };
-}
diff --git a/pkgs/development/python-modules/trezor/default.nix b/pkgs/development/python-modules/trezor/default.nix
new file mode 100644
index 000000000000..6fc6622cf3f2
--- /dev/null
+++ b/pkgs/development/python-modules/trezor/default.nix
@@ -0,0 +1,26 @@
+{ lib, fetchPypi, buildPythonPackage, protobuf3_0, hidapi, ecdsa, mnemonic }:
+
+buildPythonPackage rec {
+  name = "${pname}-${version}";
+  pname = "trezor";
+  version = "0.7.13";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "d05f388bb56b6f61cc727999cc725078575238a0b6172450322bc55c437fefe5";
+  };
+
+  propagatedBuildInputs = [ protobuf3_0 hidapi ];
+
+  buildInputs = [ ecdsa mnemonic ];
+
+  # There are no actual tests: "ImportError: No module named tests"
+  doCheck = false;
+
+  meta = {
+    description = "Python library for communicating with TREZOR Bitcoin Hardware Wallet";
+    homepage = https://github.com/trezor/python-trezor;
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ np ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ab3a8a28a979..e77ce42c80cf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -29638,7 +29638,7 @@ EOF
 
   ecpy = callPackage ../development/python-modules/ecpy { };
 
-  trezor = callPackage ../development/python-modules/trezor.nix { };
+  trezor = callPackage ../development/python-modules/trezor { };
 
   semver = buildPythonPackage rec {
     name = "semver-${version}";
