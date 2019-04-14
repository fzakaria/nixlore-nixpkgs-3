From: "Tom Hunger" <tehunger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] pythonPackages.scs: init at 2.1.0
Date: Sun, 14 Apr 2019 20:23:39 +0000
Message-ID: <59518.patch.1e2d4bd07637@nixpkgs.nixlore.dev>
In-Reply-To: <59518@nixpkgs.nixlore.dev>
References: <59518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59518/commits/1e2d4bd07637e9f1f4c533289f7e3d044e2318da
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/scs/default.nix            | 23 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/python-modules/scs/default.nix

diff --git a/pkgs/development/python-modules/scs/default.nix b/pkgs/development/python-modules/scs/default.nix
new file mode 100644
index 000000000000..5c3267df6141
--- /dev/null
+++ b/pkgs/development/python-modules/scs/default.nix
@@ -0,0 +1,23 @@
+{ buildPythonPackage, fetchPypi, lib, numpy, scipy }:
+
+buildPythonPackage rec {
+  pname = "scs";
+  version = "2.1.0";
+
+  propagatedBuildInputs = [
+    numpy
+    scipy
+  ];
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1m45366lfkv71mhdmr10ch7wgn16n79rg75jxqizqcgg6r5s6rqx";
+  };
+
+  meta = {
+    description = "scs: splitting conic solver";
+    homepage = https://github.com/cvxgrp/scs;
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.teh ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3f6e1cb0662b..441241c1be6e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1218,6 +1218,8 @@ in {
 
   sslib = callPackage ../development/python-modules/sslib { };
 
+  scs = callPackage ../development/python-modules/scs { };
+
   statistics = callPackage ../development/python-modules/statistics { };
 
   stm32loader = callPackage ../development/python-modules/stm32loader { };
