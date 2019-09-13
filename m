From: =?utf-8?q?Fabian_M=C3=B6ller?= <fabianm88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pythonPackages.daemonocle: init at 1.0.1
Date: Fri, 13 Sep 2019 13:35:59 +0000
Message-ID: <68663.patch.1a91aa819471@nixpkgs.nixlore.dev>
In-Reply-To: <68663@nixpkgs.nixlore.dev>
References: <68663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68663/commits/1a91aa819471faf4b36b7e991b247bb395592f20
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/daemonocle/default.nix     | 20 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/development/python-modules/daemonocle/default.nix

diff --git a/pkgs/development/python-modules/daemonocle/default.nix b/pkgs/development/python-modules/daemonocle/default.nix
new file mode 100644
index 000000000000..a5b1e105cb7e
--- /dev/null
+++ b/pkgs/development/python-modules/daemonocle/default.nix
@@ -0,0 +1,20 @@
+{ lib, buildPythonPackage, fetchPypi, click, psutil }:
+
+buildPythonPackage rec {
+  pname = "daemonocle";
+  version = "1.0.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0s5b9llh3975ix60sxcgjiq0wr5sii4as5hqk8m31433bzaliz58";
+  };
+
+  propagatedBuildInputs = [ click psutil ];
+
+  meta = with lib; {
+    homepage = "http://github.com/jnrbsn/daemonocle";
+    description = "A Python library for creating super fancy Unix daemons";
+    license = licenses.mit;
+    maintainers = with maintainers; [ b4dm4n ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 96885a83ebb4..bed6f3de5122 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -489,6 +489,8 @@ in {
 
   curio = callPackage ../development/python-modules/curio { };
 
+  daemonocle = callPackage ../development/python-modules/daemonocle { };
+
   dendropy = callPackage ../development/python-modules/dendropy { };
 
   dependency-injector = callPackage ../development/python-modules/dependency-injector { };
