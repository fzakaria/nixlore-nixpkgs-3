From: "David McFarland" <corngood@corngood.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dotnetCorePackages.dotnet_{10..11}.vmr: use system libraries
Date: Thu, 17 Dec 2026 19:59:15 +0000
Message-ID: <603906.patch.f5d25132df2b@nixpkgs.nixlore.dev>
In-Reply-To: <603906@nixpkgs.nixlore.dev>
References: <603906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603906/commits/f5d25132df2ba2318ff70d4a7d83113b59682b5c
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/dotnet/source/vmr.nix           | 59 +++++++++++++++----
 1 file changed, 48 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/source/vmr.nix b/pkgs/development/compilers/dotnet/source/vmr.nix
index 12629ff6fd57..45be4261e2b8 100644
--- a/pkgs/development/compilers/dotnet/source/vmr.nix
+++ b/pkgs/development/compilers/dotnet/source/vmr.nix
@@ -1,8 +1,8 @@
 {
   llvmPackages_20,
   lib,
+  fetchFromGitHub,
   fetchurl,
-  fetchpatch2,
   dotnetCorePackages,
   jq,
   curl,
@@ -33,6 +33,9 @@
   runCommand,
   pkgsBuildHost,
   sigtool,
+  libunwind,
+  rapidjson,
+  zstd,
 
   baseName ? "dotnet",
   bootstrapSdk,
@@ -64,6 +67,27 @@ let
 
   _icu = if isDarwin then darwin.ICU else icu;
 
+  _libunwind =
+    if isDarwin then
+      libunwind
+    else
+      libunwind.overrideAttrs (
+        old:
+        if (lib.versionAtLeast old.version "1.10") then
+          lib.warn "dotnet/source/vmr: using original libunwind. override can be removed" { }
+        else
+          rec {
+            version = "1.10.0-rc2";
+
+            src = fetchFromGitHub {
+              owner = "libunwind";
+              repo = "libunwind";
+              tag = "v${version}";
+              hash = "sha256-v1gWgy3IZfWGdhyOHKvSYlBrohN2DNtUgOJNVxdxOak=";
+            };
+          }
+      );
+
   version = release;
 
   runtimeDeps =
@@ -80,6 +104,13 @@ let
     ]
     ++ lib.optionals hostPlatform.isDarwin [
       krb5
+    ]
+    ++ lib.optionals (lib.versionAtLeast version "10") [
+      _libunwind
+      rapidjson
+    ]
+    ++ lib.optionals (lib.versionAtLeast version "11") [
+      zstd
     ];
 
 in
@@ -262,15 +293,21 @@ stdenv.mkDerivation {
         "'\$(UseSystemBrotli)' != 'false' and Exists('\$(IlcSdkPath)nonportable.txt')" \
         "'\$(UseSystemBrotli)' != 'false'"
     ''
-    + lib.optionalString (lib.versionAtLeast version "9") ''
-      # apps that publish with NativeAOT link brotli from nixpkgs
-      substituteInPlace \
-        src/runtime/src/coreclr/nativeaot/BuildIntegration/Microsoft.NETCore.Native.Unix.targets \
-        --replace-fail \
-        '<LinkerArg Include="-Wl,--as-needed"' \
-        '<LinkerArg Include="-L${lib.getLib brotli}/lib;-Wl,-rpath,${lib.getLib brotli}/lib" />
-        <LinkerArg Include="-Wl,--as-needed"'
-    ''
+    + lib.optionalString (lib.versionAtLeast version "9") (
+      let
+        libs = [ brotli ] ++ lib.optional (lib.versionAtLeast version "11") zstd;
+        args = lib.concatMapStringsSep "," (p: "-L${lib.getLib p}/lib;-Wl,-rpath,${lib.getLib p}/lib") libs;
+      in
+      ''
+        # apps that publish with NativeAOT link brotli from nixpkgs
+        substituteInPlace \
+          src/runtime/src/coreclr/nativeaot/BuildIntegration/Microsoft.NETCore.Native.Unix.targets \
+          --replace-fail \
+          '<LinkerArg Include="-Wl,--as-needed"' \
+          '<LinkerArg Include="${args}" />
+          <LinkerArg Include="-Wl,--as-needed"'
+      ''
+    )
   )
   + lib.optionalString (lib.versionAtLeast version "9" && hasRuntime) (
     ''
@@ -515,7 +552,7 @@ stdenv.mkDerivation {
   ]
   ++ lib.optionals (lib.versionAtLeast version "10" && hasRuntime) [
     "--with-system-libs"
-    "brotli"
+    "all"
   ]
   # https://github.com/dotnet/source-build/issues/5521
   ++ lib.optionals (version == "11.0.0-preview.2") [
