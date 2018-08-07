From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] cc-wrapper: Use libexec to avoid polluting the path
Date: Tue, 07 Aug 2018 00:02:37 +0000
Message-ID: <44583.patch.4bf6b076c481@nixpkgs.nixlore.dev>
In-Reply-To: <44583@nixpkgs.nixlore.dev>
References: <44583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44583/commits/4bf6b076c481915f68388c608428c244398e2418
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's confusing when the linker and assembler appear to come from
cc-wrapper rather than bintools-wrapper.
---
 pkgs/build-support/cc-wrapper/add-flags.sh |  2 +-
 pkgs/build-support/cc-wrapper/default.nix  | 21 ++++++++++++++-------
 2 files changed, 15 insertions(+), 8 deletions(-)

diff --git a/pkgs/build-support/cc-wrapper/add-flags.sh b/pkgs/build-support/cc-wrapper/add-flags.sh
index 9762894607ac..f7b62da4e26f 100644
--- a/pkgs/build-support/cc-wrapper/add-flags.sh
+++ b/pkgs/build-support/cc-wrapper/add-flags.sh
@@ -26,7 +26,7 @@ for var in "${var_templates_bool[@]}"; do
 done
 
 # `-B@out@/bin' forces cc to use ld-wrapper.sh when calling ld.
-NIX_@infixSalt@_CFLAGS_COMPILE="-B@out@/bin/ $NIX_@infixSalt@_CFLAGS_COMPILE"
+NIX_@infixSalt@_CFLAGS_COMPILE="-B@out@/libexec/ $NIX_@infixSalt@_CFLAGS_COMPILE"
 
 # Export and assign separately in order that a failing $(..) will fail
 # the script.
diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index 3037557a61f5..deb74a532c59 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -134,16 +134,23 @@ stdenv.mkDerivation {
       ccPath="${cc}/bin"
     '')
 
+    # Additionally switch back to the old prefix so the C compiler picks it up with -B
     + ''
-      # Create symlinks to everything in the bintools wrapper.
-      for bbin in $bintools/bin/*; do
-        mkdir -p "$out/bin"
-        ln -s "$bbin" "$out/bin/$(basename $bbin)"
+      mkdir -p "$out/libexec"
+      for prog in ${bintools.bintools or "/nonexistent"}/bin/${bintools.bintools.inPrefix or ""}{as,ld}; do
+        prog_suffix=$(basename $prog ${optionalString (bintools.bintools.inPrefix or "" != "") "| sed 's/${bintools.bintools.inPrefix}/${inPrefix}/'"})
+        ln -s "$prog" "$out/libexec/$prog_suffix"
       done
+      for prog in $bintools/bin/*; do
+        prog_suffix=$(basename $prog | sed 's/${targetPrefix}/${inPrefix}/')
+        ln -fs "$prog" "$out/libexec/$prog_suffix"
+      done
+    ''
 
-      # We export environment variables pointing to the wrapped nonstandard
-      # cmds, lest some lousy configure script use those to guess compiler
-      # version.
+    # We export environment variables pointing to the wrapped nonstandard
+    # cmds, lest some lousy configure script use those to guess compiler
+    # version.
+    + ''
       export named_cc=${targetPrefix}cc
       export named_cxx=${targetPrefix}c++
 
