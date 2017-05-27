From: "Daiderd Jordan" <daiderd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cc-wrapper: propagate all outputs from cc
Date: Sat, 27 May 2017 12:06:47 +0000
Message-ID: <26153.patch.02492ed5e9c7@nixpkgs.nixlore.dev>
In-Reply-To: <26153@nixpkgs.nixlore.dev>
References: <26153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26153/commits/02492ed5e9c7a269be25a4e7ecd8072bdc2d23a9
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/cc-wrapper/default.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index 95c6bee3cc77..0f8cf8d9948d 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -27,6 +27,8 @@ let
   ccVersion = (builtins.parseDrvName cc.name).version;
   ccName = (builtins.parseDrvName cc.name).name;
 
+  ccExtraOutputs = filter (name: name != "out") (cc.outputs or []);
+
   libc_bin = if nativeLibc then null else getBin libc;
   libc_dev = if nativeLibc then null else getDev libc;
   libc_lib = if nativeLibc then null else getLib libc;
@@ -36,7 +38,7 @@ let
   coreutils_bin = if nativeTools then "" else getBin coreutils;
 in
 
-stdenv.mkDerivation {
+stdenv.mkDerivation ({
   name =
     (if name != "" then name else ccName + "-wrapper") +
     (if cc != null && ccVersion != "" then "-" + ccVersion else "");
@@ -155,9 +157,9 @@ stdenv.mkDerivation {
       ldPath="${binutils_bin}/bin"
 
       # Propagate the wrapped cc so that if you install the wrapper,
-      # you get tools like gcov, the manpages, etc. as well (including
+      # you get tools like gcov, etc. as well (including
       # for binutils and Glibc).
-      echo ${cc} ${cc.man or ""} ${binutils_bin} ${libc_bin} > $out/nix-support/propagated-user-env-packages
+      echo ${cc} ${binutils_bin} ${libc_bin} > $out/nix-support/propagated-user-env-packages
 
       echo ${toString extraPackages} > $out/nix-support/propagated-native-build-inputs
     ''
@@ -169,6 +171,10 @@ stdenv.mkDerivation {
       wrap ld-solaris ${./ld-solaris-wrapper.sh}
     '')
 
+    + optionalString (ccExtraOutputs != []) ''
+      ${concatMapStringsSep "\n" (name: "ln -s ${getAttr name cc} \$${name}") ccExtraOutputs}
+    ''
+
     + ''
       # Create a symlink to as (the assembler).  This is useful when a
       # cc-wrapper is installed in a user environment, as it ensures that
@@ -301,3 +307,5 @@ stdenv.mkDerivation {
         + " (wrapper script)";
     };
 }
+// optionalAttrs (ccExtraOutputs != []) { inherit (cc) outputs; }
+)
