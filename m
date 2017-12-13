From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/20] haskell generic builder: make robust against missing lib directory
Date: Wed, 13 Dec 2017 10:19:56 +0000
Message-ID: <32629.patch.9027a6906d35@nixpkgs.nixlore.dev>
In-Reply-To: <32629@nixpkgs.nixlore.dev>
References: <32629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32629/commits/9027a6906d35af9c3bbacca475e5624e9c6a1222
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin builds always have a lib *output* but may not produce a lib
*directory* inside of it when they are not library packages and
the executable does not require dylibs for circumventing Sierra
linker limits.
---
 .../haskell-modules/generic-builder.nix            | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index 2acbda46c688..fb3f8e6e5868 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -114,6 +114,7 @@ let
                    '';
 
   hasActiveLibrary = isLibrary && (enableStaticLibraries || enableSharedLibraries || enableLibraryProfiling);
+
   hasLibOutput = enableSeparateLibOutput && (hasActiveLibrary || stdenv.isDarwin);
   libDir = if hasLibOutput then "$lib/lib/${ghc.name}" else "$out/lib/${ghc.name}";
   binDir = if enableSeparateBinOutput then "$bin/bin" else "$out/bin";
@@ -475,17 +476,20 @@ stdenv.mkDerivation ({
     # If we don't have separate docs, we have to patch out the ref to
     # docs in package conf. This will likely break Haddock
     # cross-package links but is necessary to break store cycle…
-    find ${libDir}/ -type f -name '*.conf' -exec \
-      remove-references-to -t ${docDir} "{}" \;
+    if [ -d ${libDir} ]; then
+      find ${libDir}/ -type f -name '*.conf' -exec \
+        remove-references-to -t ${docDir} "{}" \;
+    fi
     ''}
 
     ${optionalString (hasLibOutput && ! enableSeparateDataOutput) ''
     # Just like for doc output path in $out potentially landing in
     # *.conf, we have to also remove the data directory so that it
     # doesn't appear under data-dir field creating a cycle.
-    find ${libDir}/ -type f -exec echo Removing ${dataDir} refs from "{}" \;
-    find ${libDir}/ -type f -name '*.conf' -exec \
-      remove-references-to -t ${dataDir} "{}" \;
+    if [ -d ${libDir} ]; then
+      find ${libDir}/ -type f -name '*.conf' -exec \
+        remove-references-to -t ${dataDir} "{}" \;
+    fi
     ''}
 
     ${optionalString enableSeparateDataOutput "mkdir -p ${dataDir}"}
