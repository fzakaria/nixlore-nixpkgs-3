From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] unixbench: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 12:52:36 +0000
Message-ID: <605511.patch.c11c2382a1fc@nixpkgs.nixlore.dev>
In-Reply-To: <605511@nixpkgs.nixlore.dev>
References: <605511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605511/commits/c11c2382a1fca050f3f5cf05540ebcd2e63806d1
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/un/unixbench/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/un/unixbench/package.nix b/pkgs/by-name/un/unixbench/package.nix
index 04d20b10bb44..10314efff45d 100644
--- a/pkgs/by-name/un/unixbench/package.nix
+++ b/pkgs/by-name/un/unixbench/package.nix
@@ -5,6 +5,7 @@
   makeWrapper,
   pandoc,
   installShellFiles,
+  bashNonInteractive,
   perl,
   libxext,
   libx11,
@@ -46,6 +47,8 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail @coreutils@ "${coreutils}"
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
   nativeBuildInputs = [
     makeWrapper
     pandoc
@@ -53,6 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    bashNonInteractive # Shebangs of pgms/multi.sh and pgms/tst.sh
     perl
   ]
   ++ lib.optionals withGL [
