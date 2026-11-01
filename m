From: "mirdukkkkk" <karmulav@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bun: add libstdc++ runtime dependency
Date: Sun, 01 Nov 2026 17:54:33 +0000
Message-ID: <581856.patch.eda371d75e07@nixpkgs.nixlore.dev>
In-Reply-To: <581856@nixpkgs.nixlore.dev>
References: <581856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581856/commits/eda371d75e070bf61a6ff46034b3ad66ff5b481c
X-GitHub-Login: mirdukkkkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: mirdukkkkk <karmulav@gmail.com>

bun: fix formatting
---
 pkgs/by-name/bu/bun/package.nix | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bu/bun/package.nix b/pkgs/by-name/bu/bun/package.nix
index 398829ec7d70..a8274ab55964 100644
--- a/pkgs/by-name/bu/bun/package.nix
+++ b/pkgs/by-name/bu/bun/package.nix
@@ -1,6 +1,8 @@
 {
   lib,
+  stdenv,
   stdenvNoCC,
+  patchelf,
   fetchurl,
   autoPatchelfHook,
   unzip,
@@ -36,8 +38,16 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     installShellFiles
     makeWrapper
   ]
-  ++ lib.optionals stdenvNoCC.hostPlatform.isLinux [ autoPatchelfHook ];
-  buildInputs = [ openssl ];
+  ++ lib.optionals stdenvNoCC.hostPlatform.isLinux [
+    autoPatchelfHook
+    patchelf
+  ];
+  buildInputs = [
+    openssl
+  ]
+  ++ lib.optionals stdenvNoCC.hostPlatform.isLinux [
+    stdenv.cc.cc.lib
+  ];
 
   dontConfigure = true;
   dontBuild = true;
@@ -51,6 +61,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  preFixup = lib.optionalString stdenvNoCC.hostPlatform.isLinux ''
+    patchelf --add-needed libstdc++.so.6 $out/bin/bun
+  '';
+
   postPhases = [ "postPatchelf" ];
   postPatchelf =
     lib.optionalString stdenvNoCC.hostPlatform.isDarwin ''
