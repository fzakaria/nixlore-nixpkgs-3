From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libdeltachat: 2.71.0 -> 2.72.0
Date: Thu, 17 Dec 2026 22:51:34 +0000
Message-ID: <603984.patch.1dd1faf60586@nixpkgs.nixlore.dev>
In-Reply-To: <603984@nixpkgs.nixlore.dev>
References: <603984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603984/commits/1dd1faf605864552c7b84f17baad5f266f119946
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/chatmail/core/compare/v2.71.0...v2.72.0

Changelog: https://github.com/chatmail/core/blob/v2.72.0/CHANGELOG.md
---
 pkgs/by-name/li/libdeltachat/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libdeltachat/package.nix b/pkgs/by-name/li/libdeltachat/package.nix
index 2d0c30e0955e..39a1fdaa2bd3 100644
--- a/pkgs/by-name/li/libdeltachat/package.nix
+++ b/pkgs/by-name/li/libdeltachat/package.nix
@@ -20,13 +20,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libdeltachat";
-  version = "2.71.0";
+  version = "2.72.0";
 
   src = fetchFromGitHub {
     owner = "chatmail";
     repo = "core";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nlLRTj8kIvj9C6D6MYhdOOM3/J9OHLfk+ZaBUaj9YBQ=";
+    hash = "sha256-Na750mR8i8g9g1/d+LQteMnzmCeQtiTxLWXStxkp4NY=";
   };
 
   patches = [
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
   cargoDeps = rustPlatform.fetchCargoVendor {
     pname = "chatmail-core";
     inherit (finalAttrs) version src;
-    hash = "sha256-L9QxUYsASz06hfhU0UxAuaLMl6+jPn59DXCf7iMktUA=";
+    hash = "sha256-03cym22sNDRxB1e8tKPvn2RHzTclDnffB1tU5wGS6nc=";
   };
 
   nativeBuildInputs = [
