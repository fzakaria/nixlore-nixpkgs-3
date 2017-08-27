From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/27] python.pkgs.portend: init at 2.1.2
Date: Sun, 27 Aug 2017 16:09:47 +0000
Message-ID: <28615.patch.0febced6e087@nixpkgs.nixlore.dev>
In-Reply-To: <28615@nixpkgs.nixlore.dev>
References: <28615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28615/commits/0febced6e08716e797257531be731a1d567249a9
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/portend/default.nix        | 23 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/python-modules/portend/default.nix

diff --git a/pkgs/development/python-modules/portend/default.nix b/pkgs/development/python-modules/portend/default.nix
new file mode 100644
index 000000000000..9092185a40f2
--- /dev/null
+++ b/pkgs/development/python-modules/portend/default.nix
@@ -0,0 +1,23 @@
+{ stdenv, buildPythonPackage, fetchPypi
+, pytest, pytest-sugar, pytest-warnings, setuptools_scm
+, tempora }:
+
+buildPythonPackage rec {
+  name = "${pname}-${version}";
+  pname = "portend";
+  version = "2.1.2";
+
+  buildInputs = [ pytest pytest-sugar pytest-warnings setuptools_scm ];
+  propagatedBuildInputs = [ tempora ];
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0dx8b1rn64ymx5s4mdzlw5hz59qi167z7nny36dl75ghlldn41w4";
+  };
+
+  meta = with stdenv.lib; {
+    description = "Monitor TCP ports for bound or unbound states";
+    homepage = https://github.com/jaraco/portend;
+    license = lib.licenses.bsd3;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e6c9a01cecd2..126948077ace 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16659,6 +16659,8 @@ in {
     };
   };
 
+  portend = callPackage ../development/python-modules/portend { };
+
   powerline = callPackage ../development/python-modules/powerline { };
 
   pox = buildPythonPackage rec {
