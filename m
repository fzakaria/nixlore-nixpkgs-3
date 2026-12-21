From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] irori-unwrapped: 1.6.7 -> 1.6.8
Date: Mon, 21 Dec 2026 00:06:02 +0000
Message-ID: <605268.patch.6de40e9a73e5@nixpkgs.nixlore.dev>
In-Reply-To: <605268@nixpkgs.nixlore.dev>
References: <605268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605268/commits/6de40e9a73e5d53a132b3efaa12ae62bb89359e3
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/irori-app/irori/compare/v1.6.7...v1.6.8
Changelog: https://github.com/irori-app/irori/releases/tag/v1.6.8
---
 pkgs/by-name/ir/irori-unwrapped/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ir/irori-unwrapped/package.nix b/pkgs/by-name/ir/irori-unwrapped/package.nix
index f402c1d7245c..0a395351bffb 100644
--- a/pkgs/by-name/ir/irori-unwrapped/package.nix
+++ b/pkgs/by-name/ir/irori-unwrapped/package.nix
@@ -53,7 +53,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "irori-unwrapped";
-  version = "1.6.7";
+  version = "1.6.8";
 
   __structuredAttrs = true;
 
@@ -61,7 +61,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "irori-app";
     repo = "irori";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Wf17gerGLBAiXCqMEz9ZpIsNdi3n5X6EP69ShlPfov4=";
+    hash = "sha256-ttyxrsGX0FOHeOVLonYmLcNQfYv5JqLFOKRsgYkiP1k=";
   };
 
   nativeBuildInputs = [
@@ -89,7 +89,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     webkitgtk_4_1
   ];
 
-  cargoHash = "sha256-wTXEgLhdlmVbdCPmBqc38wS0r0Bj10AqBkBOIyPx24M=";
+  cargoHash = "sha256-3SipXsZOZD6mnrI8YJ4IbY1OgmMoRZCt9LMqX0Fg6pc=";
 
   env = {
     CARGO_PROFILE_RELEASE_CODEGEN_UNITS = "16";
@@ -122,12 +122,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   postInstall =
     lib.optionalString stdenv.hostPlatform.isLinux ''
-      install -Dm644 packaging/irori.desktop -t $out/share/applications
+      install -Dm644 packaging/app.irori.Irori.desktop -t $out/share/applications
       install -Dm644 packaging/session/irori-session.desktop -t $out/share/wayland-sessions
       substituteInPlace $out/share/wayland-sessions/irori-session.desktop \
         --replace-fail "Exec=irori-session" "Exec=$out/bin/irori-session"
-      install -Dm644 packaging/irori.svg -t $out/share/icons/hicolor/scalable/apps
-      install -Dm644 packaging/irori-symbolic.svg -t $out/share/icons/hicolor/symbolic/apps
+      install -Dm644 packaging/app.irori.Irori.svg -t $out/share/icons/hicolor/scalable/apps
+      install -Dm644 packaging/app.irori.Irori-symbolic.svg -t $out/share/icons/hicolor/symbolic/apps
       install -Dm644 packaging/linux/app.irori.Irori.metainfo.xml -t $out/share/metainfo
     ''
     + lib.optionalString stdenv.hostPlatform.isDarwin ''
