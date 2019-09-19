From: "Edmund Wu" <fangkazuto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.asyncpg: use local patch
Date: Thu, 19 Sep 2019 01:07:07 +0000
Message-ID: <69066.patch.a73c0ac93a81@nixpkgs.nixlore.dev>
In-Reply-To: <69066@nixpkgs.nixlore.dev>
References: <69066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69066/commits/a73c0ac93a81e74b8976adf717db78e636d1c3d7
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/asyncpg/default.nix        |  5 +--
 .../python-modules/asyncpg/flake8.patch       | 37 +++++++++++++++++++
 2 files changed, 38 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/development/python-modules/asyncpg/flake8.patch

diff --git a/pkgs/development/python-modules/asyncpg/default.nix b/pkgs/development/python-modules/asyncpg/default.nix
index a71ffd853675..097f876bee10 100644
--- a/pkgs/development/python-modules/asyncpg/default.nix
+++ b/pkgs/development/python-modules/asyncpg/default.nix
@@ -12,10 +12,7 @@ buildPythonPackage rec {
   };
 
   patches = [
-    (fetchpatch {
-      url = "https://github.com/MagicStack/asyncpg/commit/aaeb7076e5acb045880b46155014c0640624797e.patch";
-      sha256 = "0r6g6pvb39vzci8g67mv9rlrvavqvfz6vlv8988wv53bpz1mss3p";
-    })
+    ./flake8.patch
   ];
 
   checkInputs = [
diff --git a/pkgs/development/python-modules/asyncpg/flake8.patch b/pkgs/development/python-modules/asyncpg/flake8.patch
new file mode 100644
index 000000000000..9dc6f8756eeb
--- /dev/null
+++ b/pkgs/development/python-modules/asyncpg/flake8.patch
@@ -0,0 +1,37 @@
+From aaeb7076e5acb045880b46155014c0640624797e Mon Sep 17 00:00:00 2001
+From: =?UTF-8?q?Robert=20Sch=C3=BCtz?=
+ <robert.schuetz@stud.uni-heidelberg.de>
+Date: Tue, 22 Jan 2019 08:25:33 +0100
+Subject: [PATCH] Check for .flake8 after importing flake8
+
+This way, tests won't fail if both the flake8 module and the .flake8 file are missing.
+---
+ tests/test__sourcecode.py | 10 +++++-----
+ 1 file changed, 5 insertions(+), 5 deletions(-)
+
+diff --git a/tests/test__sourcecode.py b/tests/test__sourcecode.py
+index e3dc08c..28ffdea 100644
+--- a/tests/test__sourcecode.py
++++ b/tests/test__sourcecode.py
+@@ -17,16 +17,16 @@ def find_root():
+ class TestFlake8(unittest.TestCase):
+ 
+     def test_flake8(self):
+-        root_path = find_root()
+-        config_path = os.path.join(root_path, '.flake8')
+-        if not os.path.exists(config_path):
+-            raise RuntimeError('could not locate .flake8 file')
+-
+         try:
+             import flake8  # NoQA
+         except ImportError:
+             raise unittest.SkipTest('flake8 module is missing')
+ 
++        root_path = find_root()
++        config_path = os.path.join(root_path, '.flake8')
++        if not os.path.exists(config_path):
++            raise RuntimeError('could not locate .flake8 file')
++
+         try:
+             subprocess.run(
+                 [sys.executable, '-m', 'flake8', '--config', config_path],
