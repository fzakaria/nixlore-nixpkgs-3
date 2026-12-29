From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib1305: init at 20250415
Date: Tue, 29 Dec 2026 18:53:28 +0000
Message-ID: <608891.c8196324080@nixpkgs.nixlore.dev>
In-Reply-To: <608891@nixpkgs.nixlore.dev>
References: <608891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608891#issuecomment-8196324080
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `npb` result for [#608891](https://github.com/NixOS/nixpkgs/pull/608891)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/52586677934/attempts/1

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 2299cfa0953a4e0de05b3badb89e003dea5e1471 → 2299cfa0953a4e0de05b3badb89e003dea5e1471\* (`aarch64-linux`, `x86_64-linux`)

Expand this for more info

To reproduce this, run:
```sh
npb -s aarch64-linux -s x86_64-linux --base 2299cfa0953a4e0de05b3badb89e003dea5e1471 --head 2299cfa0953a4e0de05b3badb89e003dea5e1471 --patch /dev/stdin <<'PATCH'
diff --git a/pkgs/by-name/li/lib1305/environment-variable-tools.patch b/pkgs/by-name/li/lib1305/environment-variable-tools.patch
new file mode 100644
index 0000000000000000000000000000000000000000..da32ad5e17957ef6fac8cd5cfebaf5cc946ee612
--- /dev/null
+++ b/pkgs/by-name/li/lib1305/environment-variable-tools.patch
@@ -0,0 +1,60 @@
+diff --git a/configure b/configure
+index c3f7d8b..7d8e9a1 100755
+--- a/configure
++++ b/configure
+@@ -246,6 +246,16 @@ for arch in sorted(os.listdir('compilers')):
+     with open('compilers/%s' % arch) as f:
+       for c in f.readlines():
+         c = c.strip()
++        if env_cc := os.getenv('CC'):
++          c_as_list = c.split()
++          # check if the compiler we're testing has the name inside the last
++          # part of the CC env var
++          # i.e. gcc == x86_64-linux-unknown-gnu-gcc
++          # or gcc == gcc
++          if c_as_list[0] == env_cc.split("-")[-1]:
++            c_as_list[0] = env_cc
++          c = ' '.join(c_as_list)
++          log('patched command as %s' % c)
+         cv = compilerversion(c)
+         if cv == None:
+           log('skipping %s compiler %s' % (arch,c))
+diff --git a/scripts-build/checkinsns b/scripts-build/checkinsns
+index 4b5e8f2..9f1d2c3 100755
+--- a/scripts-build/checkinsns
++++ b/scripts-build/checkinsns
+@@ -174,7 +174,7 @@ for impl in sorted(os.listdir('compilers')):
+ 
+   try:
+     # XXX: think about how to safely exclude glink section on ppc64
+-    p = subprocess.Popen(['objdump','-d']+objs,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,universal_newlines=True)
++    p = subprocess.Popen([os.getenv('OBJDUMP', os.getenv('CROSS', '') + 'objdump'), '-d'] + objs, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, universal_newlines=True)
+     out,err = p.communicate()
+   except Exception as e:
+     warn('objdump exception: %s' % e)
+diff --git a/scripts-build/checknamespace b/scripts-build/checknamespace
+index 3a4b5c6..8d9e0f1 100755
+--- a/scripts-build/checknamespace
++++ b/scripts-build/checknamespace
+@@ -36,7 +36,7 @@ def doit(d):
+   obj2U = {}
+ 
+   try:
+-    p = subprocess.Popen(['nm','-ApP']+objs,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,universal_newlines=True)
++    p = subprocess.Popen([os.getenv('NM', os.getenv('CROSS', '') + 'nm'), '-ApP'] + objs, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, universal_newlines=True)
+     out,err = p.communicate()
+   except Exception as e:
+     warn('nm failure: %s' % e)
+diff --git a/scripts-build/staticlib b/scripts-build/staticlib
+index 7683233..0445bc3 100755
+--- a/scripts-build/staticlib
++++ b/scripts-build/staticlib
+@@ -3,6 +3,6 @@
+ lib="$1"
+ 
+ rm -f package/lib/"$lib".a
+-ar cr package/lib/"$lib".a ofiles/*.o
+-ranlib package/lib/"$lib".a || :
++${AR:-ar} cr package/lib/"$lib".a ofiles/*.o
++${RANLIB:-ranlib} package/lib/"$lib".a || :
+ chmod 644 package/lib/"$lib".a
diff --git a/pkgs/by-name/li/lib1305/fulltest-main-guard.patch b/pkgs/by-name/li/lib1305/fulltest-main-guard.patch
new file mode 100644
index 0000000000000000000000000000000000000000..1861f3714d16ba338bbc0b6903a19cd9dca36a26
--- /dev/null
+++ b/pkgs/by-name/li/lib1305/fulltest-main-guard.patch
@@ -0,0 +1,26 @@
+Guard the generated `lib1305-fulltest` entrypoint with `if __name__ == '__main__':`.
+
+In Python 3.14 on Linux, `multiprocessing` defaults to the `forkserver` start
+method instead of `fork`. Without this guard, worker processes spawned by
+`multiprocessing.Pool` re-import `lib1305-fulltest` and re-enter `doit(todo)`,
+failing with a bootstrapping `RuntimeError`.
+
+diff --git a/scripts-build/fulltest-convert b/scripts-build/fulltest-convert
+--- a/scripts-build/fulltest-convert
++++ b/scripts-build/fulltest-convert
+@@ -31,10 +31,11 @@ print(']')
+ print('todo = [task+(offset,) for task in todo for offset in range(1 if task[0] in ("encode","decode","sort") else 2)]')
+ print('todo = [(False,)+task for task in todo]+[(True,)+task for task in todo if task[-1] == 0]')
+ print('')
+-print('if not doit(todo):')
+-print("  print('some tests failed')")
+-print('  sys.exit(111)')
+-print("print('full tests succeeded')")
++print("if __name__ == '__main__':")
++print('  if not doit(todo):')
++print("    print('some tests failed')")
++print('    sys.exit(111)')
++print("  print('full tests succeeded')")
+ 
+ sys.stdout.flush()
+ os.fchmod(sys.stdout.fileno(),0o755)
diff --git a/pkgs/by-name/li/lib1305/fulltest-no-valgrind.patch b/pkgs/by-name/li/lib1305/fulltest-no-valgrind.patch
new file mode 100644
index 0000000000000000000000000000000000000000..ea2084105cfea835f93a2176bec2b53224bb9e82
--- /dev/null
+++ b/pkgs/by-name/li/lib1305/fulltest-no-valgrind.patch
@@ -0,0 +1,41 @@
+Skip valgrind tests in generated `lib1305-fulltest` when configured with `--no-valgrind`.
+
+Upstream `scripts-build/fulltest-convert` unconditionally appends valgrind
+dataflow tasks even when `./configure --no-valgrind` was used (e.g. on Darwin,
+where valgrind is unavailable).
+
+diff --git a/configure b/configure
+--- a/configure
++++ b/configure
+@@ -1094,7 +1094,7 @@ for arch in sorted(os.listdir('compilers')):
+       commands += ['package/bin/%s' % base]
+ 
+ M = f'package/bin/{projectnamespace}-fulltest: scripts/fulltest-convert scripts/fulltest-top usedimplementations\n'
+-M += f'\tscripts/fulltest-convert {projectnamespace} < usedimplementations > package/bin/{projectnamespace}-fulltest\n'
++M += f'\tscripts/fulltest-convert {projectnamespace}{"" if valgrind else " --no-valgrind"} < usedimplementations > package/bin/{projectnamespace}-fulltest\n'
+ M += '\n'
+ makefile = M + makefile
+ commands += [f'package/bin/{projectnamespace}-fulltest']
+diff --git a/scripts-build/fulltest-convert b/scripts-build/fulltest-convert
+--- a/scripts-build/fulltest-convert
++++ b/scripts-build/fulltest-convert
+@@ -4,6 +4,7 @@ import os
+ import sys
+ 
+ projectlibrary = sys.argv[1]
++valgrind = '--no-valgrind' not in sys.argv[2:]
+ 
+ with open('scripts/fulltest-top') as f:
+   sys.stdout.write(f.read().replace('PROJECT',projectlibrary))
+@@ -29,7 +30,10 @@
+ print(']')
+ print('')
+ print('todo = [task+(offset,) for task in todo for offset in range(1 if task[0] in ("encode","decode","sort") else 2)]')
+-print('todo = [(False,)+task for task in todo]+[(True,)+task for task in todo if task[-1] == 0]')
++if valgrind:
++  print('todo = [(False,)+task for task in todo]+[(True,)+task for task in todo if task[-1] == 0]')
++else:
++  print('todo = [(False,)+task for task in todo]')
+ print('')
+ print("if __name__ == '__main__':")
+ print('  if not doit(todo):')
diff --git a/pkgs/by-name/li/lib1305/package.nix b/pkgs/by-name/li/lib1305/package.nix
new file mode 100644
index 0000000000000000000000000000000000000000..1bcd6af8fcefee7d10c417752536e8683b25c99a
--- /dev/null
+++ b/pkgs/by-name/li/lib1305/package.nix
@@ -0,0 +1,128 @@
+{
+  stdenv,
+  lib,
+  python3,
+  fetchzip,
+  testers,
+  versionCheckHook,
+  valgrind,
+  valgrindSupport ?
+    lib.meta.availableOn stdenv.hostPlatform valgrind && !(valgrind.meta.broken or false),
+  librandombytes,
+  libcpucycles,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "lib1305";
+  version = "20250415";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchzip {
+    url = "https://lib1305.cr.yp.to/lib1305-${finalAttrs.version}.tar.gz";
+    hash = "sha256-QB8yd+Ul20HhUjGG/ou4lX67wUajjxqIZBbBKMTWMTU=";
+  };
+
+  patches = [
+    ./environment-variable-tools.patch
+    ./fulltest-main-guard.patch
+    ./fulltest-no-valgrind.patch
+  ];
+
+  postPatch = ''
+    patchShebangs configure
+    patchShebangs scripts-build
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    find . -name '*.S' -type f -exec \
+      sed -i '/^\.section\t\.note\.GNU-stack,"",@progbits/d' {} +
+  '';
+
+  # NOTE: lib1305 uses a custom Python `./configure`: it does not expect standard
+  # autoconfig --build --host etc. arguments
+  configurePhase = ''
+    runHook preConfigure
+    ./configure --host=${stdenv.hostPlatform.system} --prefix=$out ${lib.optionalString stdenv.hostPlatform.isDarwin "--darwin"} ${
+      lib.optionalString (!valgrindSupport) "--no-valgrind"
+    }
+    runHook postConfigure
+  '';
+
+  nativeBuildInputs = [
+    (python3.withPackages (ps: [ ps.capstone ]))
+  ]
+  ++ lib.optionals valgrindSupport [
+    valgrind
+  ];
+  buildInputs = [
+    librandombytes
+    libcpucycles
+  ]
+  ++ lib.optionals valgrindSupport [
+    valgrind
+  ];
+
+  preFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    install_name_tool -id "$out/lib/lib1305.1.dylib" "$out/lib/lib1305.1.dylib"
+    for f in $out/bin/*; do
+      if [[ "$f" != "$out/bin/lib1305-fulltest" ]]; then
+        install_name_tool -change "lib1305.1.dylib" "$out/lib/lib1305.1.dylib" "$f"
+      fi
+    done
+  '';
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+  versionCheckProgram = "${placeholder "out"}/bin/lib1305-test";
+  versionCheckProgramArg = "--version";
+
+  installCheckPhase = ''
+    runHook preInstallCheck
+    $out/bin/lib1305-test
+  ''
+  + lib.optionalString valgrindSupport ''
+    env valgrind_multiplier=1 valgrind -q --error-exitcode=99 $out/bin/lib1305-test
+  ''
+  + ''
+    runHook postInstallCheck
+  '';
+
+  passthru = {
+    updateScript = ./update.sh;
+    tests = {
+      # Requires BMI2 on x86_64 hosts (upstream fails with "CPU does not support implementation" otherwise).
+      fulltest = testers.runCommand {
+        name = "lib1305-fulltest";
+        nativeBuildInputs = [
+          finalAttrs.finalPackage
+          python3
+        ]
+        ++ lib.optionals valgrindSupport [ valgrind ];
+        script = ''
+          THREADS=$NIX_BUILD_CORES python3 ${lib.getExe' finalAttrs.finalPackage "lib1305-fulltest"}
+          touch "$out"
+        '';
+      };
+    };
+  };
+
+  meta = {
+    homepage = "https://lib1305.cr.yp.to";
+    description = "Microlibrary for Poly1305 hashing";
+    changelog = "https://lib1305.cr.yp.to/download.html";
+    license =
+      # Upstream specifies the public domain licenses with the terms here https://lib1305.cr.yp.to/license.html
+      lib.licenses.OR [
+        lib.licenses.publicDomain
+        lib.licenses.cc0
+        lib.licenses.bsd0
+        lib.licenses.mit
+        lib.licenses.mit0
+      ];
+    teams = with lib.teams; [ ngi ];
+    # This supports whatever platforms libcpucycles supports
+    inherit (libcpucycles.meta) platforms;
+  };
+})
diff --git a/pkgs/by-name/li/lib1305/update.sh b/pkgs/by-name/li/lib1305/update.sh
new file mode 100755
index 0000000000000000000000000000000000000000..10d96b9daf39c8980270463e60af119fce5e608a
--- /dev/null
+++ b/pkgs/by-name/li/lib1305/update.sh
@@ -0,0 +1,10 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p bash curl cacert common-updater-scripts
+#shellcheck shell=bash
+
+set -eu -o pipefail
+
+# upstream doesn't use git, but has this file specifically for versioning
+version="$(curl https://lib1305.cr.yp.to/lib1305-latest-version.txt)"
+
+update-source-version lib1305 "$version"
PATCH
```
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

---
### `aarch64-linux`

➖ → ✅ · 2 packages
- `lib1305.tests.fulltest`
- `lib1305`

---

---
### `x86_64-linux`

➖ → ✅ · 2 packages
- `lib1305.tests.fulltest`
- `lib1305`
