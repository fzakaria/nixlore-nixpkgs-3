From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python: append paths from PYTHON<VERSION>PATH env var to sys.path
Date: Tue, 30 Jul 2013 20:14:45 +0000
Message-ID: <792.patch.12218c371a2c@nixpkgs.nixlore.dev>
In-Reply-To: <792@nixpkgs.nixlore.dev>
References: <792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/792/commits/12218c371a2c43e3e212a8be29479c93cb4649b2
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use of this (admittedly non-standard) variable enables a safer way to
extend Python interpreters with modules that are installed in a nix
profile.

Instead of the unsafe

  export PYTHONPATH=~/.nix-profile/lib/python2.7/site-packages

(which probably breaks if you start python3) you can now

  export PYTHON27PATH=~/.nix-profile/lib/python2.7/site-packages
  export PYTHON33PATH=~/.nix-profile/lib/python3.3/site-packages

and there will be no interference between python2.7 and python3.3.
---
 .../recursive-pth-loader/sitecustomize.py          | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/development/python-modules/recursive-pth-loader/sitecustomize.py b/pkgs/development/python-modules/recursive-pth-loader/sitecustomize.py
index 057e779803cb..d92e771df414 100644
--- a/pkgs/development/python-modules/recursive-pth-loader/sitecustomize.py
+++ b/pkgs/development/python-modules/recursive-pth-loader/sitecustomize.py
@@ -1,5 +1,6 @@
 """Recursively load pth files in site-packages of sys.path
 
+- Append paths from PYTHON<VERSION>PATH environment variable to sys.path
 - iterate over sys.path
 - check for pth in dirs that end in site-packages
 - ignore import statements in pth files
@@ -11,6 +12,19 @@ import os
 import site
 import sys
 
+# Append paths from PYTHON<VERSION>PATH environment variable to sys.path. Use
+# of this (admittedly non-standard) variable enables a safer way to extend
+# Python interpreters with modules that are installed in a nix profile.
+#
+# Instead of the unsafe
+#   export PYTHONPATH=~/.nix-profile/lib/python2.7/site-packages
+# which probably breaks if you start python3, you can now
+#   export PYTHON27PATH=~/.nix-profile/lib/python2.7/site-packages
+#   export PYTHON33PATH=~/.nix-profile/lib/python3.3/site-packages
+# and there will be no interference between python2.7 and python3.3.
+pythonpath = os.getenv("PYTHON%d%dPATH" % (sys.version_info.major, sys.version_info.minor))
+if pythonpath:
+    sys.path.extend(pythonpath.split(os.pathsep))
 
 for path_idx, sitedir in enumerate(sys.path):
     # ignore non-site-packages
