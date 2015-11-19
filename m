From: "Fabian Schmitthenner" <development@schmitthenner.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix wrapper script
Date: Thu, 19 Nov 2015 04:23:25 +0000
Message-ID: <11139.patch.46d6b61185cf@nixpkgs.nixlore.dev>
In-Reply-To: <11139@nixpkgs.nixlore.dev>
References: <11139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11139/commits/46d6b61185cf710cef44cef0e7c8af8b864a3112
X-GitHub-Login: fkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gcc/4.9/default.nix |  1 +
 pkgs/development/tools/misc/gdb/wrapper.nix    | 12 ++++++++++--
 2 files changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/gcc/4.9/default.nix b/pkgs/development/compilers/gcc/4.9/default.nix
index 13154ddd27a6..581e504abcce 100644
--- a/pkgs/development/compilers/gcc/4.9/default.nix
+++ b/pkgs/development/compilers/gcc/4.9/default.nix
@@ -1,3 +1,4 @@
+
 { stdenv, fetchurl, noSysDirs
 , langC ? true, langCC ? true, langFortran ? false
 , langObjC ? stdenv.isDarwin
diff --git a/pkgs/development/tools/misc/gdb/wrapper.nix b/pkgs/development/tools/misc/gdb/wrapper.nix
index 6d01f54106d4..1e743c5ae83a 100644
--- a/pkgs/development/tools/misc/gdb/wrapper.nix
+++ b/pkgs/development/tools/misc/gdb/wrapper.nix
@@ -9,10 +9,18 @@ stdenv.mkDerivation {
   phases = "installPhase fixupPhase";
   installPhase = ''
     mkdir -p $out/share/gdb/system-gdbinit
-    echo add-auto-load-safe-path ${lib.concatStringsSep ":" safePaths} > $out/share/gdb/system-gdbinit/safePaths.py
+    allSafePaths=${lib.concatStringsSep ":" safePaths}
+    for safePath in ${lib.concatStringsSep " " safePaths}; do
+      if [ -e $safePath/nix-support/propagated-user-env-packages ]; then
+        for package in $(cat $safePath/nix-support/propagated-user-env-packages); do
+          allSafePaths=$allSafePaths:$package
+        done
+      fi
+    done
+    echo add-auto-load-safe-path $allSafePaths > $out/share/gdb/system-gdbinit/safePaths
     makeWrapper "${gdb}/bin/gdb" \
       "$out/bin/gdb" \
-      --add-flags -x $out/share/gdb/system/gdbinit/safePaths.py
+      --add-flags "-x $out/share/gdb/system-gdbinit/safePaths"
     '';
   meta = gdb.meta;
 }
