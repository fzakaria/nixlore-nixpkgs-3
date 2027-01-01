From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] icesl: 2.4.1 -> 20261109
Date: Fri, 01 Jan 2027 14:34:57 +0000
Message-ID: <610170.patch.fe780263ca9a@nixpkgs.nixlore.dev>
In-Reply-To: <610170@nixpkgs.nixlore.dev>
References: <610170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610170/commits/fe780263ca9a79c51ce6ced82c37b4007ec4f64c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pi (gpt-6.1-sol)
(cherry picked from commit c0b47198f562f848a69e926b35c590b0dfcb4de1)
---
 pkgs/by-name/ic/icesl/package.nix | 103 +++++++++++-------------------
 1 file changed, 39 insertions(+), 64 deletions(-)

diff --git a/pkgs/by-name/ic/icesl/package.nix b/pkgs/by-name/ic/icesl/package.nix
index 9fa59b944257..850beb70db4e 100644
--- a/pkgs/by-name/ic/icesl/package.nix
+++ b/pkgs/by-name/ic/icesl/package.nix
@@ -2,76 +2,53 @@
   stdenv,
   lib,
   fetchzip,
-  libglut,
-  libxmu,
-  libxi,
-  libx11,
-  libice,
-  libGLU,
-  libGL,
-  libsm,
-  libxext,
-  glibc,
-  lua5_2_compat,
-  luabind,
-  glfw,
-  libgccjit,
-  dialog,
+  autoPatchelfHook,
   makeWrapper,
+  glfw,
+  libGL,
+  libGLU,
+  openssl,
+  zenity,
 }:
-let
-  lua = lua5_2_compat;
-  lpath = lib.makeLibraryPath [
-    libxmu
-    libxi
-    libx11
-    libglut
-    libice
-    libGLU
-    libGL
-    libsm
-    libxext
-    glibc
-    lua
+
+stdenv.mkDerivation {
+  pname = "iceSL";
+  version = "20261109";
+
+  src = fetchzip {
+    url = "https://raw.githubusercontent.com/icesl/icesl-builds/039c92381bc407abef9ff4e17f9e9d8843f9c26b/icesl/linux/amd64/icesl_linux_amd64-20261109.zip";
+    hash = "sha256-mGRhrbh/w5pp5EF0qwu92OX9zrZ7PHeg4mTkqi+Wyo8=";
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    makeWrapper
+  ];
+
+  buildInputs = [
     glfw
-    luabind
-    libgccjit
+    libGL
+    libGLU
+    openssl
+    stdenv.cc.cc.lib
   ];
-in
-stdenv.mkDerivation rec {
-  pname = "iceSL";
-  version = "2.4.1";
 
-  src =
-    if stdenv.hostPlatform.system == "x86_64-linux" then
-      fetchzip {
-        url = "https://icesl.loria.fr/assets/other/download.php?build=${version}&os=amd64";
-        extension = "zip";
-        sha256 = "0rrnkqkhlsjclif5cjbf17qz64vs95ja49xarxjvq54wb4jhbs4l";
-      }
-    else if stdenv.hostPlatform.system == "i686-linux" then
-      fetchzip {
-        url = "https://icesl.loria.fr/assets/other/download.php?build=${version}&os=i386";
-        extension = "zip";
-        sha256 = "0n2yyxzw0arkc70f0qli4n5chdlh9vc7aqizk4v7825mcglhwlyh";
-      }
-    else
-      throw "Unsupported architecture";
+  dontConfigure = true;
+  dontBuild = true;
 
-  nativeBuildInputs = [ makeWrapper ];
   installPhase = ''
-    cp -r ./ $out
-    rm $out/bin/*.so
-    mkdir $out/oldbin
-    mv $out/bin/IceSL-slicer $out/oldbin/IceSL-slicer
+    runHook preInstall
+
+    mkdir -p $out/share/icesl $out/bin
+    cp -r . $out/share/icesl
+    makeWrapper $out/share/icesl/bin/IceSL-slicer $out/bin/icesl \
+      --prefix PATH : ${lib.makeBinPath [ zenity ]}
+
     runHook postInstall
   '';
 
-  postInstall = ''
-    patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
-      --set-rpath "${lpath}" \
-      $out/oldbin/IceSL-slicer
-    makeWrapper $out/oldbin/IceSL-slicer $out/bin/icesl --prefix PATH : ${dialog}/bin
+  preFixup = ''
+    addAutoPatchelfSearchPath $out/share/icesl/bin
   '';
 
   meta = {
@@ -79,10 +56,8 @@ stdenv.mkDerivation rec {
     homepage = "https://icesl.loria.fr/";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.inria-icesl;
-    platforms = [
-      "i686-linux"
-      "x86_64-linux"
-    ];
+    platforms = [ "x86_64-linux" ];
     maintainers = with lib.maintainers; [ mgttlinger ];
+    mainProgram = "icesl";
   };
 }
