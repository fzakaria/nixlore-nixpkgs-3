From: "Tom Hunger" <tehunger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mypy-lang: 0.4.5 -> 0.501 and rename to mypy
Date: Mon, 06 Mar 2017 20:35:17 +0000
Message-ID: <23565.patch.1a8a1941867a@nixpkgs.nixlore.dev>
In-Reply-To: <23565@nixpkgs.nixlore.dev>
References: <23565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23565/commits/1a8a1941867a10be826ec5039d0d7e1dcb2a06b4
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/mypy-lang/default.nix | 23 --------------------
 pkgs/development/tools/mypy/default.nix      | 22 +++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 +-
 3 files changed, 23 insertions(+), 24 deletions(-)
 delete mode 100644 pkgs/development/tools/mypy-lang/default.nix
 create mode 100644 pkgs/development/tools/mypy/default.nix

diff --git a/pkgs/development/tools/mypy-lang/default.nix b/pkgs/development/tools/mypy-lang/default.nix
deleted file mode 100644
index 6831c7f2b56c..000000000000
--- a/pkgs/development/tools/mypy-lang/default.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{ stdenv, fetchurl, python35Packages }:
-
-python35Packages.buildPythonApplication rec {
-  name = "mypy-lang-${version}";
-  version = "0.4.5";
-
-  # Tests not included in pip package.
-  doCheck = false;
-
-  src = fetchurl {
-    url = "mirror://pypi/m/mypy-lang/${name}.tar.gz";
-    sha256 = "0x1n6r5in57zv4s75r22smpqxrz7xxp84fnrhkwzbpjnafa3y81f";
-  };
-
-  propagatedBuildInputs = with python35Packages; [ lxml ];
-
-  meta = with stdenv.lib; {
-    description = "Optional static typing for Python";
-    homepage    = "http://www.mypy-lang.org";
-    license     = licenses.mit;
-    maintainers = with maintainers; [ martingms ];
-  };
-}
diff --git a/pkgs/development/tools/mypy/default.nix b/pkgs/development/tools/mypy/default.nix
new file mode 100644
index 000000000000..eb6e50840a5b
--- /dev/null
+++ b/pkgs/development/tools/mypy/default.nix
@@ -0,0 +1,22 @@
+{ stdenv, fetchurl, python35Packages }:
+python35Packages.buildPythonApplication rec {
+  name = "mypy-${version}";
+  version = "0.501";
+
+  # Tests not included in pip package.
+  doCheck = false;
+
+  src = fetchurl {
+    url = "mirror://pypi/m/mypy/${name}.tar.gz";
+    sha256 = "164g3dq2vzxa53n9lgvmbapg41qiwcxk1w9mvzmnqksvql5vm60h";
+  };
+
+  propagatedBuildInputs = with python35Packages; [ lxml typed-ast ];
+
+  meta = with stdenv.lib; {
+    description = "Optional static typing for Python";
+    homepage    = "http://www.mypy-lang.org";
+    license     = licenses.mit;
+    maintainers = with maintainers; [ martingms ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 78fd1a78662c..a3cf74d50144 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6909,7 +6909,7 @@ with pkgs;
 
   grabserial = callPackage ../development/tools/grabserial { };
 
-  mypy-lang = callPackage ../development/tools/mypy-lang { };
+  mypy = callPackage ../development/tools/mypy { };
 
 
   ### DEVELOPMENT / LIBRARIES
