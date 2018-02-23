From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Meson produces incorrect rpath for local libraries
Date: Fri, 23 Feb 2018 16:00:28 +0000
Message-ID: <31222.c368051429@nixpkgs.nixlore.dev>
In-Reply-To: <31222@nixpkgs.nixlore.dev>
References: <31222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31222#issuecomment-368051429
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yegortimoshenko Here is another draft based on the previous comment:
```patch
--- a/pkgs/development/tools/build-managers/meson/default.nix
+++ b/pkgs/development/tools/build-managers/meson/default.nix
@@ -25,11 +25,14 @@
     # We patch Meson to add a --fallback-library-path argument with
     # library install_dir to g-ir-scanner.
     ./gir-fallback-path.patch
-  ];
 
-  postPatch = ''
-    sed -i -e 's|e.fix_rpath(install_rpath)||' mesonbuild/scripts/meson_install.py
-  '';
+    # In common distributions, RPATH is only needed for internal libraries so
+    # meson removes everything else. With Nix, the locations of libraries
+    # are not as predictable, therefore we need to keep them in the RPATH.
+    # At the moment we are keeping the paths starting with /nix/store.
+    # https://github.com/NixOS/nixpkgs/issues/31222#issuecomment-365811634
+    ./fix-rpath.patch
+  ];
 
   setupHook = ./setup-hook.sh;
 
--- /dev/null
+++ b/pkgs/development/tools/build-managers/meson/fix-rpath.patch
@@ -0,0 +1,45 @@
+--- a/mesonbuild/compilers/compilers.py
++++ b/mesonbuild/compilers/compilers.py
+@@ -828,6 +828,8 @@
+         return args
+ 
+     def build_unix_rpath_args(self, build_dir, from_dir, rpath_paths, build_rpath, install_rpath):
++        print(f'************* build_dir="{build_dir}", from_dir="{from_dir}", rpath_paths="{rpath_paths}", build_rpath="{build_rpath}", install_rpath="{install_rpath}"')
++
+         if not rpath_paths and not install_rpath and not build_rpath:
+             return []
+         # The rpaths we write must be relative, because otherwise
+@@ -846,8 +848,12 @@
+             if paths != '':
+                 paths += ':'
+             paths += build_rpath
+-        if len(paths) < len(install_rpath):
+-            padding = 'X' * (len(install_rpath) - len(paths))
++        print(f'------------- paths="{paths}"')
++
++        store_paths = ':'.join(filter(lambda path: path.startswith('/nix/store'), paths.split(':')))
++        extra_space_needed = len(install_rpath + (':' if install_rpath and store_paths else '') + store_paths) - len(paths)
++        if extra_space_needed > 0:
++            padding = 'X' * extra_space_needed
+             if not paths:
+                 paths = padding
+             else:
+--- a/mesonbuild/scripts/depfixer.py
++++ b/mesonbuild/scripts/depfixer.py
+@@ -300,6 +300,16 @@
+             return
+         self.bf.seek(rp_off)
+         old_rpath = self.read_str()
++
++        print(f'+++++++++++++ old_rpath="{old_rpath}", new_rpath="{new_rpath}"')
++
++        if new_rpath:
++            new_rpath += b':'
++        else:
++            new_rpath = b''
++
++        new_rpath += b':'.join(filter(lambda path: path.startswith(b'/nix/store'), old_rpath.split(b':')))
++
+         if len(old_rpath) < len(new_rpath):
+             sys.exit("New rpath must not be longer than the old one.")
+         # The linker does read-only string deduplication. If there is a
```
But apparently Meson is not aware of libraries added to rpath:
```
************* build_dir="/build/deja-dup-36.3/build", from_dir="libdeja", rpath_paths="[]", build_rpath="", install_rpath=""
************* build_dir="/build/deja-dup-36.3/build", from_dir="libdeja/tests", rpath_paths="['libdeja']", build_rpath="", install_rpath=""
------------- paths="$ORIGIN/.."
************* build_dir="/build/deja-dup-36.3/build", from_dir="libdeja/tests/unit", rpath_paths="['libdeja']", build_rpath="", install_rpath=""
------------- paths="$ORIGIN/../.."
************* build_dir="/build/deja-dup-36.3/build", from_dir="libdeja/tests/unit", rpath_paths="['libdeja']", build_rpath="", install_rpath=""
------------- paths="$ORIGIN/../.."
************* build_dir="/build/deja-dup-36.3/build", from_dir="libdeja/tools/duplicity", rpath_paths="['libdeja']", build_rpath="", install_rpath=""
------------- paths="$ORIGIN/../.."
************* build_dir="/build/deja-dup-36.3/build", from_dir="deja-dup/widgets", rpath_paths="['libdeja']", build_rpath="", install_rpath=""
------------- paths="$ORIGIN/../../libdeja"
************* build_dir="/build/deja-dup-36.3/build", from_dir="deja-dup", rpath_paths="['libdeja', 'deja-dup/widgets']", build_rpath="", install_rpath="/nix/store/gbr1sfrayang7zdggq6a5fqr2jfa8qq9-deja-dup-36.3/lib/deja-dup"
------------- paths="$ORIGIN/../libdeja:$ORIGIN/widgets"
************* build_dir="/build/deja-dup-36.3/build", from_dir="deja-dup/monitor", rpath_paths="['libdeja']", build_rpath="", install_rpath="/nix/store/gbr1sfrayang7zdggq6a5fqr2jfa8qq9-deja-dup-36.3/lib/deja-dup"
------------- paths="$ORIGIN/../../libdeja"
************* build_dir="/build/deja-dup-36.3/build", from_dir="deja-dup/nautilus", rpath_paths="[]", build_rpath="", install_rpath=""
```
Where do they come from? **Edit:** Apparently from `pkgs/build-support/bintools-wrapper/ld-wrapper.sh`.
