From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] git-toolbelt: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 12:39:54 +0000
Message-ID: <605502.patch.2b6c71f74073@nixpkgs.nixlore.dev>
In-Reply-To: <605502@nixpkgs.nixlore.dev>
References: <605502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605502/commits/2b6c71f740736192f58fc4c09c16a6712850b36b
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/gi/git-toolbelt/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/git-toolbelt/package.nix b/pkgs/by-name/gi/git-toolbelt/package.nix
index a664bc045873..a1e628b3afb7 100644
--- a/pkgs/by-name/gi/git-toolbelt/package.nix
+++ b/pkgs/by-name/gi/git-toolbelt/package.nix
@@ -3,6 +3,7 @@
   stdenvNoCC,
   fetchFromGitHub,
   makeWrapper,
+  bashNonInteractive,
   git,
   fzf,
 }:
@@ -18,9 +19,13 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     hash = "sha256-xkgLJFm24ZYPQA6hcBT3db1jQD61Mh8t07Zm8l2oVdU=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ makeWrapper ];
 
   buildInputs = [
+    bashNonInteractive # Shebangs of the git-* scripts
     git
     fzf # needed by git-fixup-with
   ];
@@ -32,7 +37,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
     for exe in "$out"/bin/*; do
       wrapProgram "$exe" \
-        --prefix PATH : "$out"/bin:${lib.makeBinPath finalAttrs.buildInputs}
+        --prefix PATH : "$out"/bin:${lib.makeBinPath (lib.remove bashNonInteractive finalAttrs.buildInputs)}
     done
 
     runHook postInstall
