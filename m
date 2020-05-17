From: "Brian Leung" <leungbk@mailfence.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.ptvsd: init at 4.3.2
Date: Sun, 17 May 2020 03:01:31 +0000
Message-ID: <88005.patch.800cbee8aa89@nixpkgs.nixlore.dev>
In-Reply-To: <88005@nixpkgs.nixlore.dev>
References: <88005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88005/commits/800cbee8aa8914ad80608577178de4fd6d595d33
X-GitHub-Login: leungbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ptvsd/default.nix          | 22 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/development/python-modules/ptvsd/default.nix

diff --git a/pkgs/development/python-modules/ptvsd/default.nix b/pkgs/development/python-modules/ptvsd/default.nix
new file mode 100644
index 000000000000..7b446b84c00e
--- /dev/null
+++ b/pkgs/development/python-modules/ptvsd/default.nix
@@ -0,0 +1,22 @@
+{ stdenv, buildPythonPackage, fetchPypi, pytest }:
+
+buildPythonPackage rec {
+  pname = "ptvsd";
+  version = "4.3.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    extension = "zip";
+    sha256 = "3b05c06018fdbce5943c50fb0baac695b5c11326f9e21a5266c854306bda28ab";
+  };
+
+  # no tests in the wheel or the zip
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    homepage = "https://github.com/Microsoft/ptvsd/";
+    description = "An implementation of the Debug Adapter Protocol for Python";
+    license = licenses.mit;
+    maintainers = with maintainers; [ leungbk ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 76e57bd79fbb..e8969472fc61 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5022,6 +5022,8 @@ in {
 
   prox-tv = callPackage ../development/python-modules/prox-tv { };
 
+  ptvsd = callPackage ../development/python-modules/ptvsd { };
+
   pvlib = callPackage ../development/python-modules/pvlib { };
 
   pybase64 = callPackage ../development/python-modules/pybase64 { };
