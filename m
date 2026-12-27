From: "4evy" <git@evy.pink>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ice-bar: disable automatic update checks by default
Date: Sun, 27 Dec 2026 20:06:36 +0000
Message-ID: <608196.patch.351f6a5e2175@nixpkgs.nixlore.dev>
In-Reply-To: <608196@nixpkgs.nixlore.dev>
References: <608196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608196/commits/351f6a5e2175275eb649c9fda2842e5db81de558
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sparkle prompts for permission on startup when no default is set

The prompt can get stuck, and Nix store apps are updated through Nix

Fixes: https://redirect.github.com/NixOS/nixpkgs/issues/516554
---
 pkgs/by-name/ic/ice-bar/package.nix | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ic/ice-bar/package.nix b/pkgs/by-name/ic/ice-bar/package.nix
index df9be0e0b777..c10eb8d5e933 100644
--- a/pkgs/by-name/ic/ice-bar/package.nix
+++ b/pkgs/by-name/ic/ice-bar/package.nix
@@ -4,6 +4,8 @@
   unzip,
   fetchurl,
   nix-update-script,
+  rcodesign,
+  xcbuild,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -17,13 +19,23 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   sourceRoot = ".";
 
-  nativeBuildInputs = [ unzip ];
+  nativeBuildInputs = [
+    rcodesign
+    unzip
+    xcbuild
+  ];
+
+  dontFixup = true;
 
   installPhase = ''
     runHook preInstall
 
+    app="$out/Applications/Ice.app"
     mkdir -p "$out/Applications"
-    cp -r *.app "$out/Applications"
+    cp -R Ice.app "$app"
+
+    plutil -insert SUEnableAutomaticChecks -bool NO "$app/Contents/Info.plist"
+    rcodesign sign --shallow --code-signature-flags hard --code-signature-flags kill "$app"
 
     runHook postInstall
   '';
