From: "Jaka Hudoklin" <jaka@x-truder.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] peepdf: init at 0.4.2
Date: Mon, 23 Sep 2019 20:46:58 +0000
Message-ID: <69324.patch.0bd80daf4709@nixpkgs.nixlore.dev>
In-Reply-To: <69324@nixpkgs.nixlore.dev>
References: <69324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69324/commits/0bd80daf47092cf0f40bdaf9d9b114d5e4f8865b
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/peepdf/default.nix | 34 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/tools/security/peepdf/default.nix

diff --git a/pkgs/tools/security/peepdf/default.nix b/pkgs/tools/security/peepdf/default.nix
new file mode 100644
index 000000000000..3a6e899b2aec
--- /dev/null
+++ b/pkgs/tools/security/peepdf/default.nix
@@ -0,0 +1,34 @@
+{ lib, python3Packages }:
+
+with lib;
+
+let
+  pythonaes = python3Packages.buildPythonPackage rec {
+    pname = "pythonaes";
+    version = "1.0";
+    src = python3Packages.fetchPypi {
+      inherit pname version;
+      sha256 = "0rwzmwdfslzkabvsxgcg630x27favh1pdwc3dyhcpf006p033pbi";
+    };
+  };
+in python3Packages.buildPythonApplication rec {
+  pname = "peepdf";
+  version = "0.4.2";
+
+  src = python3Packages.fetchPypi {
+    inherit pname version;
+    sha256 = "1sblv9dsfvh773qmjpxpzlcxibms6kq2x0rkyh55q8njxh16v1kx";
+  };
+
+  postPatch = "sed -i 's/==/>=/' setup.py";
+
+  propagatedBuildInputs =
+    with python3Packages; [ jsbeautifier colorama future pillow pythonaes ];
+
+  meta = {
+    description = "Powerful Python tool to analyze PDF documents ";
+    homepage = https://eternal-todo.com/tools/peepdf-pdf-analysis-tool;
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ offline ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4b95d340af84..346e0e0ffacc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5441,6 +5441,8 @@ in
 
   peco = callPackage ../tools/text/peco { };
 
+  peepdf = callPackage ../tools/security/peepdf { };
+
   pg_top = callPackage ../tools/misc/pg_top { };
 
   pgcenter = callPackage ../tools/misc/pgcenter { };
