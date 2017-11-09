From: "Yegor Timoshenko" <yegortimoshenko@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] meson: append install_rpath via patchelf
Date: Thu, 09 Nov 2017 11:46:28 +0000
Message-ID: <31436.patch.aebc2b8911ba@nixpkgs.nixlore.dev>
In-Reply-To: <31436@nixpkgs.nixlore.dev>
References: <31436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31436/commits/aebc2b8911bacf84d0e3db62dafc4db4fb4863fb
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is based on Jan Tojnar's work in #31228.

When patchelf has to grow rpath beyond original capacity, it sets
dontStrip, to work around NixOS/patchelf#10.
---
 .../tools/build-managers/meson/default.nix    |  6 ++--
 .../build-managers/meson/depfixer_patchelf.py | 35 +++++++++++++++++++
 .../tools/build-managers/meson/setup-hook.sh  | 10 ++++++
 3 files changed, 47 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/development/tools/build-managers/meson/depfixer_patchelf.py

diff --git a/pkgs/development/tools/build-managers/meson/default.nix b/pkgs/development/tools/build-managers/meson/default.nix
index 8e4c5d4801a4..c5249ed7cc83 100644
--- a/pkgs/development/tools/build-managers/meson/default.nix
+++ b/pkgs/development/tools/build-managers/meson/default.nix
@@ -9,6 +9,8 @@ python3Packages.buildPythonApplication rec {
     sha256 = "0qn5hyzvam3rimn7g3671s1igj7fbkwdnf5nc8jr4d5swy25mq61";
   };
 
+  patchPhase = "cat ${./depfixer_patchelf.py} >> mesonbuild/scripts/depfixer.py";
+
   postFixup = ''
     pushd $out/bin
     # undo shell wrapper as meson tools are called with python
@@ -18,10 +20,6 @@ python3Packages.buildPythonApplication rec {
     popd
   '';
 
-  postPatch = ''
-    sed -i -e 's|e.fix_rpath(install_rpath)||' mesonbuild/scripts/meson_install.py
-  '';
-
   setupHook = ./setup-hook.sh;
 
   meta = with lib; {
diff --git a/pkgs/development/tools/build-managers/meson/depfixer_patchelf.py b/pkgs/development/tools/build-managers/meson/depfixer_patchelf.py
new file mode 100644
index 000000000000..62bc198cd584
--- /dev/null
+++ b/pkgs/development/tools/build-managers/meson/depfixer_patchelf.py
@@ -0,0 +1,35 @@
+import subprocess
+
+def _patchelf(*args):
+    p = subprocess.Popen(['patchelf'] + list(args), stdout=subprocess.PIPE, stderr=subprocess.PIPE)
+    p.wait()
+    if p.returncode == 0:
+        return p.communicate()[0].rstrip()
+    else:
+        return None
+
+class PatchElf(Elf):
+    def print_soname(self):
+        print(_patchelf('--print-soname', self.bfile) or 'This file does not have a soname.')
+
+    def print_rpath(self):
+        print(_patchelf('--print-rpath', self.bfile) or 'This file does not have a runpath.')
+
+    def fix_rpath(self, install_rpath):
+        if install_rpath:
+            old_rpath = _patchelf('--print-rpath', self.bfile)
+            if old_rpath:
+                new_rpath = old_rpath + b':' + bytes(install_rpath, 'utf-8')
+                if len(old_rpath) < len(new_rpath):
+                    if self.verbose:
+                        print('Expanding rpath beyond original capacity, setting dontStrip:')
+                        print('https://github.com/NixOS/nixpkgs/pull/31228')
+                    open('.nix-dont-strip', 'a').close()
+            else:
+                new_rpath = install_rpath
+            _patchelf('--set-rpath', new_rpath, self.bfile)
+
+    def remove_rpath_entry(self):
+        _patchelf('--remove-rpath', self.bfile)
+
+Elf = PatchElf
diff --git a/pkgs/development/tools/build-managers/meson/setup-hook.sh b/pkgs/development/tools/build-managers/meson/setup-hook.sh
index dacad017ede0..3d555cbe0317 100644
--- a/pkgs/development/tools/build-managers/meson/setup-hook.sh
+++ b/pkgs/development/tools/build-managers/meson/setup-hook.sh
@@ -20,3 +20,13 @@ if [ -z "$dontUseMesonConfigure" -a -z "$configurePhase" ]; then
     setOutputFlags=
     configurePhase=mesonConfigurePhase
 fi
+
+mesonPreFixupPhase() {
+    for f in $(find . -name .nix-dont-strip); do
+        echo "Found $f, setting dontStrip"
+        export dontStrip=1
+        rm $f
+    done
+}
+
+preFixupPhases+=(mesonPreFixupPhase)
