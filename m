From: "dishu305" <dishusangwan04@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freedv: wrap binary to include numpy in PYTHONPATH
Date: Wed, 16 Dec 2026 08:44:15 +0000
Message-ID: <603107.patch.5b50130d9dac@nixpkgs.nixlore.dev>
In-Reply-To: <603107@nixpkgs.nixlore.dev>
References: <603107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603107/commits/5b50130d9dace41f9d72c0f19b912b67b7ae3d87
X-GitHub-Login: dishu305
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freedv/package.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/fr/freedv/package.nix b/pkgs/by-name/fr/freedv/package.nix
index c45ae8ece971..7442ef9362f3 100644
--- a/pkgs/by-name/fr/freedv/package.nix
+++ b/pkgs/by-name/fr/freedv/package.nix
@@ -25,6 +25,8 @@
   apple-sdk_15,
   nix-update-script,
   wget,
+  python3,
+  python3Packages,
 }:
 
 let
@@ -124,12 +126,13 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
   __structuredAttrs = true;
 
-  nativeBuildInputs = [
+    nativeBuildInputs = [
     autoconf
     automake
     libtool
     cmake
     pkg-config
+    makeWrapper
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     (macdylibbundler.overrideAttrs {
@@ -139,7 +142,6 @@ stdenv.mkDerivation (finalAttrs: {
           --replace-fail "--deep --preserve-metadata=entitlements,requirements,flags,runtime" ""
       '';
     })
-    makeWrapper
     darwin.autoSignDarwinBinariesHook
     darwin.sigtool
   ];
@@ -153,6 +155,8 @@ stdenv.mkDerivation (finalAttrs: {
     hamlib_4
     wxwidgets_3_2
     openssl
+    python3
+    python3Packages.numpy
   ]
   ++ (
     if stdenv.hostPlatform.isLinux then
@@ -189,14 +193,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = false;
 
-  postInstall =
+    postInstall =
     lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
       install -Dm755 _deps/freedv_backend-build/rade_build/src/librade.* -t $out/lib
-    ''
-    + lib.optionalString stdenv.hostPlatform.isDarwin ''
-      mkdir -p $out/Applications
-      mv $out/bin/FreeDV.app $out/Applications
-      makeWrapper $out/Applications/FreeDV.app/Contents/MacOS/FreeDV $out/bin/freedv
+      wrapProgram $out/bin/freedv \
+        --prefix PYTHONPATH : "${python3Packages.numpy}/${python3.sitePackages}"
     '';
 
   passthru.updateScript = nix-update-script {
