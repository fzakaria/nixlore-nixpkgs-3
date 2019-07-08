From: "Charlie Dyson" <charlie@charliedyson.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] pythonPackages.pydot_ng: fix graphviz path and tests #64461
Date: Mon, 08 Jul 2019 21:37:35 +0000
Message-ID: <64462.patch.979b29a7d1cd@nixpkgs.nixlore.dev>
In-Reply-To: <64462@nixpkgs.nixlore.dev>
References: <64462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64462/commits/979b29a7d1cdebd4163b3400d525087071ea56d5
X-GitHub-Login: cdyson37
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pydot_ng/0001-graphviz_path.patch         | 130 ++++++++++++++++++
 .../python-modules/pydot_ng/default.nix       |  16 ++-
 2 files changed, 141 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/development/python-modules/pydot_ng/0001-graphviz_path.patch

diff --git a/pkgs/development/python-modules/pydot_ng/0001-graphviz_path.patch b/pkgs/development/python-modules/pydot_ng/0001-graphviz_path.patch
new file mode 100644
index 000000000000..7436c681333c
--- /dev/null
+++ b/pkgs/development/python-modules/pydot_ng/0001-graphviz_path.patch
@@ -0,0 +1,130 @@
+diff --git a/pydot_ng/__init__.py b/pydot_ng/__init__.py
+index 70fc198..162d276 100644
+--- a/pydot_ng/__init__.py
++++ b/pydot_ng/__init__.py
+@@ -478,122 +478,9 @@ def find_graphviz():
+     If this fails, it returns None.
+     """
+ 
+-    # Method 1 (Windows only)
+-    if os.sys.platform == 'win32':
+-
+-        HKEY_LOCAL_MACHINE = 0x80000002
+-        KEY_QUERY_VALUE = 0x0001
+-
+-        RegOpenKeyEx = None
+-        RegQueryValueEx = None
+-        RegCloseKey = None
+-
+-        try:
+-            import win32api
+-            RegOpenKeyEx = win32api.RegOpenKeyEx
+-            RegQueryValueEx = win32api.RegQueryValueEx
+-            RegCloseKey = win32api.RegCloseKey
+-
+-        except ImportError:
+-            # Print a messaged suggesting they install these?
+-            pass
+-
+-        try:
+-            import ctypes
+-
+-            def RegOpenKeyEx(key, subkey, opt, sam):
+-                result = ctypes.c_uint(0)
+-                ctypes.windll.advapi32.RegOpenKeyExA(key, subkey, opt, sam,
+-                                                     ctypes.byref(result))
+-                return result.value
+-
+-            def RegQueryValueEx(hkey, valuename):
+-                data_type = ctypes.c_uint(0)
+-                data_len = ctypes.c_uint(1024)
+-                data = ctypes.create_string_buffer(1024)
+-
+-                # this has a return value, which we should probably check
+-                ctypes.windll.advapi32.RegQueryValueExA(
+-                    hkey, valuename, 0, ctypes.byref(data_type),
+-                    data, ctypes.byref(data_len))
+-
+-                return data.value
+-
+-            RegCloseKey = ctypes.windll.advapi32.RegCloseKey
+-
+-        except ImportError:
+-            # Print a messaged suggesting they install these?
+-            pass
+-
+-        if RegOpenKeyEx is not None:
+-            # Get the GraphViz install path from the registry
+-            hkey = None
+-            potentialKeys = [
+-                "SOFTWARE\\ATT\\Graphviz",
+-                "SOFTWARE\\AT&T Research Labs\\Graphviz"]
+-            for potentialKey in potentialKeys:
+-
+-                try:
+-                    hkey = RegOpenKeyEx(
+-                        HKEY_LOCAL_MACHINE,
+-                        potentialKey, 0, KEY_QUERY_VALUE)
+-
+-                    if hkey is not None:
+-                        path = RegQueryValueEx(hkey, "InstallPath")
+-                        RegCloseKey(hkey)
+-
+-                        # The regitry variable might exist, left by
+-                        # old installations but with no value, in those cases
+-                        # we keep searching...
+-                        if not path:
+-                            continue
+-
+-                        # Now append the "bin" subdirectory:
+-                        path = os.path.join(path, "bin")
+-                        progs = __find_executables(path)
+-                        if progs is not None:
+-                            return progs
+-
+-                except Exception:
+-                    pass
+-                else:
+-                    break
+-
+-    # Method 2 (Linux, Windows etc)
+-    if 'PATH' in os.environ:
+-        for path in os.environ['PATH'].split(os.pathsep):
+-            progs = __find_executables(path)
+-            if progs is not None:
+-                return progs
+-
+-    # Method 3 (Windows only)
+-    if os.sys.platform == 'win32':
+-
+-        # Try and work out the equivalent of "C:\Program Files" on this
+-        # machine (might be on drive D:, or in a different language)
+-        if 'PROGRAMFILES' in os.environ:
+-            # Note, we could also use the win32api to get this
+-            # information, but win32api may not be installed.
+-            path = os.path.join(os.environ['PROGRAMFILES'], 'ATT',
+-                                'GraphViz', 'bin')
+-        else:
+-            # Just in case, try the default...
+-            path = r"C:\Program Files\att\Graphviz\bin"
+-
+-        progs = __find_executables(path)
+-
+-        if progs is not None:
+-            return progs
+-
+-    for path in (
+-            '/usr/bin', '/usr/local/bin',
+-            '/opt/local/bin',
+-            '/opt/bin', '/sw/bin', '/usr/share',
+-            '/Applications/Graphviz.app/Contents/MacOS/'):
+-
+-        progs = __find_executables(path)
+-        if progs is not None:
+-            return progs
++    progs = __find_executables(NIX_GRAPHVIZ_PATH)
++    if progs is not None:
++        return progs
+ 
+     # Failed to find GraphViz
+     return None
diff --git a/pkgs/development/python-modules/pydot_ng/default.nix b/pkgs/development/python-modules/pydot_ng/default.nix
index ba754e9959bf..735adb572545 100644
--- a/pkgs/development/python-modules/pydot_ng/default.nix
+++ b/pkgs/development/python-modules/pydot_ng/default.nix
@@ -5,6 +5,7 @@
 , pytest
 , unittest2
 , pkgs
+, mock
 }:
 
 buildPythonPackage rec {
@@ -16,13 +17,18 @@ buildPythonPackage rec {
     sha256 = "8c8073b97aa7030c28118961e2c6c92f046e4cb57aeba7df87146f7baa6530c5";
   };
 
-  buildInputs = [ pytest unittest2 ];
+  patches = [ ./0001-graphviz_path.patch ];
+
+  postPatch =
+    ''
+    substituteInPlace pydot_ng/__init__.py \
+      --replace "NIX_GRAPHVIZ_PATH" "'${pkgs.graphviz}/bin'"
+    '';
+
+  checkInputs = [ pytest unittest2 mock ];
   propagatedBuildInputs = [ pkgs.graphviz pyparsing ];
 
-  checkPhase = ''
-    mkdir test/my_tests
-    py.test test
-  '';
+  checkPhase = "py.test test";
 
   meta = with stdenv.lib; {
     homepage = "https://pypi.python.org/pypi/pydot-ng";
