From: "Yuri Aisaka" <yuri.aisaka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] move from development/python-modules to development/tools/analysis
Date: Mon, 20 Nov 2017 22:58:30 +0000
Message-ID: <31879.patch.26715fe75a46@nixpkgs.nixlore.dev>
In-Reply-To: <31879@nixpkgs.nixlore.dev>
References: <31879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31879/commits/26715fe75a46527fecb8e0073c465609c50404aa
X-GitHub-Login: yuriaisaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/autoflake/default.nix      | 24 -------------------
 .../tools/analysis/autoflake/default.nix      | 24 +++++++++++++++++++
 2 files changed, 24 insertions(+), 24 deletions(-)
 delete mode 100644 pkgs/development/python-modules/autoflake/default.nix
 create mode 100644 pkgs/development/tools/analysis/autoflake/default.nix

diff --git a/pkgs/development/python-modules/autoflake/default.nix b/pkgs/development/python-modules/autoflake/default.nix
deleted file mode 100644
index 9522b1cf6b74..000000000000
--- a/pkgs/development/python-modules/autoflake/default.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{ stdenv, python3Packages }:
-
-with python3Packages;
-buildPythonApplication rec {
-  pname = "autoflake";
-  version = "1.0";
-  name = "${pname}-${version}";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "12k4v8w7awqp83j727y0iwcbjqj3ccvbai7c9m0wgbmq5xkvav8a";
-  };
-
-  propagatedBuildInputs = [ pyflakes ];
-
-  doCheck = true;
-
-  meta = with stdenv.lib; {
-    homepage = https://github.com/myint/autoflake;
-    description = "A simple program which removes unused imports and unused variables as reported by pyflakes";
-    license = licenses.mit;
-    maintainers = with maintainers; [ yuriaisaka ];
-  };
-}
diff --git a/pkgs/development/tools/analysis/autoflake/default.nix b/pkgs/development/tools/analysis/autoflake/default.nix
new file mode 100644
index 000000000000..9522b1cf6b74
--- /dev/null
+++ b/pkgs/development/tools/analysis/autoflake/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, python3Packages }:
+
+with python3Packages;
+buildPythonApplication rec {
+  pname = "autoflake";
+  version = "1.0";
+  name = "${pname}-${version}";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "12k4v8w7awqp83j727y0iwcbjqj3ccvbai7c9m0wgbmq5xkvav8a";
+  };
+
+  propagatedBuildInputs = [ pyflakes ];
+
+  doCheck = true;
+
+  meta = with stdenv.lib; {
+    homepage = https://github.com/myint/autoflake;
+    description = "A simple program which removes unused imports and unused variables as reported by pyflakes";
+    license = licenses.mit;
+    maintainers = with maintainers; [ yuriaisaka ];
+  };
+}
