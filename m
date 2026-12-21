From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] saunafs: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 12:59:12 +0000
Message-ID: <605516.patch.4ea81bcefb6f@nixpkgs.nixlore.dev>
In-Reply-To: <605516@nixpkgs.nixlore.dev>
References: <605516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605516/commits/4ea81bcefb6f8b6410634155be3bcb9f5890f86b
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/sa/saunafs/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/sa/saunafs/package.nix b/pkgs/by-name/sa/saunafs/package.nix
index 4d983d49fdce..c3ab67218db3 100644
--- a/pkgs/by-name/sa/saunafs/package.nix
+++ b/pkgs/by-name/sa/saunafs/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   nixosTests,
   fetchFromGitHub,
+  bashNonInteractive,
   cmake,
   asciidoctor,
   pkg-config,
@@ -42,12 +43,16 @@ stdenv.mkDerivation (finalAttrs: {
     "dev"
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     asciidoctor
     pkg-config
   ];
   buildInputs = [
+    bashNonInteractive # Shebangs of leil-restoremaster and leil-uraft-helper
     db
     curl
     fmt
