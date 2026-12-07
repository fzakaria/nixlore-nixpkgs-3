From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/48] libdeltachat: 2.70.0 -> 2.71.0
Date: Mon, 07 Dec 2026 12:51:04 +0000
Message-ID: <598753.patch.b6eec11a8074@nixpkgs.nixlore.dev>
In-Reply-To: <598753@nixpkgs.nixlore.dev>
References: <598753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598753/commits/b6eec11a8074bd9b796861882f6dcf7cb050c9da
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/chatmail/core/compare/v2.70.0...v2.71.0

Changelog: https://github.com/chatmail/core/blob/v2.71.0/CHANGELOG.md
---
 pkgs/by-name/li/libdeltachat/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libdeltachat/package.nix b/pkgs/by-name/li/libdeltachat/package.nix
index 3b517bb06a2c..2d0c30e0955e 100644
--- a/pkgs/by-name/li/libdeltachat/package.nix
+++ b/pkgs/by-name/li/libdeltachat/package.nix
@@ -20,13 +20,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libdeltachat";
-  version = "2.70.0";
+  version = "2.71.0";
 
   src = fetchFromGitHub {
     owner = "chatmail";
     repo = "core";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ELtmq/i02DTt/0W3fE/nxUnKnjgwu6KLJWG9fFqKNk8=";
+    hash = "sha256-nlLRTj8kIvj9C6D6MYhdOOM3/J9OHLfk+ZaBUaj9YBQ=";
   };
 
   patches = [
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
   cargoDeps = rustPlatform.fetchCargoVendor {
     pname = "chatmail-core";
     inherit (finalAttrs) version src;
-    hash = "sha256-5ECm6y1wHNXaLiwUVoBqISbvNK6+rJ5duAp6aLDl8C4=";
+    hash = "sha256-L9QxUYsASz06hfhU0UxAuaLMl6+jPn59DXCf7iMktUA=";
   };
 
   nativeBuildInputs = [
