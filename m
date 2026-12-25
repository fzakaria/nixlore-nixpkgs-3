From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] smlnj: 2026.3 -> 2026.4
Date: Fri, 25 Dec 2026 23:05:02 +0000
Message-ID: <607433.patch.deaf3cf41896@nixpkgs.nixlore.dev>
In-Reply-To: <607433@nixpkgs.nixlore.dev>
References: <607433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607433/commits/deaf3cf418960ac90c4934c7119c0d8e970a2872
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smlnj/package.nix | 57 ++++++++++++++++---------------
 1 file changed, 30 insertions(+), 27 deletions(-)

diff --git a/pkgs/by-name/sm/smlnj/package.nix b/pkgs/by-name/sm/smlnj/package.nix
index a481c668c459..84439658ee06 100644
--- a/pkgs/by-name/sm/smlnj/package.nix
+++ b/pkgs/by-name/sm/smlnj/package.nix
@@ -13,37 +13,36 @@
   gawk,
   versionCheckHook,
   bashInteractive,
+  nix-update-script,
 }:
-let
-  version = "2026.3";
-  src = fetchFromGitHub {
-    owner = "smlnj";
-    repo = "smlnj";
-    tag = "v${version}";
-    fetchSubmodules = true;
-    hash = "sha256-DnKvuo+35P8npuc9hwN+eBWsOBVfTxL4mk4mzcYwBtk=";
-  };
-
-  llvm = callPackage ./llvm.nix { inherit src version; };
 
-  bootFile =
+let
+  bootFile = version:
     if stdenv.hostPlatform.isUnix && stdenv.hostPlatform.isx86_64 then
       fetchurl {
         url = "https://smlnj.cs.uchicago.edu/dist/working/${version}/boot.amd64-unix.tgz";
-        hash = "sha256-TaW+EBUPZJx5fI/rZD/RD251bS2mWd++r24SwAARopQ=";
+        hash = "sha256-OxHaKLCvsnYT/RFKNxJ4V7i1bL+6I4/etUxEin0YYMU=";
       }
     else if stdenv.hostPlatform.isUnix && stdenv.hostPlatform.isAarch64 then
       fetchurl {
         url = "https://smlnj.cs.uchicago.edu/dist/working/${version}/boot.arm64-unix.tgz";
-        hash = "sha256-54JTOkRyD3qojwH5L1hxiC/ECmzVA9OHAvb6ABZjW7o=";
+        hash = "sha256-xt6KLzdf4o0XfBkdgRYJbuJYbyBJFrP5fkQmXKwYllY=";
       }
     else
       throw "Unsupported host platform: ${stdenv.hostPlatform.config}";
-
 in
-stdenv.mkDerivation {
+
+stdenv.mkDerivation (finalAttrs: {
   pname = "smlnj";
-  inherit src version;
+  version = "2026.4";
+
+  src = fetchFromGitHub {
+    owner = "smlnj";
+    repo = "smlnj";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-PAX5o4bdj5RqEQK2Dt9YE0T8paJpYvUlXCtkuBs5HzY=";
+    fetchSubmodules = true;
+  };
 
   nativeBuildInputs = [
     autoconf
@@ -64,16 +63,16 @@ stdenv.mkDerivation {
   buildPhase = ''
     runHook preBuild
 
-    unpackFile ${bootFile}
+    unpackFile ${bootFile finalAttrs.version}
     mkdir -pv $out/bin $out/lib bin lib
-    ln -s ${llvm}/bin/llvm-config     bin/llvm-config
-    ln -s ${llvm}/bin/llvm-config     $out/bin/llvm-config
-    ln -s ${llvm}/lib/libCFGCodeGen.a lib/libCFGCodeGen.a
-    ln -s ${llvm}/lib/libCFGCodeGen.a $out/lib/libCFGCodeGen.a
+    ln -s ${finalAttrs.passthru.llvm}/bin/llvm-config     bin/llvm-config
+    ln -s ${finalAttrs.passthru.llvm}/bin/llvm-config     $out/bin/llvm-config
+    ln -s ${finalAttrs.passthru.llvm}/lib/libCFGCodeGen.a lib/libCFGCodeGen.a
+    ln -s ${finalAttrs.passthru.llvm}/lib/libCFGCodeGen.a $out/lib/libCFGCodeGen.a
 
     ./build.sh -install $out
 
-    rm $out/bin/llvm-config $out/lib/libCFGCodeGen.a $out/bin/heap2exec
+    rm $out/bin/llvm-config $out/lib/libCFGCodeGen.a
 
     runHook postBuild
   '';
@@ -96,13 +95,17 @@ stdenv.mkDerivation {
   versionCheckProgramArg = "@SMLversion";
   doInstallCheck = true;
 
-  passthru.llvm = llvm;
+  passthru = {
+    updateScript = nix-update-script { };
+
+    llvm = callPackage ./llvm.nix { inherit (finalAttrs) src version; };
+  };
 
   meta = {
     description = "Standard ML of New Jersey, a Standard ML compiler";
     homepage = "https://smlnj.org";
-    downloadPage = "https://smlnj.org/dist/working/${version}/install.html";
-    changelog = "https://smlnj.org/dist/working/${version}/README.html";
+    downloadPage = "https://smlnj.org/dist/working/${finalAttrs.version}/install.html";
+    changelog = "https://smlnj.org/dist/working/${finalAttrs.version}/README.html";
     license = lib.licenses.bsd3;
     sourceProvenance = with lib.sourceTypes; [
       fromSource
@@ -117,4 +120,4 @@ stdenv.mkDerivation {
     ];
     broken = !(stdenv.buildPlatform.canExecute stdenv.hostPlatform);
   };
-}
+})
