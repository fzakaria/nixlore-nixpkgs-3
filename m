From: "cwel" <cwel67@muse.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] pelikan-na-rowerze: use v0.1.0 tag, add desktop entry and icon
Date: Fri, 25 Dec 2026 01:14:40 +0000
Message-ID: <607098.patch.631becf7bb13@nixpkgs.nixlore.dev>
In-Reply-To: <607098@nixpkgs.nixlore.dev>
References: <607098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607098/commits/631becf7bb13feb7b815c5e9ae1836a7be6e4c18
X-GitHub-Login: cwelik67
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225011440.ezp4O9knqtlUXYNYcVZrmR4SqYb40ZYsPRf80Yh3KKo@z>

---
 pkgs/by-name/pe/pelikan-na-rowerze/package.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/pe/pelikan-na-rowerze/package.nix b/pkgs/by-name/pe/pelikan-na-rowerze/package.nix
index 6229cda2ce2a..6707ad94541c 100644
--- a/pkgs/by-name/pe/pelikan-na-rowerze/package.nix
+++ b/pkgs/by-name/pe/pelikan-na-rowerze/package.nix
@@ -6,15 +6,15 @@
   sdl3,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "pelikan-na-rowerze";
-  version = "0.1.0-unstable-2026-12-25";
+  version = "0.1.0";
 
   src = fetchFromGitHub {
     owner = "cwelik67";
     repo = "pelikan-na-rowerze";
-    rev = "f74256ed6dac43d9ff596ecea9f69d8c16f9b932";
-    hash = "sha256-pkiUTRVHx2sMqxchfPdpXuvqvBWJkyDL9QeMqtFtMOQ=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-CWgBDwtnFoXg0t+cRvVP5IUcXcF8AQUObT3lEKdZ/zM=";
   };
 
   nativeBuildInputs = [ pkg-config ];
@@ -30,14 +30,17 @@ stdenv.mkDerivation {
     runHook preInstall
     install -Dm755 pelikan-na-rowerze $out/bin/pelikan-na-rowerze
     install -Dm644 assets/pelikan.svg $out/share/pelikan-na-rowerze/pelikan.svg
+    install -Dm644 assets/pelikan.svg $out/share/icons/hicolor/scalable/apps/pelikan-na-rowerze.svg
+    install -Dm644 pelikan-na-rowerze.desktop $out/share/applications/pelikan-na-rowerze.desktop
     runHook postInstall
   '';
 
   meta = {
     description = "Hand-written SVG pelican on a bicycle, rendered by an own SDL3 SVG renderer";
     homepage = "https://github.com/cwelik67/pelikan-na-rowerze";
+    changelog = "https://github.com/cwelik67/pelikan-na-rowerze/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     mainProgram = "pelikan-na-rowerze";
     platforms = lib.platforms.linux;
   };
-}
+})
