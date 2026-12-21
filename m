From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] zenn-cli: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 13:44:08 +0000
Message-ID: <605545.patch.a5a2fb8886b7@nixpkgs.nixlore.dev>
In-Reply-To: <605545@nixpkgs.nixlore.dev>
References: <605545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605545/commits/a5a2fb8886b79df1b230ea925e6f22b6d1bdcc0e
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/ze/zenn-cli/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ze/zenn-cli/package.nix b/pkgs/by-name/ze/zenn-cli/package.nix
index 6eded228a5d7..83f288702e8b 100644
--- a/pkgs/by-name/ze/zenn-cli/package.nix
+++ b/pkgs/by-name/ze/zenn-cli/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  bashNonInteractive,
   makeWrapper,
   nodejs,
   pnpm_10,
@@ -24,6 +25,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-U5rKmDi1FSWA/QBeKkVOIJYYeySjDwT9yvEWgPD6YsA=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     nodejs
     pnpmConfigHook
@@ -31,6 +35,9 @@ stdenv.mkDerivation (finalAttrs: {
     makeWrapper
   ];
 
+  # Shebangs of the node_modules/.bin shims and of xdg-open in open
+  buildInputs = [ bashNonInteractive ];
+
   pnpmWorkspaces = [ "zenn-cli..." ];
 
   pnpmDeps = fetchPnpmDeps {
