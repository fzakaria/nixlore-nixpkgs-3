From: "ahiaao" <ahiaao@waifu.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.xdis: Add magics for current python versions
Date: Fri, 29 Nov 2019 23:34:39 +0000
Message-ID: <74706.patch.170a38351688@nixpkgs.nixlore.dev>
In-Reply-To: <74706@nixpkgs.nixlore.dev>
References: <74706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74706/commits/170a383516887693eb65eaeb202e2a6e925637cc
X-GitHub-Login: ahiaao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/xdis/default.nix           |  5 +++
 .../python-modules/xdis/python2717.patch      | 18 +++++++++
 .../python-modules/xdis/python375.patch       | 37 +++++++++++++++++++
 3 files changed, 60 insertions(+)
 create mode 100644 pkgs/development/python-modules/xdis/python2717.patch
 create mode 100644 pkgs/development/python-modules/xdis/python375.patch

diff --git a/pkgs/development/python-modules/xdis/default.nix b/pkgs/development/python-modules/xdis/default.nix
index 5fc7f55d4197..71c5dbff1f15 100644
--- a/pkgs/development/python-modules/xdis/default.nix
+++ b/pkgs/development/python-modules/xdis/default.nix
@@ -15,6 +15,11 @@ buildPythonPackage rec {
     sha256 = "1h4j8hincf49zyd0rvn4bh0ypj8836y8vz3d496ycb9gjzkr6044";
   };
 
+  patches = [
+    ./python375.patch # Add Python 3.7.5 as a 3.7 release. Fixed upstream in version 4.1.1
+    ./python2717.patch # Add Python 2.7.17 as a 2.7 release. Fixed upstream in version 4.1.3
+  ];
+
   checkInputs = [ pytest ];
   propagatedBuildInputs = [ six click ];
 
diff --git a/pkgs/development/python-modules/xdis/python2717.patch b/pkgs/development/python-modules/xdis/python2717.patch
new file mode 100644
index 000000000000..ec125cba127a
--- /dev/null
+++ b/pkgs/development/python-modules/xdis/python2717.patch
@@ -0,0 +1,18 @@
+diff --git a/xdis/magics.py b/xdis/magics.py
+index 05fef85..15365f9 100755
+--- a/xdis/magics.py
++++ b/xdis/magics.py
+@@ -297,10 +297,11 @@ add_canonic_versions("2.6 2.6.6 2.6.7 2.6.8 2.6.9", "2.6a1")
+ add_canonic_versions(
+     "2.7.0 2.7.1 2.7.2 2.7.2 2.7.3 2.7.4 2.7.5 2.7.6 2.7.7 "
+     "2.7.8 2.7.9 2.7.10 2.7.11 2.7.12 2.7.13 2.7.14 2.7.15 "
+-    "2.7.16",
++    "2.7.15candidate1 "
++    "2.7.16 "
++    "2.7.17rc1 2.7.17candidate1 2.7.17",
+     "2.7",
+ )
+-add_canonic_versions("2.7.15candidate1", "2.7")
+ add_canonic_versions("3.0 3.0.0 3.0.1", "3.0a5")
+ add_canonic_versions("3.1 3.1.0 3.1.1 3.1.2 3.1.3 3.1.4 3.1.5", "3.1a0+")
+ add_canonic_versions("3.2 3.2.0 3.2.1 3.2.2 3.2.3 3.2.4 3.2.5 3.2.6", "3.2a2")
diff --git a/pkgs/development/python-modules/xdis/python375.patch b/pkgs/development/python-modules/xdis/python375.patch
new file mode 100644
index 000000000000..c8c59856b18e
--- /dev/null
+++ b/pkgs/development/python-modules/xdis/python375.patch
@@ -0,0 +1,37 @@
+From 7ab97cb1e3833ff8ba0cdefd0bf92966acce6ac8 Mon Sep 17 00:00:00 2001
+From: rocky <rocky@dusytfeet.com>
+Date: Thu, 17 Oct 2019 01:32:06 -0400
+Subject: [PATCH] Add Python 3.7.5 as a 3.7 release
+
+(cherry picked from commit d80eb9e161e0d7c3710ab958fc7aa14e35464293)
+---
+ admin-tools/pyenv-newer-versions | 2 +-
+ xdis/magics.py                   | 2 +-
+ 2 files changed, 2 insertions(+), 2 deletions(-)
+
+diff --git a/admin-tools/pyenv-newer-versions b/admin-tools/pyenv-newer-versions
+index 3efc7e5..b2a3e02 100644
+--- a/admin-tools/pyenv-newer-versions
++++ b/admin-tools/pyenv-newer-versions
+@@ -5,4 +5,4 @@ if [[ $0 == ${BASH_SOURCE[0]} ]] ; then
+     echo "This script should be *sourced* rather than run directly through bash"
+     exit 1
+ fi
+-export PYVERSIONS='3.5.7 3.6.9 3.3.7 2.6.9 2.7.16 3.4.8 3.7.4'
++export PYVERSIONS='3.5.7 3.6.9 3.3.7 2.6.9 2.7.16 3.4.8 3.7.5'
+diff --git a/xdis/magics.py b/xdis/magics.py
+index 41300ab..05fef85 100755
+--- a/xdis/magics.py
++++ b/xdis/magics.py
+@@ -324,7 +324,7 @@ add_canonic_versions("3.5.3pypy", "3.5pypy")
+ add_canonic_versions("3.6.1pypy", "3.6pypy")
+ add_canonic_versions("2.7.8Pyston", "2.7.7Pyston")
+ add_canonic_versions("3.7.0alpha3", "3.7.0alpha3")
+-add_canonic_versions("3.7 3.7.0beta5 3.7.1 3.7.2 3.7.3 3.7.4", "3.7.0")
++add_canonic_versions("3.7 3.7.0beta5 3.7.1 3.7.2 3.7.3 3.7.4 3.7.5", "3.7.0")
+ add_canonic_versions("3.8.0alpha0 3.8.0alpha3 3.8.0a0", "3.8.0a3+")
+ add_canonic_versions("3.8.0 3.8", "3.8.0beta2")
+ 
+-- 
+2.24.0
+
