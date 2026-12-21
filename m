From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] jedit: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 12:39:55 +0000
Message-ID: <605502.patch.b59fe0c75460@nixpkgs.nixlore.dev>
In-Reply-To: <605502@nixpkgs.nixlore.dev>
References: <605502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605502/commits/b59fe0c754607deaca832b83e8d5ad012fec3ae0
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/je/jedit/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/je/jedit/package.nix b/pkgs/by-name/je/jedit/package.nix
index 18ca338dc964..324c878b743a 100644
--- a/pkgs/by-name/je/jedit/package.nix
+++ b/pkgs/by-name/je/jedit/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchgit,
   ant,
+  bashNonInteractive,
   jdk,
   jre,
   xmlstarlet,
@@ -67,6 +68,9 @@ stdenv.mkDerivation (finalAttrs: {
         --replace-fail "public class MiscUtilitiesTest" "@org.junit.Ignore public class MiscUtilitiesTest"
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     ant
     jdk
@@ -74,6 +78,9 @@ stdenv.mkDerivation (finalAttrs: {
     stripJavaArchivesHook
   ];
 
+  # Shebang of jedit
+  buildInputs = [ bashNonInteractive ];
+
   buildPhase = ''
     runHook preBuild
     ln -s ${finalAttrs.ivyDeps}/lib ./lib
