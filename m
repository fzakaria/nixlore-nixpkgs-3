From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] home-assistant-matter-hub: use nodejs_24
Date: Mon, 28 Dec 2026 15:45:14 +0000
Message-ID: <608546.patch.fddcc882b0f4@nixpkgs.nixlore.dev>
In-Reply-To: <608546@nixpkgs.nixlore.dev>
References: <608546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608546/commits/fddcc882b0f4729fb12c6f429cdca37c40c19b29
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/home-assistant-matter-hub/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ho/home-assistant-matter-hub/package.nix b/pkgs/by-name/ho/home-assistant-matter-hub/package.nix
index a8c676f44b3b..6ddc026f1bc1 100644
--- a/pkgs/by-name/ho/home-assistant-matter-hub/package.nix
+++ b/pkgs/by-name/ho/home-assistant-matter-hub/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
-  nodejs,
+  nodejs_24,
   pnpm_10,
   pnpmConfigHook,
   fetchPnpmDeps,
@@ -10,7 +10,8 @@
   nix-update-script,
 }:
 let
-  pnpm = pnpm_10;
+  pnpm = pnpm_10.override { nodejs-slim = nodejs; };
+  nodejs = nodejs_24;
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "home-assistant-matter-hub";
