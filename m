From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] immich: 4.0.0 -> 4.0.1
Date: Mon, 21 Dec 2026 19:58:23 +0000
Message-ID: <605683.patch.f61edcfac5e3@nixpkgs.nixlore.dev>
In-Reply-To: <605683@nixpkgs.nixlore.dev>
References: <605683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605683/commits/f61edcfac5e35586e3b38b7eb4415bd9f447da76
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/immich-app/immich/compare/v4.0.0...v4.0.1

Changelog: https://github.com/immich-app/immich/releases/tag/v4.0.1
---
 pkgs/by-name/im/immich/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
index 8ae500958686..ee2d0151e0f7 100644
--- a/pkgs/by-name/im/immich/package.nix
+++ b/pkgs/by-name/im/immich/package.nix
@@ -113,7 +113,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "immich";
-  version = "4.0.0";
+  version = "4.0.1";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -122,14 +122,14 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "immich-app";
     repo = "immich";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NfzI++Jtn06baiAoOML4N89Tne2g+TMTPY5U9a+haHo=";
+    hash = "sha256-tkANSiP2Bf7xsdriozVJDpwsZFN4/dOVepvC56eHtc0=";
   };
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-zt4C/JcFldbZKox57ESXHkt95+ONMqaHzzUO19j128s=";
+    hash = "sha256-/3WGLIX7//c7LgIHhExQ3HUkPdBpR+GViMZ3cqYARqo=";
   };
 
   cargoRoot = "native";
@@ -140,7 +140,7 @@ stdenv.mkDerivation (finalAttrs: {
       src
       cargoRoot
       ;
-    hash = "sha256-AgCk9zjWUhJfFvw5TWCcPWQlW6/LdRJbLNWKEvYTqTg=";
+    hash = "sha256-AOy64j7U4X7/rgI+VpofZuOEspTEL6pEMvsiK7wkFZI=";
   };
 
   patches = [
