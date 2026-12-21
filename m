From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] projectlibre: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 12:39:57 +0000
Message-ID: <605502.patch.f39ed133fcfc@nixpkgs.nixlore.dev>
In-Reply-To: <605502@nixpkgs.nixlore.dev>
References: <605502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605502/commits/f39ed133fcfc727983cdb951b2378d12f9fd15b1
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/pr/projectlibre/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/pr/projectlibre/package.nix b/pkgs/by-name/pr/projectlibre/package.nix
index 607e27248e85..4ef382aaaaff 100644
--- a/pkgs/by-name/pr/projectlibre/package.nix
+++ b/pkgs/by-name/pr/projectlibre/package.nix
@@ -8,6 +8,7 @@
   makeWrapper,
   stripJavaArchivesHook,
 
+  bashNonInteractive,
   coreutils,
   jre,
   which,
@@ -23,6 +24,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-eGoPtHy1XfPLnJXNDOMcek4spNKkNyZdby0IsZFZfME=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     ant
     jdk
@@ -30,6 +34,9 @@ stdenv.mkDerivation (finalAttrs: {
     stripJavaArchivesHook
   ];
 
+  # Shebang of projectlibre
+  buildInputs = [ bashNonInteractive ];
+
   runtimeDeps = [
     jre
     coreutils
