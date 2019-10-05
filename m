From: "Timo Kaufmann" <timokau@zoho.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] sage: 9.0.beta4 -> 9.0.beta5
Date: Sat, 05 Oct 2019 16:12:13 +0000
Message-ID: <70474.patch.9eef9f7a51d3@nixpkgs.nixlore.dev>
In-Reply-To: <70474@nixpkgs.nixlore.dev>
References: <70474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70474/commits/9eef9f7a51d3e6f3b51048c44c793322e1f8958d
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The safe-directory patch needed rebasing. Also since
https://trac.sagemath.org/ticket/28657 sage uses `sage-python` in
addition to `sage-python23`, which for distro purposes is the exact same
thing. So we need to patch both.
---
 .../safe-directory-test-without-patch.patch   | 54 +++++++++++++++++++
 .../science/math/sage/sage-src.nix            | 14 ++---
 2 files changed, 59 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/applications/science/math/sage/patches/safe-directory-test-without-patch.patch

diff --git a/pkgs/applications/science/math/sage/patches/safe-directory-test-without-patch.patch b/pkgs/applications/science/math/sage/patches/safe-directory-test-without-patch.patch
new file mode 100644
index 000000000000..941ad9dc519f
--- /dev/null
+++ b/pkgs/applications/science/math/sage/patches/safe-directory-test-without-patch.patch
@@ -0,0 +1,54 @@
+diff --git a/src/sage/doctest/control.py b/src/sage/doctest/control.py
+index b3704582b9..84d04edcee 100644
+--- a/src/sage/doctest/control.py
++++ b/src/sage/doctest/control.py
+@@ -612,18 +612,6 @@ class DocTestController(SageObject):
+         """
+         Test that the given directory is safe to run Python code from.
+ 
+-        We use the check added to Python for this, which gives a
+-        warning when the current directory is considered unsafe.  We promote
+-        this warning to an error with ``-Werror``.  See
+-        ``sage/tests/cmdline.py`` for a doctest that this works, see
+-        also :trac:`13579`.
+-
+-        .. NOTE::
+-
+-            This is only relevant with Python 2, because Sage's Python
+-            2 is patched to give a warning when the current directory
+-            is unsafe, but Python 3 is not.
+-
+         TESTS::
+ 
+             sage: from sage.doctest.control import DocTestDefaults, DocTestController
+@@ -633,20 +621,20 @@ class DocTestController(SageObject):
+             sage: d = os.path.join(tmp_dir(), "test")
+             sage: os.mkdir(d)
+             sage: os.chmod(d, 0o777)
+-            sage: DC.test_safe_directory(d) # py2
++            sage: DC.test_safe_directory(d)
+             Traceback (most recent call last):
+             ...
+             RuntimeError: refusing to run doctests...
+         """
+-        import subprocess
+-        with open(os.devnull, 'w') as dev_null:
+-            if subprocess.call(['sage-python', '-Werror', '-c', ''],
+-                    stdout=dev_null, stderr=dev_null, cwd=dir) != 0:
+-                raise RuntimeError(
+-                      "refusing to run doctests from the current "
+-                      "directory '{}' since untrusted users could put files in "
+-                      "this directory, making it unsafe to run Sage code from"
+-                      .format(os.getcwd()))
++        import os
++        import stat
++        is_world_writeable = bool(os.stat(dir or os.getcwd()).st_mode & stat.S_IWOTH)
++        if is_world_writeable:
++            raise RuntimeError(
++                  "refusing to run doctests from the current "
++                  "directory '{}' since untrusted users could put files in "
++                  "this directory, making it unsafe to run Sage code from"
++                  .format(os.getcwd()))
+ 
+     def create_run_id(self):
+         """
diff --git a/pkgs/applications/science/math/sage/sage-src.nix b/pkgs/applications/science/math/sage/sage-src.nix
index f6812f167071..e457b7126245 100644
--- a/pkgs/applications/science/math/sage/sage-src.nix
+++ b/pkgs/applications/science/math/sage/sage-src.nix
@@ -10,25 +10,21 @@
 # all get the same sources with the same patches applied.
 
 stdenv.mkDerivation rec {
-  version = "9.0.beta4";
+  version = "9.0.beta5";
   pname = "sage-src";
 
   src = fetchFromGitHub {
     owner = "sagemath";
     repo = "sage";
     rev = version;
-    sha256 = "135xif40mw2whxpkyddvxz8rpz4ksi4lp47wyjl9zq9s9s78f75j";
+    sha256 = "01rlpvrzpr66lmhin743j0f6r5zf2yk4qc79b8v1xafjq70r65vp";
   };
 
   # Patches needed because of particularities of nix or the way this is packaged.
   # The goal is to upstream all of them and get rid of this list.
   nixPatches = [
-    # https://trac.sagemath.org/ticket/25358
-    (fetchpatch {
-      name = "safe-directory-test-without-patch.patch";
-      url = "https://git.sagemath.org/sage.git/patch/?id=093c46e2667c299ef07d276089e47962668ac4c6";
-      sha256 = "0knkyvkgj7r8d3sy7b065dmzrqlshza05yzha2gxga7mb7pph4iq";
-    })
+    # https://trac.sagemath.org/ticket/25358 (will be unnecessary with python 3)
+    ./patches/safe-directory-test-without-patch.patch
 
     # Unfortunately inclusion in upstream sage was rejected. Instead the bug was
     # fixed in python, but of course not backported to 2.7. So we'll probably
@@ -111,7 +107,7 @@ stdenv.mkDerivation rec {
   postPatch = ''
     # make sure shebangs etc are fixed, but sage-python23 still works
     find . -type f -exec sed \
-      -e 's/sage-python23/python/g' \
+      -e 's/sage-python\(23\)\?/python/g' \
       -i {} \;
 
     echo '#!${runtimeShell}
