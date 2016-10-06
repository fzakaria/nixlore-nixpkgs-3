From: "dipinhora" <dipin@sendence.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] cc-wrapper: Set DYLD_LIBRARY_PATH to override libLTO from version of llvm that clang is for.
Date: Thu, 06 Oct 2016 22:15:01 +0000
Message-ID: <19312.patch.96150c5f76e9@nixpkgs.nixlore.dev>
In-Reply-To: <19312@nixpkgs.nixlore.dev>
References: <19312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19312/commits/96150c5f76e90d619add72fdeb0f5c73af8ab3cf
X-GitHub-Login: dipinhora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/cc-wrapper/default.nix   | 6 +++++-
 pkgs/build-support/cc-wrapper/ld-wrapper.sh | 7 +++++++
 2 files changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index 8a746ea016ef..2f0ab7cfadd5 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -10,6 +10,7 @@
 , zlib ? null, extraPackages ? [], extraBuildCommands ? ""
 , dyld ? null # TODO: should this be a setup-hook on dyld?
 , isGNU ? false, isClang ? cc.isClang or false, gnugrep ? null
+, llvm ? null
 }:
 
 with stdenv.lib;
@@ -22,6 +23,8 @@ assert !nativeLibc -> libc != null;
 # For ghdl (the vhdl language provider to gcc) we need zlib in the wrapper.
 assert cc.langVhdl or false -> zlib != null;
 
+assert llvm != null -> isClang;
+
 let
 
   ccVersion = (builtins.parseDrvName cc.name).version;
@@ -30,6 +33,7 @@ let
   libc_bin = if nativeLibc then null else getBin libc;
   libc_dev = if nativeLibc then null else getDev libc;
   libc_lib = if nativeLibc then null else getLib libc;
+  llvm_lib = if llvm != null then getLib llvm else "";
   cc_solib = getLib cc;
   binutils_bin = if nativeTools then "" else getBin binutils;
   # The wrapper scripts use 'cat' and 'grep', so we may need coreutils.
@@ -43,7 +47,7 @@ stdenv.mkDerivation {
 
   preferLocalBuild = true;
 
-  inherit cc shell libc_bin libc_dev libc_lib binutils_bin coreutils_bin;
+  inherit cc shell libc_bin libc_dev libc_lib llvm_lib binutils_bin coreutils_bin;
   gnugrep_bin = if nativeTools then "" else gnugrep;
 
   passthru = { inherit libc nativeTools nativeLibc nativePrefix isGNU isClang; };
diff --git a/pkgs/build-support/cc-wrapper/ld-wrapper.sh b/pkgs/build-support/cc-wrapper/ld-wrapper.sh
index 44d9a047936a..39cc725a0b6a 100644
--- a/pkgs/build-support/cc-wrapper/ld-wrapper.sh
+++ b/pkgs/build-support/cc-wrapper/ld-wrapper.sh
@@ -167,6 +167,9 @@ if [ "$NIX_SET_BUILD_ID" = 1 ]; then
     fi
 fi
 
+if [ -n "@llvm_lib@" ]; then
+  export DYLD_LIBRARY_PATH="@llvm_lib@/lib:$DYLD_LIBRARY_PATH"
+fi
 
 # Optionally print debug info.
 if [ -n "$NIX_DEBUG" ]; then
@@ -178,6 +181,10 @@ if [ -n "$NIX_DEBUG" ]; then
   for i in ${extra[@]}; do
       echo "  $i" >&2
   done
+  if [ -n "@llvm_lib@" ]; then
+    echo "DYLD_LIBRARY_PATH variable for @prog@:" >&2
+    echo "  $DYLD_LIBRARY_PATH" >&2
+  fi
 fi
 
 if [ -n "$NIX_LD_WRAPPER_EXEC_HOOK" ]; then
