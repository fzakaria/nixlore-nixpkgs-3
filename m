From: "Timo Kaufmann" <timokau@zoho.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.matplotlib: add gtk wrapper
Date: Fri, 11 Jan 2019 21:43:01 +0000
Message-ID: <53816.patch.305c7c73f6a4@nixpkgs.nixlore.dev>
In-Reply-To: <53816@nixpkgs.nixlore.dev>
References: <53816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53816/commits/305c7c73f6a4b3a1f2274c09a0da07c41e190830
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../matplotlib/add_python_wrapper.py          | 48 +++++++++++++++++++
 .../python-modules/matplotlib/default.nix     | 11 ++++-
 2 files changed, 58 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/matplotlib/add_python_wrapper.py

diff --git a/pkgs/development/python-modules/matplotlib/add_python_wrapper.py b/pkgs/development/python-modules/matplotlib/add_python_wrapper.py
new file mode 100644
index 000000000000..30b4aa545d8e
--- /dev/null
+++ b/pkgs/development/python-modules/matplotlib/add_python_wrapper.py
@@ -0,0 +1,48 @@
+DOCSTRING_DELIM = '"""'
+
+def split_module_docstring(lines):
+    module_docstring = []
+    rest = []
+    if not lines[0].startswith(DOCSTRING_DELIM):
+        return ([], lines)
+
+    if '"""' in lines[0][3:]:
+        return ([lines[0]], lines[1:])
+
+    end_index = 1
+    for line in lines[1:]:
+        end_index += 1
+        if '"""' in line:
+            break
+
+    return (lines[:end_index], lines[end_index:])
+
+def inject_lines(filename, addition):
+    with open(filename, "r+") as f:
+        old = f.readlines()
+        (docstring, rest) = split_module_docstring(old)
+        f.seek(0)
+        f.write("".join(docstring + addition + rest))
+
+def main():
+    import argparse
+    parser = argparse.ArgumentParser(description='Wrap python libraries')
+    parser.add_argument('file', type=str, help='File to wrap')
+    parser.add_argument('-p', '--prefix', type=str, action='append', dest='prefixes', nargs=3, default=[])
+
+    args = parser.parse_args()
+    lines_to_add = [
+        'import os\n'
+    ]
+    for prefix in args.prefixes:
+        var_to_prefix = prefix[0]
+        sep = prefix[1]
+        value = prefix[2]
+        lines_to_add += [
+            # TODO add escaping
+            f'os.environ["{var_to_prefix}"] = "{value}{sep}" + os.environ.get("{var_to_prefix}", "")\n'
+        ]
+    inject_lines(args.file, lines_to_add)
+
+if __name__ == "__main__":
+    main()
diff --git a/pkgs/development/python-modules/matplotlib/default.nix b/pkgs/development/python-modules/matplotlib/default.nix
index 718eb2de4252..7077eab554ea 100644
--- a/pkgs/development/python-modules/matplotlib/default.nix
+++ b/pkgs/development/python-modules/matplotlib/default.nix
@@ -2,13 +2,15 @@
 , which, cycler, dateutil, nose, numpy, pyparsing, sphinx, tornado, kiwisolver
 , freetype, libpng, pkgconfig, mock, pytz, pygobject3, functools32, subprocess32
 , enableGhostscript ? true, ghostscript ? null, gtk3
+, pango, gdk_pixbuf, atk
 , enableGtk2 ? false, pygtk ? null, gobject-introspection
-, enableGtk3 ? false, cairo
+, enableGtk3 ? true, cairo
 , enableTk ? false, tcl ? null, tk ? null, tkinter ? null, libX11 ? null
 , enableQt ? false, pyqt4
 , libcxx
 , Cocoa
 , pythonOlder
+, python3
 }:
 
 assert enableGhostscript -> ghostscript != null;
@@ -39,6 +41,13 @@ buildPythonPackage rec {
     ++ stdenv.lib.optional enableGhostscript ghostscript
     ++ stdenv.lib.optional stdenv.isDarwin [ Cocoa ];
 
+  preBuild = let
+    gi_typelib_path = stdenv.lib.makeSearchPath "lib/girepository-1.0" [ gtk3 pango.out gdk_pixbuf atk ];
+  in ''
+    ${python3.interpreter} ${./add_python_wrapper.py} 'lib/matplotlib/__init__.py' \
+      --prefix GI_TYPELIB_PATH : ${gi_typelib_path}
+  '';
+
   propagatedBuildInputs =
     [ cycler dateutil nose numpy pyparsing tornado freetype kiwisolver
       libpng pkgconfig mock pytz ]
