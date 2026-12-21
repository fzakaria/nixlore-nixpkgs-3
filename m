From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] git-open: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 13:34:38 +0000
Message-ID: <605540.patch.0705d3c82e14@nixpkgs.nixlore.dev>
In-Reply-To: <605540@nixpkgs.nixlore.dev>
References: <605540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605540/commits/0705d3c82e147d258359b6c195f2e9c123f4749f
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/gi/git-open/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/gi/git-open/package.nix b/pkgs/by-name/gi/git-open/package.nix
index dbafc60977df..2d04f8fc7780 100644
--- a/pkgs/by-name/gi/git-open/package.nix
+++ b/pkgs/by-name/gi/git-open/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  bashNonInteractive,
   xdg-utils,
   gnugrep,
   fetchFromGitHub,
@@ -20,12 +21,18 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-bZOknoRMkPqm1pFFFbvrHrSi90ANLEE5fLcABYHov6Q=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     installShellFiles
     makeWrapper
     pandoc
   ];
 
+  # Shebang of git-open
+  buildInputs = [ bashNonInteractive ];
+
   buildPhase = ''
     # marked-man is broken and severly outdated.
     # pandoc with some extra metadata is good enough and produces a by man readable file.
