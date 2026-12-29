From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib1305: init at 20250415
Date: Tue, 29 Dec 2026 11:38:45 +0000
Message-ID: <608891.patch.bfe7697b7080@nixpkgs.nixlore.dev>
In-Reply-To: <608891@nixpkgs.nixlore.dev>
References: <608891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608891/commits/bfe7697b70800de8785b4d961e642cfcdd3e55f7
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229113845.GJmgPehMB7p7Om5gSsQRTGOiKSPhQYi-CM-Zv0n_vNs@z>

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 .../lib1305/environment-variable-tools.patch  |  60 ++++++++++
 pkgs/by-name/li/lib1305/package.nix           | 106 ++++++++++++++++++
 pkgs/by-name/li/lib1305/update.sh             |  10 ++
 3 files changed, 176 insertions(+)
 create mode 100644 pkgs/by-name/li/lib1305/environment-variable-tools.patch
 create mode 100644 pkgs/by-name/li/lib1305/package.nix
 create mode 100755 pkgs/by-name/li/lib1305/update.sh

diff --git a/pkgs/by-name/li/lib1305/environment-variable-tools.patch b/pkgs/by-name/li/lib1305/environment-variable-tools.patch
new file mode 100644
index 000000000000..da32ad5e1795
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
diff --git a/pkgs/by-name/li/lib1305/package.nix b/pkgs/by-name/li/lib1305/package.nix
new file mode 100644
index 000000000000..2811e9d7f0f3
--- /dev/null
+++ b/pkgs/by-name/li/lib1305/package.nix
@@ -0,0 +1,106 @@
+{
+  stdenv,
+  lib,
+  python3,
+  fetchzip,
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
+  patches = [ ./environment-variable-tools.patch ];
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
+  passthru.updateScript = ./update.sh;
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
index 000000000000..10d96b9daf39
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
