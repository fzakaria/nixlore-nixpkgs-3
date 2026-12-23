From: "Roland Coeurjoly" <rolandcoeurjoly@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adwaita-fonts: install fonts directly without Meson or Ninja
Date: Wed, 23 Dec 2026 11:21:30 +0000
Message-ID: <606359.patch.05b9341f3725@nixpkgs.nixlore.dev>
In-Reply-To: <606359@nixpkgs.nixlore.dev>
References: <606359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606359/commits/05b9341f37253fadddfad7c44457b7690aa63aa6
X-GitHub-Login: RCoeurjoly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Link: https://fzakaria.com/2026/12/21/minifying-nix-builds-with-partial-evaluation
Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/ad/adwaita-fonts/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ad/adwaita-fonts/package.nix b/pkgs/by-name/ad/adwaita-fonts/package.nix
index e6ee6870761c..de833c1bb431 100644
--- a/pkgs/by-name/ad/adwaita-fonts/package.nix
+++ b/pkgs/by-name/ad/adwaita-fonts/package.nix
@@ -2,8 +2,6 @@
   lib,
   stdenvNoCC,
   fetchurl,
-  meson,
-  ninja,
   gnome,
 }:
 
@@ -16,10 +14,14 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     hash = "sha256-+hBK4sG5ZYDTIvVj/+iy38pSlrDspJce/S2AEUBRI9I=";
   };
 
-  nativeBuildInputs = [
-    meson
-    ninja
-  ];
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm644 -t "$out/share/fonts/Adwaita" mono/*.ttf sans/*.ttf
+    runHook postInstall
+  '';
 
   passthru = {
     updateScript = gnome.updateScript {
