From: "Aneesh Agrawal" <aneeshusa@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] klaus: make available as a python package
Date: Thu, 14 Jun 2018 05:49:11 +0000
Message-ID: <41968.patch.4bba2bd98e8a@nixpkgs.nixlore.dev>
In-Reply-To: <41968@nixpkgs.nixlore.dev>
References: <41968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41968/commits/4bba2bd98e8a8c5172c45f508df95242b9c6da86
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes it usable via WSGI.
---
 .../python-modules/klaus/default.nix          | 40 +++++++++++++++++++
 pkgs/servers/web-apps/klaus/default.nix       | 40 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 pkgs/top-level/python-packages.nix            |  2 +
 4 files changed, 43 insertions(+), 41 deletions(-)
 create mode 100644 pkgs/development/python-modules/klaus/default.nix
 delete mode 100644 pkgs/servers/web-apps/klaus/default.nix

diff --git a/pkgs/development/python-modules/klaus/default.nix b/pkgs/development/python-modules/klaus/default.nix
new file mode 100644
index 000000000000..0740cfa84bb7
--- /dev/null
+++ b/pkgs/development/python-modules/klaus/default.nix
@@ -0,0 +1,40 @@
+{ lib, python, fetchFromGitHub }:
+
+python.pkgs.buildPythonPackage rec {
+  pname = "klaus";
+  version = "1.2.2";
+
+  src = fetchFromGitHub {
+    owner = "jonashaag";
+    repo = pname;
+    rev = version;
+    sha256 = "0hkl1ycyd5ccijmknr3yfp3ga43y01m7390xnibqqgaisfvcm9wp";
+  };
+
+  prePatch = ''
+    substituteInPlace runtests.sh \
+      --replace "mkdir -p \$builddir" "mkdir -p \$builddir && pwd"
+  '';
+
+  propagatedBuildInputs = with python.pkgs; [
+    six flask pygments dulwich httpauth humanize
+  ];
+
+  checkInputs = with python.pkgs; [
+    pytest requests python-ctags3
+  ] ++ lib.optional (!isPy3k) mock;
+
+  checkPhase = ''
+    ./runtests.sh
+  '';
+
+  # Needs to set up some git repos
+  doCheck = false;
+
+  meta = with lib; {
+    description = "The first Git web viewer that Just Works";
+    homepage    = https://github.com/jonashaag/klaus;
+    license     = licenses.isc;
+    maintainers = with maintainers; [ ];
+  };
+}
diff --git a/pkgs/servers/web-apps/klaus/default.nix b/pkgs/servers/web-apps/klaus/default.nix
deleted file mode 100644
index 81d1e57e7a04..000000000000
--- a/pkgs/servers/web-apps/klaus/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{ lib, python, fetchFromGitHub }:
-
-python.pkgs.buildPythonApplication rec {
-  pname = "klaus";
-  version = "1.2.2";
-
-  src = fetchFromGitHub {
-    owner = "jonashaag";
-    repo = pname;
-    rev = version;
-    sha256 = "0hkl1ycyd5ccijmknr3yfp3ga43y01m7390xnibqqgaisfvcm9wp";
-  };
-
-  prePatch = ''
-    substituteInPlace runtests.sh \
-      --replace "mkdir -p \$builddir" "mkdir -p \$builddir && pwd"
-  '';
-
-  propagatedBuildInputs = with python.pkgs; [
-    six flask pygments dulwich httpauth humanize
-  ];
-
-  checkInputs = with python.pkgs; [
-    pytest requests python-ctags3
-  ] ++ lib.optional (!isPy3k) mock;
-
-  checkPhase = ''
-    ./runtests.sh
-  '';
-
-  # Needs to set up some git repos
-  doCheck = false;
-
-  meta = with lib; {
-    description = "The first Git web viewer that Just Works";
-    homepage    = https://github.com/jonashaag/klaus;
-    license     = licenses.isc;
-    maintainers = with maintainers; [ ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dcfc3646bcc6..cf5f480ec3a6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1339,7 +1339,7 @@ with pkgs;
 
   kisslicer = callPackage ../tools/misc/kisslicer { };
 
-  klaus = callPackage ../servers/web-apps/klaus { };
+  klaus = with pythonPackages; toPythonApplication klaus;
 
   lcdproc = callPackage ../servers/monitoring/lcdproc { };
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9f0a0f45b12d..a3a80f998f7a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6929,6 +6929,8 @@ in {
 
   kiwisolver = callPackage ../development/python-modules/kiwisolver { };
 
+  klaus = callPackage ../development/python-modules/klaus {};
+
   klein = callPackage ../development/python-modules/klein { };
 
   koji = callPackage ../development/python-modules/koji { };
