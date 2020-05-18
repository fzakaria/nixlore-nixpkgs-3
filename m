From: "Ryan Trinkle" <ryan@trinkle.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] find-libs: extract from stage-1 and turn into its own package
Date: Mon, 18 May 2020 14:25:35 +0000
Message-ID: <88070.patch.a9a141a10f32@nixpkgs.nixlore.dev>
In-Reply-To: <88070@nixpkgs.nixlore.dev>
References: <88070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88070/commits/a9a141a10f32691228ae7668e571359f2aaf82e4
X-GitHub-Login: ryantrinkle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/stage-1.nix         | 54 +------------------
 .../tools/misc/find-libs/default.nix          | 52 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 55 insertions(+), 53 deletions(-)
 create mode 100644 pkgs/development/tools/misc/find-libs/default.nix

diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
index dfd158e2d75f..c047cfc53c55 100644
--- a/nixos/modules/system/boot/stage-1.nix
+++ b/nixos/modules/system/boot/stage-1.nix
@@ -25,63 +25,11 @@ let
     allowMissing = true;
   };
 
-
   # The initrd only has to mount `/` or any FS marked as necessary for
   # booting (such as the FS containing `/nix/store`, or an FS needed for
   # mounting `/`, like `/` on a loopback).
   fileSystems = filter utils.fsNeededForBoot config.system.build.fileSystems;
 
-  # A utility for enumerating the shared-library dependencies of a program
-  findLibs = pkgs.buildPackages.writeShellScriptBin "find-libs" ''
-    set -euo pipefail
-
-    declare -A seen
-    declare -a left
-
-    patchelf="${pkgs.buildPackages.patchelf}/bin/patchelf"
-
-    function add_needed {
-      rpath="$($patchelf --print-rpath $1)"
-      dir="$(dirname $1)"
-      for lib in $($patchelf --print-needed $1); do
-        left+=("$lib" "$rpath" "$dir")
-      done
-    }
-
-    add_needed $1
-
-    while [ ''${#left[@]} -ne 0 ]; do
-      next=''${left[0]}
-      rpath=''${left[1]}
-      ORIGIN=''${left[2]}
-      left=("''${left[@]:3}")
-      if [ -z ''${seen[$next]+x} ]; then
-        seen[$next]=1
-
-        # Ignore the dynamic linker which for some reason appears as a DT_NEEDED of glibc but isn't in glibc's RPATH.
-        case "$next" in
-          ld*.so.?) continue;;
-        esac
-
-        IFS=: read -ra paths <<< $rpath
-        res=
-        for path in "''${paths[@]}"; do
-          path=$(eval "echo $path")
-          if [ -f "$path/$next" ]; then
-              res="$path/$next"
-              echo "$res"
-              add_needed "$res"
-              break
-          fi
-        done
-        if [ -z "$res" ]; then
-          echo "Couldn't satisfy dependency $next" >&2
-          exit 1
-        fi
-      fi
-    done
-  '';
-
   # Some additional utilities needed in stage 1, like mount, lvm, fsck
   # etc.  We don't want to bring in all of those packages, so we just
   # copy what we need.  Instead of using statically linked binaries,
@@ -160,7 +108,7 @@ let
       # Copy all of the needed libraries
       find $out/bin $out/lib -type f | while read BIN; do
         echo "Copying libs for executable $BIN"
-        for LIB in $(${findLibs}/bin/find-libs $BIN); do
+        for LIB in $(${pkgs.buildPackages.find-libs}/bin/find-libs $BIN); do
           TGT="$out/lib/$(basename $LIB)"
           if [ ! -f "$TGT" ]; then
             SRC="$(readlink -e $LIB)"
diff --git a/pkgs/development/tools/misc/find-libs/default.nix b/pkgs/development/tools/misc/find-libs/default.nix
new file mode 100644
index 000000000000..c8593839e319
--- /dev/null
+++ b/pkgs/development/tools/misc/find-libs/default.nix
@@ -0,0 +1,52 @@
+# A utility for enumerating the shared-library dependencies of a program
+{ writeShellScriptBin, patchelf }:
+
+writeShellScriptBin "find-libs" ''
+  set -euo pipefail
+
+  declare -A seen
+  declare -a left
+
+  patchelf="${patchelf}/bin/patchelf"
+
+  function add_needed {
+    rpath="$($patchelf --print-rpath $1)"
+    dir="$(dirname $1)"
+    for lib in $($patchelf --print-needed $1); do
+      left+=("$lib" "$rpath" "$dir")
+    done
+  }
+
+  add_needed $1
+
+  while [ ''${#left[@]} -ne 0 ]; do
+    next=''${left[0]}
+    rpath=''${left[1]}
+    ORIGIN=''${left[2]}
+    left=("''${left[@]:3}")
+    if [ -z ''${seen[$next]+x} ]; then
+      seen[$next]=1
+
+      # Ignore the dynamic linker which for some reason appears as a DT_NEEDED of glibc but isn't in glibc's RPATH.
+      case "$next" in
+        ld*.so.?) continue;;
+      esac
+
+      IFS=: read -ra paths <<< $rpath
+      res=
+      for path in "''${paths[@]}"; do
+        path=$(eval "echo $path")
+        if [ -f "$path/$next" ]; then
+            res="$path/$next"
+            echo "$res"
+            add_needed "$res"
+            break
+        fi
+      done
+      if [ -z "$res" ]; then
+        echo "Couldn't satisfy dependency $next" >&2
+        exit 1
+      fi
+    fi
+  done
+''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 51dec492b21e..d91d27c4ac2d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -290,6 +290,8 @@ in
 
   fetchMavenArtifact = callPackage ../build-support/fetchmavenartifact { };
 
+  find-libs = callPackage ../development/tools/misc/find-libs { };
+
   prefer-remote-fetch = import ../build-support/prefer-remote-fetch;
 
   global-platform-pro = callPackage ../development/tools/global-platform-pro/default.nix { };
