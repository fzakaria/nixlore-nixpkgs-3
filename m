From: "Aneesh Agrawal" <aneeshusa@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python2.7: Return full path from find_library
Date: Wed, 17 Jan 2018 07:49:26 +0000
Message-ID: <33972.patch.68c05158c4e6@nixpkgs.nixlore.dev>
In-Reply-To: <33972@nixpkgs.nixlore.dev>
References: <33972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33972/commits/68c05158c4e66d070e7f3b37d3132dec11e64d0b
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...7.14-return-full-path-from-find_library.patch | 16 ++++++++++++++++
 .../interpreters/python/cpython/2.7/default.nix  |  3 +++
 2 files changed, 19 insertions(+)
 create mode 100644 pkgs/development/interpreters/python/cpython/2.7/2.7.14-return-full-path-from-find_library.patch

diff --git a/pkgs/development/interpreters/python/cpython/2.7/2.7.14-return-full-path-from-find_library.patch b/pkgs/development/interpreters/python/cpython/2.7/2.7.14-return-full-path-from-find_library.patch
new file mode 100644
index 000000000000..3fa903db370d
--- /dev/null
+++ b/pkgs/development/interpreters/python/cpython/2.7/2.7.14-return-full-path-from-find_library.patch
@@ -0,0 +1,16 @@
+diff --git i/Lib/ctypes/util.py w/Lib/ctypes/util.py
+index ab10ec52ee..c27f7d3ef7 100644
+--- i/Lib/ctypes/util.py
++++ w/Lib/ctypes/util.py
+@@ -271,7 +271,10 @@ elif os.name == "posix":
+             return res.group(1)
+ 
+         def find_library(name):
+-            return _findSoname_ldconfig(name) or _get_soname(_findLib_gcc(name))
++            lib_path = _findLib_gcc(name)
++            if lib_path is None:
++                return lib_path
++            return os.path.realpath(lib_path)
+ 
+ ################################################################
+ # test code
diff --git a/pkgs/development/interpreters/python/cpython/2.7/default.nix b/pkgs/development/interpreters/python/cpython/2.7/default.nix
index 9352bb4d52e0..f8211cc53e9e 100644
--- a/pkgs/development/interpreters/python/cpython/2.7/default.nix
+++ b/pkgs/development/interpreters/python/cpython/2.7/default.nix
@@ -69,6 +69,9 @@ let
       # libuuid, slowing down program startup a lot).
       ./no-ldconfig.patch
 
+      # If find_library is used (e.g. by Salt), return a full path.
+      ./2.7.14-return-full-path-from-find_library.patch
+
     ] ++ optionals hostPlatform.isCygwin [
       ./2.5.2-ctypes-util-find_library.patch
       ./2.5.2-tkinter-x11.patch
