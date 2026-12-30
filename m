From: "vk-hr" <viktor.harhatt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] zoes: provide Git for daemon tests and use Cargo for desktop builds
Date: Wed, 30 Dec 2026 13:45:11 +0000
Message-ID: <609436.patch.f6d4c3309dd4@nixpkgs.nixlore.dev>
In-Reply-To: <609436@nixpkgs.nixlore.dev>
References: <609436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609436/commits/f6d4c3309dd498a064b244c25ac6017527d31f0a
X-GitHub-Login: vk-hr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230134511.mS42gBxtnxPP1FrAI5rTu3vLEYCiGC33u3TclhQGRxU@z>

Assisted-by: OpenAI Codex (GPT-6.3-astra)
---
 pkgs/by-name/zo/zoes/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/zo/zoes/package.nix b/pkgs/by-name/zo/zoes/package.nix
index a03b723c10ce..cf22b34232d5 100644
--- a/pkgs/by-name/zo/zoes/package.nix
+++ b/pkgs/by-name/zo/zoes/package.nix
@@ -4,6 +4,7 @@
   rustPlatform,
   buildGoModule,
   fetchFromGitHub,
+  gitMinimal,
   libghostty-vt,
   cef-binary,
   stdenv,
@@ -45,6 +46,7 @@ let
 
   pocketd = buildGoModule {
     preConfigure = linkGhostty;
+    nativeCheckInputs = [ gitMinimal ];
     pname = "pocketd";
     inherit version src;
     modRoot = "packages/pocketd";
@@ -125,6 +127,8 @@ rustPlatform.buildRustPackage {
     copyDesktopItems
   ];
   dontUseCmakeConfigure = true;
+  dontUseNinjaBuild = true;
+  dontUseNinjaCheck = true;
   buildInputs = [
     alsa-lib
     dbus
