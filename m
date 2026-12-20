From: "steve winston" <stevewinston222@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ida-free: 9.3 -> 9.5
Date: Sun, 20 Dec 2026 17:59:52 +0000
Message-ID: <605143.patch.beb56147b637@nixpkgs.nixlore.dev>
In-Reply-To: <605143@nixpkgs.nixlore.dev>
References: <605143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605143/commits/beb56147b637cae85acfc6b143bdb93cef61a8f2
X-GitHub-Login: SteveWinst10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/id/ida-free/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/id/ida-free/package.nix b/pkgs/by-name/id/ida-free/package.nix
index e07daa88bb21..cb5606fd5bac 100644
--- a/pkgs/by-name/id/ida-free/package.nix
+++ b/pkgs/by-name/id/ida-free/package.nix
@@ -31,6 +31,7 @@
   libsm,
   libice,
   libxcb,
+  libXtst,
   zlib,
   hexPatches ? [ ],
   # hexPatches: hex patterns to substitute in specified files immediately after
@@ -52,12 +53,12 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "ida-free";
-  version = "9.3";
+  version = "9.5";
 
   src = requireFile {
     name = "ida-free-pc_${lib.replaceStrings [ "." ] [ "" ] finalAttrs.version}_x64linux.run";
     url = "https://my.hex-rays.com/dashboard/download-center/installers/release/${finalAttrs.version}/ida-free";
-    hash = "sha256-eSX6/nT9joEMs48qFq92qT8Qr25B38xy4FxxaPIOwLw=";
+    hash = "sha256-x4KOmz6H5kSPzhcdQqywkaQxjmfCi56yasEb7LHjnIg=";
   };
 
   nativeBuildInputs = [
@@ -98,6 +99,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcb-render-util
     libxcb-wm
     libxcb-cursor
+    libXtst
     zlib
   ];
   buildInputs = finalAttrs.runtimeDependencies;
@@ -139,7 +141,7 @@ stdenv.mkDerivation (finalAttrs: {
     addAutoPatchelfSearchPath $IDADIR
 
     # Wrap the ida executable to set QT_PLUGIN_PATH
-    wrapProgram $IDADIR/ida --prefix QT_PLUGIN_PATH : $IDADIR/plugins/platforms
+    wrapProgram $IDADIR/ida --set QT_PLUGIN_PATH "$IDADIR/plugins"
     ln -s $IDADIR/ida $out/bin/ida
 
     # runtimeDependencies don't get added to non-executables, and openssl is needed
