From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] verifast: fix finding its data files on darwin
Date: Wed, 16 Dec 2026 11:55:10 +0000
Message-ID: <603162.patch.a3402086dd9a@nixpkgs.nixlore.dev>
In-Reply-To: <603162@nixpkgs.nixlore.dev>
References: <603162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603162/commits/a3402086dd9ae714b5c43f825298a4b2a1470f70
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ve/verifast/package.nix | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ve/verifast/package.nix b/pkgs/by-name/ve/verifast/package.nix
index a329d613238c..9c0df3437742 100644
--- a/pkgs/by-name/ve/verifast/package.nix
+++ b/pkgs/by-name/ve/verifast/package.nix
@@ -4,6 +4,7 @@
   fetchurl,
   autoPatchelfHook,
   darwin,
+  makeBinaryWrapper,
 }:
 
 let
@@ -35,7 +36,10 @@ stdenv.mkDerivation (
 
     nativeBuildInputs =
       lib.optional stdenv.hostPlatform.isLinux autoPatchelfHook
-      ++ lib.optional stdenv.hostPlatform.isDarwin darwin.sigtool;
+      ++ lib.optionals stdenv.hostPlatform.isDarwin [
+        darwin.sigtool
+        makeBinaryWrapper
+      ];
 
     buildInputs = lib.optional stdenv.hostPlatform.isLinux (lib.getLib stdenv.cc.cc);
 
@@ -56,7 +60,6 @@ stdenv.mkDerivation (
       install_name_tool -change '@executable_path/../lib/libz3.dylib' $out/lib/libz3.dylib $out/libexec/verifast
 
       install_name_tool -change libz3.dylib $out/lib/libz3.dylib $out/libexec/vfide-core
-      ln -s $out/libexec/vfide-core $out/bin/vfide-core
 
       for f in $out/libexec/vfide-core $out/lib/*.dylib; do
           for old in `otool -L $f | fgrep homebrew | sed -E 's|^[[:space:]]+([^ ]+).*$|\1|g'`; do
@@ -65,14 +68,15 @@ stdenv.mkDerivation (
               codesign --force -s - $f
           done
       done
-      # include path points to $out/bin
-      ln -s $out/libexec/*.{h,gh,cfmanifest,c} $out/bin/
     '')
-    + ''
+    + (lib.optionalString stdenv.hostPlatform.isLinux ''
       ln -s $out/libexec/verifast $out/bin/verifast
-    ''
+    '')
+    # On darwin, VeriFast looks for its data files (headers, specs, VERSION)
+    # next to the path it is started from, without resolving symlinks
     + (lib.optionalString stdenv.hostPlatform.isDarwin ''
-      ln -s $out/libexec/vfide    $out/bin/vfide
+      makeBinaryWrapper $out/libexec/verifast $out/bin/verifast
+      makeBinaryWrapper $out/libexec/vfide $out/bin/vfide
     '');
 
     meta = {
