From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qucs-s: fix FileChooser error
Date: Tue, 29 Dec 2026 13:21:26 +0000
Message-ID: <608926.patch.b2f29df9104f@nixpkgs.nixlore.dev>
In-Reply-To: <608926@nixpkgs.nixlore.dev>
References: <608926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608926/commits/b2f29df9104f7db4a77523965fc7c9731d61e473
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/qucs-s/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/qu/qucs-s/package.nix b/pkgs/by-name/qu/qucs-s/package.nix
index c53546c3ee8a..0847c82d3373 100644
--- a/pkgs/by-name/qu/qucs-s/package.nix
+++ b/pkgs/by-name/qu/qucs-s/package.nix
@@ -11,6 +11,7 @@
   ngspice,
   qucsator-rf,
   qt6Packages,
+  wrapGAppsHook3,
   kernels ? [
     ngspice
     qucsator-rf
@@ -52,7 +53,9 @@ stdenv.mkDerivation (finalAttrs: {
     bison
     qt6Packages.wrapQtAppsHook
     cmake
+    wrapGAppsHook3 # required for FileChooser
   ];
+
   buildInputs =
     with qt6Packages;
     [
@@ -90,6 +93,12 @@ stdenv.mkDerivation (finalAttrs: {
     $out/bin/qucs-s --version
   '';
 
+  dontWrapGApps = true;
+
+  preFixup = ''
+    qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
   meta = {
     description = "Spin-off of Qucs that allows custom simulation kernels";
     longDescription = ''
