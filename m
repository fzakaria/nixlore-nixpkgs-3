From: "Daniel Vianna" <dmlvianna@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add pythonPackages.infix
Date: Thu, 13 Jun 2019 11:00:30 +0000
Message-ID: <63075.patch.2d4c71b902f2@nixpkgs.nixlore.dev>
In-Reply-To: <63075@nixpkgs.nixlore.dev>
References: <63075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63075/commits/2d4c71b902f2c8b903e6c435569365f5ff69c01c
X-GitHub-Login: pasunboneleve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/infix/default.nix          | 24 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/python-modules/infix/default.nix

diff --git a/pkgs/development/python-modules/infix/default.nix b/pkgs/development/python-modules/infix/default.nix
new file mode 100644
index 000000000000..3e7307e32518
--- /dev/null
+++ b/pkgs/development/python-modules/infix/default.nix
@@ -0,0 +1,24 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+}:
+
+buildPythonPackage rec {
+  pname = "infix";
+  version = "1.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "a1bfdcf875bc072f41e426d0673f2e3017750743bb90cc725fffb292eb09648c";
+  };
+
+  doCheck = true;
+
+  meta = with lib; {
+    homepage = "https://github.com/borntyping/python-infix";
+    description = "A decorator that allows functions to be used as infix functions";
+    license = licenses.mit;
+    maintainers = with maintainers; [ dmvianna ];
+  };
+}
+
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b9e3f6c93934..8b73322f72a7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -500,6 +500,8 @@ in {
 
   imutils = callPackage ../development/python-modules/imutils { };
 
+  infix = callPackage ../development/python-modules/infix { };
+
   inotify-simple = callPackage ../development/python-modules/inotify-simple { };
 
   intake = callPackage ../development/python-modules/intake { };
