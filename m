From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shopware-cli: 0.19.5 -> 0.23.0
Date: Sat, 05 Dec 2026 13:01:05 +0000
Message-ID: <597917.patch.fd92b5371275@nixpkgs.nixlore.dev>
In-Reply-To: <597917@nixpkgs.nixlore.dev>
References: <597917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597917/commits/fd92b53712756b578db1c8951cc95ed91b1092eb
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:
https://github.com/shopware/shopware-cli/releases/tag/0.22.1
https://github.com/shopware/shopware-cli/releases/tag/0.23.0

Diff: https://github.com/shopware/shopware-cli/compare/0.19.5...0.23.0
---
 pkgs/by-name/sh/shopware-cli/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sh/shopware-cli/package.nix b/pkgs/by-name/sh/shopware-cli/package.nix
index d7579c7a962c..3667c58b3821 100644
--- a/pkgs/by-name/sh/shopware-cli/package.nix
+++ b/pkgs/by-name/sh/shopware-cli/package.nix
@@ -7,16 +7,17 @@
   makeWrapper,
   dart-sass,
   git,
+  coreutils,
 }:
 
 buildGo127Module (finalAttrs: {
   pname = "shopware-cli";
-  version = "0.19.5";
+  version = "0.23.0";
   src = fetchFromGitHub {
     repo = "shopware-cli";
     owner = "shopware";
     tag = finalAttrs.version;
-    hash = "sha256-fvvGojs+NZdtz56LnIadtvQiUo8meQ72o7jytS/bnJ4=";
+    hash = "sha256-I+s1v6/DCkvJlPpQIMgzdgS0a5jUxlWSjgRXvA0G7Rg=";
   };
 
   nativeBuildInputs = [
@@ -26,9 +27,10 @@ buildGo127Module (finalAttrs: {
   nativeCheckInputs = [
     git
     dart-sass
+    coreutils
   ];
 
-  vendorHash = "sha256-quTZYiVyFtK0esZ2GryF9XbOXTUJ0xRXUyTM3EtFehw=";
+  vendorHash = "sha256-3Q31MzI01Nw5/ZXUdpICAfdINNJzMK6j02oVobH+SKc=";
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd shopware-cli \
