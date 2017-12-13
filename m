From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/20] haskell: generic builder produces working binaries with separate outputs
Date: Wed, 13 Dec 2017 10:19:48 +0000
Message-ID: <32629.patch.0e447b10e93b@nixpkgs.nixlore.dev>
In-Reply-To: <32629@nixpkgs.nixlore.dev>
References: <32629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32629/commits/0e447b10e93b4eb9d81ea75da84763af6d99c96e
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sadly on darwin, we always create links file in $lib to workaround
sierra linker limit. This means we have to always create the lib output
even if isLibrary is false.

Moreover, binaries in $bin reference $out even if references files
don't exist. Probably needs fixing in GHC itself. generic-builder
for now just dereferences $bin to $out. This is fragile if a package
uses custom setup.
---
 pkgs/development/haskell-modules/generic-builder.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index 0091185175dc..568068004bd0 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -114,7 +114,7 @@ let
                    '';
 
   hasActiveLibrary = isLibrary && (enableStaticLibraries || enableSharedLibraries || enableLibraryProfiling);
-  hasLibOutput = enableSeparateLibOutput && hasActiveLibrary;
+  hasLibOutput = enableSeparateLibOutput && (hasActiveLibrary || stdenv.isDarwin);
   libDir = if hasLibOutput then "$lib/lib/${ghc.name}" else "$out/lib/${ghc.name}";
   binDir = if enableSeparateBinOutput then "$bin/bin" else "$out/bin";
   libexecDir = if enableSeparateBinOutput then "$libexec/bin" else "$out/libexec";
@@ -492,6 +492,15 @@ stdenv.mkDerivation ({
     ${optionalString enableSeparateBinOutput "mkdir -p ${binDir} ${libexecDir}"}
     ${optionalString enableSeparateEtcOutput "mkdir -p ${etcDir}"}
 
+    ${optionalString (stdenv.isDarwin && enableSeparateBinOutput && ! hasLibOutput) ''
+      find ${binDir} -type f -exec \
+        remove-references-to -t "$out/lib" {} \;
+    ''}
+    ${optionalString (stdenv.isDarwin && enableSeparateBinOutput && ! enableSeparateDataOutput) ''
+      find ${binDir} -type f -exec \
+        remove-references-to -t "$out/share" {} \;
+    ''}
+
     runHook postInstall
   '';
 
