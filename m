From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/21] bitwarden-directory-connector: add desktop entry and icons
Date: Tue, 29 Dec 2026 09:56:42 +0000
Message-ID: <608865.patch.9617e9d91a48@nixpkgs.nixlore.dev>
In-Reply-To: <608865@nixpkgs.nixlore.dev>
References: <608865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608865/commits/9617e9d91a483773a818edbe32a68b4babdf765f
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229095642.zPZgp4Se31TttT9qwCOjqkICz60iCpZHFv85rSvCOMA@z>

Signed-off-by: Anish Pallati <i@anish.land>
---
 .../bitwarden-directory-connector/package.nix | 21 +++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/by-name/bi/bitwarden-directory-connector/package.nix b/pkgs/by-name/bi/bitwarden-directory-connector/package.nix
index a096ba4944fd..462323670a69 100644
--- a/pkgs/by-name/bi/bitwarden-directory-connector/package.nix
+++ b/pkgs/by-name/bi/bitwarden-directory-connector/package.nix
@@ -2,9 +2,11 @@
   lib,
   buildNpmPackage,
   cargo,
+  copyDesktopItems,
   darwin,
   electron,
   fetchFromGitHub,
+  makeDesktopItem,
   nix-update-script,
   nixosTests,
   nodejs-slim_26,
@@ -106,6 +108,11 @@ buildNpmPackage (finalAttrs: {
         mkdir -p $out/share/bitwarden-directory-connector
         cp -r dist/*-unpacked/resources $out/share/bitwarden-directory-connector
 
+        for icon in resources/icons/*.png; do
+          install -Dm444 "$icon" \
+            "$out/share/icons/hicolor/$(basename "$icon" .png)/apps/bitwarden-directory-connector.png"
+        done
+
         makeWrapper ${lib.getExe electron} $out/bin/bitwarden-directory-connector \
           --add-flags $out/share/bitwarden-directory-connector/resources/app.asar \
           --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
@@ -124,6 +131,17 @@ buildNpmPackage (finalAttrs: {
         runHook postInstall
       '';
 
+  desktopItems = lib.optionals (!cli) [
+    (makeDesktopItem {
+      name = "bitwarden-directory-connector";
+      desktopName = "Bitwarden Directory Connector";
+      comment = finalAttrs.meta.description;
+      exec = "bitwarden-directory-connector";
+      icon = "bitwarden-directory-connector";
+      categories = [ "Utility" ];
+    })
+  ];
+
   doInstallCheck = cli;
   nativeInstallCheckInputs = [
     versionCheckHook
@@ -136,6 +154,9 @@ buildNpmPackage (finalAttrs: {
     finalAttrs.nodejs.npm
     rustc
     rustPlatform.cargoSetupHook
+  ]
+  ++ lib.optionals (!cli && stdenv.hostPlatform.isLinux) [
+    copyDesktopItems
   ];
 
   passthru = {
