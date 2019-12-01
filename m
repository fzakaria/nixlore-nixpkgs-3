From: "Tmplt" <tmplt@dragons.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] gdb: configure a safe path instead of wrapping
Date: Sun, 01 Dec 2019 17:57:45 +0000
Message-ID: <74795.patch.a3e008420e8d@nixpkgs.nixlore.dev>
In-Reply-To: <74795@nixpkgs.nixlore.dev>
References: <74795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74795/commits/a3e008420e8d04d8b444272640deee52ef0dac8f
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/gdb/default.nix |  1 +
 pkgs/development/tools/misc/gdb/wrapper.nix | 31 ---------------------
 pkgs/top-level/all-packages.nix             |  4 +--
 3 files changed, 2 insertions(+), 34 deletions(-)
 delete mode 100644 pkgs/development/tools/misc/gdb/wrapper.nix

diff --git a/pkgs/development/tools/misc/gdb/default.nix b/pkgs/development/tools/misc/gdb/default.nix
index e990cb683e7d..10afc8d421e4 100644
--- a/pkgs/development/tools/misc/gdb/default.nix
+++ b/pkgs/development/tools/misc/gdb/default.nix
@@ -70,6 +70,7 @@ stdenv.mkDerivation rec {
     "--with-gmp=${gmp.dev}"
     "--with-mpfr=${mpfr.dev}"
     "--with-expat" "--with-libexpat-prefix=${expat.dev}"
+    "--with-auto-load-safe-path=${stdenv.cc.cc.lib}"
   ] ++ stdenv.lib.optional (!pythonSupport) "--without-python";
 
   postInstall =
diff --git a/pkgs/development/tools/misc/gdb/wrapper.nix b/pkgs/development/tools/misc/gdb/wrapper.nix
deleted file mode 100644
index 2313b0b897a8..000000000000
--- a/pkgs/development/tools/misc/gdb/wrapper.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{ stdenv, lib, makeWrapper, gdb-unwrapped, safePaths }:
-
-let
-  gdb = gdb-unwrapped;
-in
-  stdenv.mkDerivation {
-    name = gdb.name;
-    nativeBuildInputs = [ makeWrapper ];
-    propagatedUserEnvPkgs = [ gdb ];
-    phases = "installPhase fixupPhase";
-
-    # Find all gdb plugins in `safePaths` and
-    # mark these files as safe to load.
-    installPhase = ''
-      mkdir -p $out/share/gdb
-      initScript=$out/share/gdb/gdbinit
-      touch $initScript
-
-      for safePath in ${lib.concatStringsSep " " safePaths}; do
-        for plugin in $(find $safePath | grep -- '.*-gdb.*'); do
-          echo add-auto-load-safe-path $plugin >> $initScript
-        done
-      done
-
-      makeWrapper "${gdb}/bin/gdb" \
-        "$out/bin/gdb" \
-        --add-flags "-x $initScript"
-    '';
-
-    meta = gdb.meta;
-  }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5cad0c64d131..d04fcbb89780 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10471,9 +10471,7 @@ in
 
   bashdb = callPackage ../development/tools/misc/bashdb { };
 
-  gdb = callPackage ../development/tools/misc/gdb/wrapper.nix { safePaths = [ stdenv.cc.cc.lib ]; };
-
-  gdb-unwrapped = callPackage ../development/tools/misc/gdb {
+  gdb = callPackage ../development/tools/misc/gdb {
     guile = null;
   };
 
