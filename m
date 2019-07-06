From: "Daiderd Jordan" <daiderd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] pythonPackages.flake8-polyfill: init at 1.0.2
Date: Sat, 06 Jul 2019 18:33:05 +0000
Message-ID: <64393.patch.f276a9a451f4@nixpkgs.nixlore.dev>
In-Reply-To: <64393@nixpkgs.nixlore.dev>
References: <64393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64393/commits/f276a9a451f4f9e6ae1270ee6d98260663514533
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../flake8-polyfill/default.nix               | 20 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/development/python-modules/flake8-polyfill/default.nix

diff --git a/pkgs/development/python-modules/flake8-polyfill/default.nix b/pkgs/development/python-modules/flake8-polyfill/default.nix
new file mode 100644
index 000000000000..d9ae8c5ee4da
--- /dev/null
+++ b/pkgs/development/python-modules/flake8-polyfill/default.nix
@@ -0,0 +1,20 @@
+{ lib, buildPythonPackage, fetchPypi, flake8 }:
+
+buildPythonPackage rec {
+  pname = "flake8-polyfill";
+  version = "1.0.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1nlf1mkqw856vi6782qcglqhaacb23khk9wkcgn55npnjxshhjz4";
+  };
+
+  propagatedBuildInputs = [ flake8 ];
+
+  meta = with lib; {
+    description = "Polyfill package for Flake8 plugins";
+    homepage = https://radon.readthedocs.org/;
+    license = licenses.mit;
+    maintainers = with maintainers; [ lnl7 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2ec132264a99..4f735818a756 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -438,6 +438,8 @@ in {
 
   filemagic = callPackage ../development/python-modules/filemagic { };
 
+  flake8-polyfill = callPackage ../development/python-modules/flake8-polyfill { };
+
   fuse = callPackage ../development/python-modules/fuse-python {
     inherit (pkgs) fuse pkgconfig;
   };
