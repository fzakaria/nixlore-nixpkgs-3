From: =?utf-8?q?Christian_K=C3=B6gler?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ghidra: use autoPatchelfHook
Date: Wed, 06 Mar 2019 13:41:49 +0000
Message-ID: <56959.patch.2385d153bab7@nixpkgs.nixlore.dev>
In-Reply-To: <56959@nixpkgs.nixlore.dev>
References: <56959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56959/commits/2385d153bab79e1919e4c3040b3263961cf3a042
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/ghidra/default.nix | 20 +++++++-------------
 1 file changed, 7 insertions(+), 13 deletions(-)

diff --git a/pkgs/tools/security/ghidra/default.nix b/pkgs/tools/security/ghidra/default.nix
index 1b62741f2a5d..71cda94d5f8a 100644
--- a/pkgs/tools/security/ghidra/default.nix
+++ b/pkgs/tools/security/ghidra/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, unzip, lib, makeWrapper, patchelf
+{ stdenv, fetchurl, unzip, lib, makeWrapper, autoPatchelfHook
 , openjdk11, pam
 }: let
 
@@ -15,22 +15,16 @@ in stdenv.mkDerivation {
 
   nativeBuildInputs = [
     makeWrapper
-    patchelf
+    autoPatchelfHook
     unzip
   ];
 
-  dontStrip = true;
-
-  postPatch = ''
-    for f in Ghidra/Features/Decompiler/os/linux64/* GPL/DemanglerGnu/os/linux64/*; do
-      patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
-        --set-rpath "${stdenv.cc.libc}/lib:${stdenv.cc.cc.lib}/lib" "$f"
-    done
+  buildInputs = [
+    stdenv.cc.cc.lib
+    pam
+  ];
 
-    for f in Ghidra/Features/GhidraServer/os/linux64/*; do
-      patchelf --set-rpath "${stdenv.cc.libc}/lib:${pam}/lib" "$f"
-    done
-  '';
+  dontStrip = true;
 
   installPhase = ''
     mkdir -p "${pkg_path}"
