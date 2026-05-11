From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] cc-wrapper: inherit lib functions into global scope
Date: Mon, 11 May 2026 20:14:53 +0000
Message-ID: <519141.patch.c0fc24aeadf3@nixpkgs.nixlore.dev>
In-Reply-To: <519141@nixpkgs.nixlore.dev>
References: <519141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519141/commits/c0fc24aeadf32cd0a891636a68d2f716c81d0566
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/cc-wrapper/default.nix | 29 ++++++++++-------------
 1 file changed, 13 insertions(+), 16 deletions(-)

diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index 96671a6ea383..dd6976bd5f2a 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -92,23 +92,23 @@ let
     escapeShellArgs
     getBin
     getDev
+    getExe
+    getExe'
     getLib
     getName
     getVersion
-    hasPrefix
     mapAttrsToList
     optional
     optionalAttrs
     optionals
     optionalString
     removePrefix
-    removeSuffix
     replaceStrings
     toList
     versionAtLeast
     ;
 
-  inherit (stdenvNoCC) buildPlatform hostPlatform targetPlatform;
+  inherit (stdenvNoCC) hostPlatform targetPlatform;
 
   includeFortifyHeaders' =
     if includeFortifyHeaders != null then
@@ -131,9 +131,6 @@ let
   cc_solib =
     optionalString (!nativeTools) (getLib cc)
     + optionalString (targetPlatform != hostPlatform) "/${targetPlatform.config}";
-  cc_bin =
-    optionalString (!nativeTools) (getBin cc)
-    + optionalString (targetPlatform != hostPlatform) "/${targetPlatform.config}";
 
   # The wrapper scripts use 'cat' and 'grep', so we may need coreutils.
   coreutils_bin = optionalString (!nativeTools) (getBin coreutils);
@@ -145,7 +142,7 @@ let
   # unstable implementation detail, however.
   suffixSalt =
     replaceStrings [ "-" "." ] [ "_" "_" ] targetPlatform.config
-    + lib.optionalString (targetPlatform.isDarwin && targetPlatform.isStatic) "_static";
+    + optionalString (targetPlatform.isDarwin && targetPlatform.isStatic) "_static";
 
   useGccForLibs =
     useCcForLibs
@@ -522,7 +519,7 @@ stdenvNoCC.mkDerivation {
 
     include() {
       printf -- '%s %s\n' "$1" "$2"
-      ${lib.optionalString useMacroPrefixMap ''
+      ${optionalString useMacroPrefixMap ''
         local scrubbed="$NIX_STORE/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-''${2#"$NIX_STORE"/*-}"
         printf -- '-fmacro-prefix-map=%s=%s\n' "$2" "$scrubbed"
       ''}
@@ -764,7 +761,7 @@ stdenvNoCC.mkDerivation {
         done
       ''
       + optionalString (libc.w32api or null != null) ''
-        include "${systemIncludeFlag}" "${lib.getDev libc.w32api}${
+        include "${systemIncludeFlag}" "${getDev libc.w32api}${
           libc.incdir or "/include/w32api"
         }" >> $out/nix-support/libc-cflags
       ''
@@ -931,7 +928,7 @@ stdenvNoCC.mkDerivation {
 
     # For clang, this is handled in add-clang-cc-cflags-before.sh
     + optionalString (!isClang && machineFlags != [ ]) ''
-      printf "%s\n" ${lib.escapeShellArgs machineFlags} >> $out/nix-support/cc-cflags-before
+      printf "%s\n" ${escapeShellArgs machineFlags} >> $out/nix-support/cc-cflags-before
     ''
 
     # TODO: categorize these and figure out a better place for them
@@ -1022,14 +1019,14 @@ stdenvNoCC.mkDerivation {
 
     # for substitution in utils.bash
     # TODO(@sternenseemann): invent something cleaner than passing in "" in case of absence
-    expandResponseParams = lib.optionalString (expand-response-params != "") (
-      lib.getExe expand-response-params
+    expandResponseParams = optionalString (expand-response-params != "") (
+      getExe expand-response-params
     );
     # TODO(@sternenseemann): rename env var via stdenv rebuild
     shell = getBin runtimeShell + runtimeShell.shellPath or "";
     gnugrep_bin = optionalString (!nativeTools) gnugrep;
-    rm = if nativeTools then "rm" else lib.getExe' coreutils "rm";
-    mktemp = if nativeTools then "mktemp" else lib.getExe' coreutils "mktemp";
+    rm = if nativeTools then "rm" else getExe' coreutils "rm";
+    mktemp = if nativeTools then "mktemp" else getExe' coreutils "mktemp";
     # stdenv.cc.cc should not be null and we have nothing better for now.
     # if the native impure bootstrap is gotten rid of this can become `inherit cc;` again.
     cc = optionalString (!nativeTools) cc;
@@ -1040,8 +1037,8 @@ stdenvNoCC.mkDerivation {
     default_hardening_flags_str = toString defaultHardeningFlags;
     inherit useMacroPrefixMap;
     # These will become empty strings when not targeting Darwin.
-    darwinMinVersion = lib.optionalString targetPlatform.isDarwin targetPlatform.darwinMinVersion;
-    darwinMinVersionVariable = lib.optionalString targetPlatform.isDarwin targetPlatform.darwinMinVersionVariable;
+    darwinMinVersion = optionalString targetPlatform.isDarwin targetPlatform.darwinMinVersion;
+    darwinMinVersionVariable = optionalString targetPlatform.isDarwin targetPlatform.darwinMinVersionVariable;
     # Wrapped compilers should do something useful even when no SDK is provided at `DEVELOPER_DIR`.
     ${if stdenvNoCC.targetPlatform.isDarwin && apple-sdk != null then "fallback_sdk" else null} =
       apple-sdk.__spliced.buildTarget or apple-sdk;
