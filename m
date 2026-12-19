From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/22] sdr-j-fm: install desktop entry
Date: Sat, 19 Dec 2026 14:19:48 +0000
Message-ID: <604678.patch.6656e9ada820@nixpkgs.nixlore.dev>
In-Reply-To: <604678@nixpkgs.nixlore.dev>
References: <604678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604678/commits/6656e9ada820a579aee6f5638c0fd0e2476bed81
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-fable-5-2
---
 pkgs/by-name/sd/sdr-j-fm/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/sd/sdr-j-fm/package.nix b/pkgs/by-name/sd/sdr-j-fm/package.nix
index 14c004121597..b98bd9f10cd6 100644
--- a/pkgs/by-name/sd/sdr-j-fm/package.nix
+++ b/pkgs/by-name/sd/sdr-j-fm/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   cmake,
+  icoutils,
   pkg-config,
   qt5,
   libsForQt5,
@@ -32,6 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
+    icoutils
     qt5.wrapQtAppsHook
     pkg-config
   ];
@@ -85,6 +87,13 @@ stdenv.mkDerivation (finalAttrs: {
     # https://github.com/JvanKatwijk/sdr-j-fm/issues/27
     wrapProgram $out/bin/fmreceiver \
       --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath finalAttrs.finalPackage.passthru.runtimeDependencies}
+
+    install -Dm644 ../fmreceiver.desktop -t $out/share/applications
+    for size in 16 24 32 48 64 128; do
+      mkdir -p $out/share/icons/hicolor/''${size}x$size/apps
+      icotool --extract --width=$size \
+        --output=$out/share/icons/hicolor/''${size}x$size/apps/fmreceiver.png ../fm-icon.ico
+    done
   '';
 
   meta = {
