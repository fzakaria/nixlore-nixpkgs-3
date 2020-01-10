From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: fix cross-compilation of extension modules
Date: Fri, 10 Jan 2020 10:26:17 +0000
Message-ID: <53320.c572978157@nixpkgs.nixlore.dev>
In-Reply-To: <53320@nixpkgs.nixlore.dev>
References: <53320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53320#issuecomment-572978157
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh yeah, I've made `numpy` crosscompile, but with hacks. Given an overlay entry:
```diff
                python3 = super.python3.override {
                    packageOverrides = pythonself: pythonsuper: {
                        numpy = pythonsuper.numpy.overrideAttrs (old: {
                            _PYTHON_HOST_PLATFORM = pkgs.lib.removeSuffix "-" self.stdenv.cc.targetPrefix;
                            buildPython = self.buildPackages.python3;
                            patches = (old.patches or []) ++ [
                                (self.writeText "numpy-patch-cross-extensions.diff" ''
diff --git a/numpy/distutils/ccompiler.py b/numpy/distutils/ccompiler.py
index 14451fa..39dbf8f 100644
--- a/numpy/distutils/ccompiler.py
+++ b/numpy/distutils/ccompiler.py
@@ -140,7 +140,7 @@ def CCompiler_spawn(self, cmd, display=None):
             display = ' '.join(list(display))
     log.info(display)
     try:
-        subprocess.check_output(cmd)
+        subprocess.check_output([ (cmd[0] if cmd[0].startswith("${self.stdenv.cc.targetPrefix}") else "${self.stdenv.cc.targetPrefix}" + cmd[0]) ] + [ (arg.replace(os.environ['buildPython'], "${self.python3}")) for arg in cmd[1:]])
     except subprocess.CalledProcessError as exc:
         o = exc.output
         s = exc.returncode
diff --git a/numpy/random/setup.py b/numpy/random/setup.py
index a820d32..fa1d536 100644
--- a/numpy/random/setup.py
+++ b/numpy/random/setup.py
@@ -51,9 +51,9 @@ def configuration(parent_package=''', top_path=None):
         EXTRA_COMPILE_ARGS += ['-std=c99']
         INTEL_LIKE = any(arch in platform.machine()
                          for arch in ('x86', 'i686', 'i386', 'amd64'))
-        if INTEL_LIKE:
-            # Assumes GCC or GCC-like compiler
-            EXTRA_COMPILE_ARGS += ['-msse2']
+        #if INTEL_LIKE:
+        #    # Assumes GCC or GCC-like compiler
+        #    EXTRA_COMPILE_ARGS += ['-msse2']

     # Use legacy integer variable sizes
     LEGACY_DEFS = [('NP_RANDOM_LEGACY', '1')]
                                '')
                            ];
                        });
                    };
                    self = self.python3;
                };
```
it builds numpy without references to build python. @FRidh What is nice, your suggestion about nuked references wasn't an issue at all (e.g. it compiles even with refs nuked).

PS: I still haven't run this, so don't know if it works.
