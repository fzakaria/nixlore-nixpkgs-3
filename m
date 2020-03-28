From: "Edmund Wu" <fangkazuto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.jupyter_core: fix search path
Date: Sat, 28 Mar 2020 20:18:05 +0000
Message-ID: <83619.patch.6ae6ec5f6247@nixpkgs.nixlore.dev>
In-Reply-To: <83619@nixpkgs.nixlore.dev>
References: <83619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83619/commits/6ae6ec5f6247f36ccbc26bc1d9454b9106dc3d8a
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jupyter_core/default.nix         |  5 ++++-
 .../jupyter_core/fix-search-path.patch              | 13 +++++++++++++
 2 files changed, 17 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/jupyter_core/fix-search-path.patch

diff --git a/pkgs/development/python-modules/jupyter_core/default.nix b/pkgs/development/python-modules/jupyter_core/default.nix
index fe40a3f09c48..2d062e8d9608 100644
--- a/pkgs/development/python-modules/jupyter_core/default.nix
+++ b/pkgs/development/python-modules/jupyter_core/default.nix
@@ -21,7 +21,10 @@ buildPythonPackage rec {
   checkInputs = [ pytest mock glibcLocales nose ];
   propagatedBuildInputs = [ ipython traitlets ];
 
-  patches = [ ./tests_respect_pythonpath.patch ];
+  patches = [
+    ./fix-search-path.patch
+    ./tests_respect_pythonpath.patch
+  ];
 
   checkPhase = ''
     HOME=$TMPDIR LC_ALL=en_US.utf8 py.test
diff --git a/pkgs/development/python-modules/jupyter_core/fix-search-path.patch b/pkgs/development/python-modules/jupyter_core/fix-search-path.patch
new file mode 100644
index 000000000000..a5a9a0c98360
--- /dev/null
+++ b/pkgs/development/python-modules/jupyter_core/fix-search-path.patch
@@ -0,0 +1,13 @@
+diff --git a/jupyter_core/command.py b/jupyter_core/command.py
+index b9c60d2..d30e2fd 100644
+--- a/jupyter_core/command.py
++++ b/jupyter_core/command.py
+@@ -166,7 +166,7 @@ def _path_with_self():
+     else:
+         path_list.append(bindir)
+ 
+-    scripts = [sys.argv[0]]
++    scripts = [sys.argv[0],sys.executable]
+     if os.path.islink(scripts[0]):
+         # include realpath, if `jupyter` is a symlink
+         scripts.append(os.path.realpath(scripts[0]))
