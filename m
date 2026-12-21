From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] groovy: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 12:21:13 +0000
Message-ID: <605490.patch.1e5b1e62d79e@nixpkgs.nixlore.dev>
In-Reply-To: <605490@nixpkgs.nixlore.dev>
References: <605490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605490/commits/1e5b1e62d79e2856fb6a0a023327140a5eca7e47
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/gr/groovy/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/gr/groovy/package.nix b/pkgs/by-name/gr/groovy/package.nix
index c78776915a53..0bc9e10b0319 100644
--- a/pkgs/by-name/gr/groovy/package.nix
+++ b/pkgs/by-name/gr/groovy/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  bashNonInteractive,
   unzip,
   which,
   makeWrapper,
@@ -22,6 +23,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-VKsah38B2i7RbtQ8Hteo1sNrEicUxpWXEnAOiebv3nw=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     makeWrapper
     unzip
@@ -29,6 +33,9 @@ stdenv.mkDerivation (finalAttrs: {
     copyDesktopItems
   ];
 
+  # Shebangs of startGroovy and the groovy scripts
+  buildInputs = [ bashNonInteractive ];
+
   desktopItems = [
     (makeDesktopItem {
       name = "groovy";
