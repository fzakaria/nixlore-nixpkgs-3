From: "Ben Sima" <ben@bsima.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/20] pythonPackages.sshpubkeys: -> 3.1.0
Date: Tue, 13 Nov 2018 21:44:40 +0000
Message-ID: <50328.patch.d0066a830104@nixpkgs.nixlore.dev>
In-Reply-To: <50328@nixpkgs.nixlore.dev>
References: <50328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50328/commits/d0066a83010426a9542af926219d8e9082e20ef0
X-GitHub-Login: bsima
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sshpubkeys/default.nix     | 21 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/development/python-modules/sshpubkeys/default.nix

diff --git a/pkgs/development/python-modules/sshpubkeys/default.nix b/pkgs/development/python-modules/sshpubkeys/default.nix
new file mode 100644
index 000000000000..8db4452235b6
--- /dev/null
+++ b/pkgs/development/python-modules/sshpubkeys/default.nix
@@ -0,0 +1,21 @@
+{ lib
+, fetchPypi
+, buildPythonPackage
+, cryptography
+, ecdsa
+}:
+
+buildPythonPackage rec {
+  pname = "sshpubkeys";
+  version = "3.1.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "b388399caeeccdc145f06fd0d2665eeecc545385c60b55c282a15a022215af80";
+  };
+
+  buildInputs = [ cryptography ecdsa ];
+
+  # For some reason nix can't find the "tests" module.
+  doCheck = false;
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 92f4f56ea8e5..64e3bad2ca79 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -688,6 +688,8 @@ in {
 
   sslib = callPackage ../development/python-modules/sslib { };
 
+  sshpubkeys = callPackage ../development/python-modules/sshpubkeys { };
+
   statistics = callPackage ../development/python-modules/statistics { };
 
   sumo = callPackage ../development/python-modules/sumo { };
