From: "Andrey Albershteyn" <aalbersh@kernel.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] xfstests: refresh the package
Date: Tue, 15 Dec 2026 16:21:22 +0000
Message-ID: <602837.patch.74f9968db8b1@nixpkgs.nixlore.dev>
In-Reply-To: <602837@nixpkgs.nixlore.dev>
References: <602837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602837/commits/74f9968db8b1c9cd1abb6eefb4d709d155446d8d
X-GitHub-Login: alberand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refresh the packages over all:
- Add missing dependencies for which some tests miss. This is not
  complete set of userspace tooling, but a better coverage for ext4 and
  xfs filesystems.
- Fix path in the xfs/569 test
- xfstests is not that hostile to the read-only systems [1] anymore, so
  drop the wrapper

1: https://lore.kernel.org/fstests/20260925104514.664260-1-aalbersh@kernel.org/
---
 pkgs/by-name/xf/xfstests/package.nix | 87 +++++++++++++++-------------
 1 file changed, 48 insertions(+), 39 deletions(-)

diff --git a/pkgs/by-name/xf/xfstests/package.nix b/pkgs/by-name/xf/xfstests/package.nix
index 10a12d138dac..f4787c466d14 100644
--- a/pkgs/by-name/xf/xfstests/package.nix
+++ b/pkgs/by-name/xf/xfstests/package.nix
@@ -21,6 +21,7 @@
   libuuid,
   libxfs,
   lvm2,
+  makeBinaryWrapper,
   openssl,
   perl,
   procps,
@@ -28,14 +29,23 @@
   time,
   util-linux,
   which,
-  writeScript,
   writeShellScript,
   xfsprogs,
   gitMinimal,
   nix-update,
-  runtimeShell,
+  acct,
+  xfsdump,
+  indent,
+  man,
+  thin-provisioning-tools,
+  file,
+  checkbashisms,
+  findutils,
+  python3Minimal,
+  btrfs-progs,
+  f2fs-tools,
+  duperemove,
 }:
-
 stdenv.mkDerivation (finalAttrs: {
   pname = "xfstests";
   version = "2026.11.10";
@@ -50,6 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
     automake
     libtool
     pkg-config
+    makeBinaryWrapper
   ];
   buildInputs = [
     acl
@@ -66,9 +77,6 @@ stdenv.mkDerivation (finalAttrs: {
   enableParallelBuilding = true;
 
   postPatch = ''
-    substituteInPlace Makefile \
-      --replace-fail "cp include/install-sh ." "cp -f include/install-sh ."
-
     # Patch the destination directory
     sed -i include/builddefs.in -e "s|^PKG_LIB_DIR\s*=.*|PKG_LIB_DIR=$out/lib/xfstests|"
 
@@ -96,6 +104,8 @@ stdenv.mkDerivation (finalAttrs: {
       sed -e 's|/usr/bin/time|${time}/bin/time|' -i $f
     done
 
+    sed -e 's|/usr/share/xfsprogs|${xfsprogs}/share|' -i tests/xfs/569
+
     patchShebangs .
   '';
 
@@ -111,54 +121,53 @@ stdenv.mkDerivation (finalAttrs: {
     make configure
   '';
 
-  postInstall = ''
-    patchShebangs $out/lib/xfstests
-
-    mkdir -p $out/bin
-    substitute $wrapperScript $out/bin/xfstests-check --subst-var out
-    chmod a+x $out/bin/xfstests-check
-  '';
-
-  # The upstream package is pretty hostile to packaging; it looks up
-  # various paths relative to current working directory, and also
-  # wants to write temporary files there. So create a temporary
-  # to run from and symlink the runtime files to it.
-  wrapperScript = writeScript "xfstests-check" ''
-    #!${runtimeShell}
-    set -e
-    export RESULT_BASE="$(pwd)/results"
-
-    dir=$(mktemp --tmpdir -d xfstests.XXXXXX)
-    trap "rm -rf $dir" EXIT
-
-    chmod a+rx "$dir"
-    cd "$dir"
-    for f in $(cd @out@/lib/xfstests; echo *); do
-      ln -s @out@/lib/xfstests/$f $f
-    done
-
-    export PATH=${
-      lib.makeBinPath [
+  postInstall =
+    let
+      # Tools the test suite needs at runtime: their binaries must be reachable
+      # on PATH and their manual pages on MANPATH
+      runtimeDeps = [
+        acct
         acl
         attr
         bc
+        btrfs-progs
+        checkbashisms # xfs mainteiner test
+        duperemove
         e2fsprogs
+        f2fs-tools
+        file
+        findutils
         fio
         gawk
+        indent
         keyutils
+        killall
         libcap
         lvm2
+        man
+        openssl
         perl
         procps
-        killall
+        python3Minimal # xfs/818 aka xfs_protofile
         quota
+        thin-provisioning-tools
         util-linux
         which
+        xfsdump
         xfsprogs
-      ]
-    }:$PATH
-    exec ./check "$@"
-  '';
+      ];
+    in
+    ''
+      patchShebangs $out/lib/xfstests
+
+      # The tests look up files relative to the working directory, so run
+      # check from the installation directory
+      makeBinaryWrapper $out/lib/xfstests/check $out/bin/xfstests-check \
+        --chdir $out/lib/xfstests \
+        --prefix PATH : ${lib.makeBinPath runtimeDeps} \
+        --prefix MANPATH : ${lib.makeSearchPathOutput "man" "share/man" runtimeDeps}
+    '';
+
   passthru.updateScript = writeShellScript "update-xfstests" ''
     set -euo pipefail
     export PATH=${
