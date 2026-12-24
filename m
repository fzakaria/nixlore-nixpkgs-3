From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] liquidprompt: install manual pages
Date: Thu, 24 Dec 2026 16:06:24 +0000
Message-ID: <606964.patch.d6e7ee033673@nixpkgs.nixlore.dev>
In-Reply-To: <606964@nixpkgs.nixlore.dev>
References: <606964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606964/commits/d6e7ee0336732a2751963aa17be84b01be02f496
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: ChatGPT (GPT-6.2)
---
 pkgs/by-name/li/liquidprompt/package.nix | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/by-name/li/liquidprompt/package.nix b/pkgs/by-name/li/liquidprompt/package.nix
index 67a1025ff525..ba0f4c1d8acf 100644
--- a/pkgs/by-name/li/liquidprompt/package.nix
+++ b/pkgs/by-name/li/liquidprompt/package.nix
@@ -3,6 +3,8 @@
   stdenv,
   fetchFromGitHub,
   gitUpdater,
+  installShellFiles,
+  python3,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -18,10 +20,27 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
+  nativeBuildInputs = [
+    installShellFiles
+    (python3.withPackages (ps: [
+      ps.sphinx
+      ps.sphinx-rtd-theme
+      ps.sphinxcontrib-spelling
+    ]))
+  ];
+
   postPatch = ''
     patchShebangs tools/*.sh
   '';
 
+  buildPhase = ''
+    runHook preBuild
+
+    make -C docs man
+
+    runHook postBuild
+  '';
+
   installPhase = ''
     runHook preInstall
 
@@ -42,6 +61,8 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -p $out/share/liquidprompt/contrib
     cp -a contrib/presets $out/share/liquidprompt/contrib/
 
+    installManPage docs/_build/man/liquidprompt.{3,5,7}
+
     runHook postInstall
   '';
 
