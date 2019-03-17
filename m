From: =?utf-8?q?Christian_K=C3=B6gler?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "ghidra: use autoPatchelfHook"
Date: Sun, 17 Mar 2019 16:42:59 +0000
Message-ID: <57811.patch.41f094f40a74@nixpkgs.nixlore.dev>
In-Reply-To: <57811@nixpkgs.nixlore.dev>
References: <57811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57811/commits/41f094f40a74774ca76011f6b4fc8974ea59dfe2
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 2385d153bab79e1919e4c3040b3263961cf3a042.
---
 pkgs/tools/security/ghidra/default.nix | 20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/security/ghidra/default.nix b/pkgs/tools/security/ghidra/default.nix
index 71cda94d5f8a..1b62741f2a5d 100644
--- a/pkgs/tools/security/ghidra/default.nix
+++ b/pkgs/tools/security/ghidra/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, unzip, lib, makeWrapper, autoPatchelfHook
+{ stdenv, fetchurl, unzip, lib, makeWrapper, patchelf
 , openjdk11, pam
 }: let
 
@@ -15,17 +15,23 @@ in stdenv.mkDerivation {
 
   nativeBuildInputs = [
     makeWrapper
-    autoPatchelfHook
+    patchelf
     unzip
   ];
 
-  buildInputs = [
-    stdenv.cc.cc.lib
-    pam
-  ];
-
   dontStrip = true;
 
+  postPatch = ''
+    for f in Ghidra/Features/Decompiler/os/linux64/* GPL/DemanglerGnu/os/linux64/*; do
+      patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
+        --set-rpath "${stdenv.cc.libc}/lib:${stdenv.cc.cc.lib}/lib" "$f"
+    done
+
+    for f in Ghidra/Features/GhidraServer/os/linux64/*; do
+      patchelf --set-rpath "${stdenv.cc.libc}/lib:${pam}/lib" "$f"
+    done
+  '';
+
   installPhase = ''
     mkdir -p "${pkg_path}"
     cp -a * "${pkg_path}"
