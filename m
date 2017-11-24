From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Meson produces incorrect rpath for local libraries
Date: Fri, 24 Nov 2017 16:36:31 +0000
Message-ID: <31222.c346865602@nixpkgs.nixlore.dev>
In-Reply-To: <31222@nixpkgs.nixlore.dev>
References: <31222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31222#issuecomment-346865602
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yegortimoshenko Well our `PatchElf` class from #31436 also does not strip the rpath so the effect is the same as for the patch above (modulo the `patchelf` screw ups preventing stripping).

We would need something like:
```diff
--- a/mesonbuild/compilers/compilers.py
+++ b/mesonbuild/compilers/compilers.py
@@ -834,12 +834,10 @@ class Compiler:
         # Build_rpath is used as-is (it is usually absolute).
         if build_rpath != '':
             paths += ':' + build_rpath
-        if len(paths) < len(install_rpath):
-            padding = 'X' * (len(install_rpath) - len(paths))
-            if not paths:
-                paths = padding
-            else:
-                paths = paths + ':' + padding
+        if not paths:
+            paths = install_rpath
+        else:
+            paths = paths + ':' + install_rpath
         args = ['-Wl,-rpath,' + paths]
         if get_compiler_is_linuxlike(self):
             # Rpaths to use while linking must be absolute. These are not
--- a/mesonbuild/scripts/meson_install.py
+++ b/mesonbuild/scripts/meson_install.py
@@ -353,7 +353,6 @@ def install_targets(d):
         if is_elf_platform() and os.path.isfile(outname):
             try:
-                e = depfixer.Elf(outname, False)
-                e.fix_rpath(install_rpath)
+                subprocess.call(['patchelf', '--strip-rpath', outname], stdout=subprocess.PIPE, stderr=subprocess.PIPE)

             except SystemExit as e:
                 if isinstance(e.code, int) and e.code == 0:
                     pass
```
We could add the stripping to the `PatchElf` class but the repeated `patchelf` calls would increase the probability of screw up.
