From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] verifast: fix Linux build by dropping the GTK 2 IDE
Date: Wed, 16 Dec 2026 11:55:08 +0000
Message-ID: <603162.patch.dd1d83d5381e@nixpkgs.nixlore.dev>
In-Reply-To: <603162@nixpkgs.nixlore.dev>
References: <603162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603162/commits/dd1d83d5381e794c0aa0a9a7e547bbff0e260282
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ve/verifast/package.nix | 59 ++++++++--------------------
 1 file changed, 16 insertions(+), 43 deletions(-)

diff --git a/pkgs/by-name/ve/verifast/package.nix b/pkgs/by-name/ve/verifast/package.nix
index aae9e9377e61..1a7d3fee7291 100644
--- a/pkgs/by-name/ve/verifast/package.nix
+++ b/pkgs/by-name/ve/verifast/package.nix
@@ -2,50 +2,13 @@
   lib,
   stdenv,
   fetchurl,
-  gtk2,
-  gdk-pixbuf,
-  atk,
-  pango,
-  glib,
-  cairo,
-  freetype,
-  fontconfig,
-  libxml2,
+  autoPatchelfHook,
   darwin,
 }:
 
 let
-
-  # Linux only
-  libPath =
-    lib.makeLibraryPath [
-      stdenv.cc.libc
-      stdenv.cc.cc
-      gtk2
-      gdk-pixbuf
-      atk
-      pango
-      glib
-      cairo
-      freetype
-      fontconfig
-      libxml2
-      # gnome2.gtksourceview: was here and appeared used, but was removed from Nixpkgs.
-    ]
-    + ":${lib.getLib stdenv.cc.cc}/lib64:$out/libexec";
-
-  patchExe = x: ''
-    patchelf --interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
-      --set-rpath ${libPath} ${x}
-  '';
-
-  patchLib = x: ''
-    patchelf --set-rpath ${libPath} ${x}
-  '';
-
   pname = "verifast";
   version = "25.08";
-
 in
 stdenv.mkDerivation (
   finalAttrs:
@@ -70,16 +33,23 @@ stdenv.mkDerivation (
     dontConfigure = true;
     dontStrip = true;
 
-    nativeBuildInputs = lib.optional stdenv.hostPlatform.isDarwin darwin.sigtool;
+    nativeBuildInputs =
+      lib.optional stdenv.hostPlatform.isLinux autoPatchelfHook
+      ++ lib.optional stdenv.hostPlatform.isDarwin darwin.sigtool;
+
+    buildInputs = lib.optional stdenv.hostPlatform.isLinux (lib.getLib stdenv.cc.cc);
+
+    # vf-rust-mir-exporter needs the rustc of the nightly toolchain VeriFast is
+    # built with
+    autoPatchelfIgnoreMissingDeps = [ "librustc_driver-*.so" ];
 
     installPhase = ''
       mkdir -p $out/bin
       cp -R bin $out/libexec
     ''
+    # The IDE needs GTK 2, which is being removed from Nixpkgs
     + (lib.optionalString stdenv.hostPlatform.isLinux ''
-      ${patchExe "$out/libexec/verifast"}
-      ${patchExe "$out/libexec/vfide"}
-      ${patchLib "$out/libexec/libz3.so"}
+      rm $out/libexec/{vfide,cargo-vfide,libgtksourceview-2.0.so.0}
     '')
     + (lib.optionalString stdenv.hostPlatform.isDarwin ''
       cp -R lib $out/lib
@@ -100,8 +70,10 @@ stdenv.mkDerivation (
     '')
     + ''
       ln -s $out/libexec/verifast $out/bin/verifast
+    ''
+    + (lib.optionalString stdenv.hostPlatform.isDarwin ''
       ln -s $out/libexec/vfide    $out/bin/vfide
-    '';
+    '');
 
     meta = {
       description = "Verification for C and Java programs via separation logic";
@@ -110,6 +82,7 @@ stdenv.mkDerivation (
       license = lib.licenses.mit;
       platforms = builtins.attrNames srcs;
       maintainers = [ lib.maintainers.thoughtpolice ];
+      mainProgram = "verifast";
     };
   }
 )
