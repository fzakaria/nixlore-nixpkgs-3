From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] liquidprompt: install manual pages
Date: Thu, 24 Dec 2026 16:06:24 +0000
Message-ID: <606964.patch.e1e2042671d1@nixpkgs.nixlore.dev>
In-Reply-To: <606964@nixpkgs.nixlore.dev>
References: <606964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606964/commits/e1e2042671d128bd95b6c67c50fd42b1935f7dc2
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: ChatGPT (GPT-6.2)
---
 pkgs/by-name/li/liquidprompt/package.nix | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/by-name/li/liquidprompt/package.nix b/pkgs/by-name/li/liquidprompt/package.nix
index 9c09bd104d3a..e0374d2abc32 100644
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
@@ -18,10 +20,29 @@ stdenv.mkDerivation (finalAttrs: {
 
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
+    installManPage docs/_build/man/liquidprompt.{3,5,7}
+
+    runHook postBuild
+  '';
+
   installPhase = ''
     runHook preInstall
 
