From: "Sam Parkinson" <sam@sam.today>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] werkzerg: patch reloader to find nix wrapped python scripts
Date: Wed, 27 Dec 2017 00:30:55 +0000
Message-ID: <33094.patch.0337355ef812@nixpkgs.nixlore.dev>
In-Reply-To: <33094@nixpkgs.nixlore.dev>
References: <33094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33094/commits/0337355ef8125423635e69817cb6bfe2d743d77e
X-GitHub-Login: samdroid-apps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #33093
---
 ...-wrapped-path-when-reloading-scripts.patch | 35 +++++++++++++++++++
 .../python-modules/werkzeug/default.nix       |  1 +
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/werkzeug/0001-Check-wrapped-path-when-reloading-scripts.patch

diff --git a/pkgs/development/python-modules/werkzeug/0001-Check-wrapped-path-when-reloading-scripts.patch b/pkgs/development/python-modules/werkzeug/0001-Check-wrapped-path-when-reloading-scripts.patch
new file mode 100644
index 000000000000..c825ab93c016
--- /dev/null
+++ b/pkgs/development/python-modules/werkzeug/0001-Check-wrapped-path-when-reloading-scripts.patch
@@ -0,0 +1,35 @@
+From ed50577064391a247e03082dcebf5ba118020bd6 Mon Sep 17 00:00:00 2001
+From: Sam Parkinson <sam@sam.today>
+Date: Wed, 27 Dec 2017 11:15:59 +1100
+Subject: [PATCH] Check wrapped path when reloading scripts
+
+Nix wraps the python script in a shell script for system installed
+utils (like Flask).  This previously caused a crash; as python can not
+run a shell script.
+
+This commit makes the reloader check for the wrapped version; so
+that the reloader finds the python script as it expects
+---
+ werkzeug/_reloader.py | 6 ++++++
+ 1 file changed, 6 insertions(+)
+
+diff --git a/werkzeug/_reloader.py b/werkzeug/_reloader.py
+index c4ca2714..883879b7 100644
+--- a/werkzeug/_reloader.py
++++ b/werkzeug/_reloader.py
+@@ -60,6 +60,12 @@ def _get_args_for_reloading():
+     if os.name == 'nt' and not os.path.exists(py_script) and \
+        os.path.exists(py_script + '.exe'):
+         py_script += '.exe'
++
++    dirname, basename = os.path.split(py_script)
++    nix_inner = os.path.join(dirname, '.{}-wrapped'.format(basename))
++    if os.path.isfile(nix_inner):
++        py_script = nix_inner
++
+     rv.append(py_script)
+     rv.extend(sys.argv[1:])
+     return rv
+-- 
+2.15.0
+
diff --git a/pkgs/development/python-modules/werkzeug/default.nix b/pkgs/development/python-modules/werkzeug/default.nix
index 5979d895a747..00b8a0ba277d 100644
--- a/pkgs/development/python-modules/werkzeug/default.nix
+++ b/pkgs/development/python-modules/werkzeug/default.nix
@@ -11,6 +11,7 @@ buildPythonPackage rec {
     inherit pname version;
     sha256 = "09mv4cya3lywkn4mi3qrqmjgwiw99kdk03dk912j8da6ny3pnflh";
   };
+  patches = [ ./0001-Check-wrapped-path-when-reloading-scripts.patch ];
 
   LC_ALL = "en_US.UTF-8";
 
