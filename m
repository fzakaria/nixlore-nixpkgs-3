From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/20] haskell generic builder: avoid redundant lib output on darwin
Date: Wed, 13 Dec 2017 10:20:00 +0000
Message-ID: <32629.patch.709289bfed79@nixpkgs.nixlore.dev>
In-Reply-To: <32629@nixpkgs.nixlore.dev>
References: <32629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32629/commits/709289bfed796975449454aa2531d225052df72b
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The purpose here is to address the failure mode where $lib is not
created. Additionally this reduces the number of store paths and
nars.
---
 .../haskell-modules/generic-builder.nix         | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index 49fc45bfb627..0e0d78ed3857 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -115,7 +115,7 @@ let
 
   hasActiveLibrary = isLibrary && (enableStaticLibraries || enableSharedLibraries || enableLibraryProfiling);
 
-  hasLibOutput = enableSeparateLibOutput && (hasActiveLibrary || stdenv.isDarwin);
+  hasLibOutput = enableSeparateLibOutput && hasActiveLibrary;
   libDir = if hasLibOutput then "$lib/lib/${ghc.name}" else "$out/lib/${ghc.name}";
   binDir = if enableSeparateBinOutput then "$bin/bin" else "$out/bin";
   libexecDir = if enableSeparateBinOutput then "$libexec/bin" else "$out/libexec";
@@ -123,6 +123,17 @@ let
   docDir = "${if enableSeparateDocOutput then "$doc" else "$out"}/share/doc/" + pname + "-" + version;
   dataDir = if enableSeparateDataOutput then "$data/share/${ghc.name}" else "$out/share/${ghc.name}";
 
+  # Directory for the darwin links hack
+  dynamicLinksDir =
+    if hasActiveLibrary
+    then "${libDir}/links"
+    else if enableSeparateBinOutput
+         then # Can't use $out because of the resulting store cycle.
+              # The links can be considered to be an implementation
+              # detail of the executables.
+              "$bin/lib/links"
+         else "$out/lib/links";
+
   # We cannot enable -j<n> parallelism for libraries because GHC is far more
   # likely to generate a non-determistic library ID in that case. Further
   # details are at <https://github.com/peti/ghc-library-id-bug>.
@@ -321,14 +332,14 @@ stdenv.mkDerivation ({
   ''
   # only use the links hack if we're actually building dylibs. otherwise, the
   # "dynamic-library-dirs" point to nonexistent paths, and the ln command becomes
-  # "ln -s $out/lib/links", which tries to recreate the links dir and fails
+  # "ln -s $dynamicLinksDir", which tries to recreate the links dir and fails
   + (optionalString (stdenv.isDarwin && (enableSharedLibraries || enableSharedExecutables)) ''
     # Work around a limit in the macOS Sierra linker on the number of paths
     # referenced by any one dynamic library:
     #
     # Create a local directory with symlinks of the *.dylib (macOS shared
     # libraries) from all the dependencies.
-    local dynamicLinksDir="${libDir}/links"
+    local dynamicLinksDir="${dynamicLinksDir}"
     mkdir -p $dynamicLinksDir
     for d in $(grep dynamic-library-dirs "$packageConfDir/"*|awk '{print $2}'|sort -u); do
       ln -s "$d/"*.dylib $dynamicLinksDir
