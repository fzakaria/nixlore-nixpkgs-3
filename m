From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] textlint: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 13:44:07 +0000
Message-ID: <605545.patch.26869b077a10@nixpkgs.nixlore.dev>
In-Reply-To: <605545@nixpkgs.nixlore.dev>
References: <605545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605545/commits/26869b077a108d2cb78fb4ed822a9fda73c2c678
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/te/textlint/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/te/textlint/package.nix b/pkgs/by-name/te/textlint/package.nix
index 5978ed07c317..5e77348a41a6 100644
--- a/pkgs/by-name/te/textlint/package.nix
+++ b/pkgs/by-name/te/textlint/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  bashNonInteractive,
   makeWrapper,
   nodejs-slim,
   pnpm_10,
@@ -63,6 +64,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-dWcLm8cTo8LC6IqMEe1zDxVJ7ioytKigEwYna6hiO8A=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     makeWrapper
     nodejs-slim
@@ -70,6 +74,10 @@ stdenv.mkDerivation (finalAttrs: {
     pnpm_10
   ];
 
+  buildInputs = [
+    bashNonInteractive # Shebangs of the node_modules/.bin shims
+  ];
+
   buildPhase = ''
     runHook preBuild
 
