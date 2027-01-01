From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gram: 3.7.0 -> 3.8.2
Date: Fri, 01 Jan 2027 17:05:45 +0000
Message-ID: <610222.patch.d1a409c9a54f@nixpkgs.nixlore.dev>
In-Reply-To: <610222@nixpkgs.nixlore.dev>
References: <610222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610222/commits/d1a409c9a54fcce358e786b76e382abdd060c7ab
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e892705dbb35a65fc9ccb8423d7e0afaec27c58a)
---
 pkgs/by-name/gr/gram/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gr/gram/package.nix b/pkgs/by-name/gr/gram/package.nix
index ea4dc4f4a690..9876007e3c14 100644
--- a/pkgs/by-name/gr/gram/package.nix
+++ b/pkgs/by-name/gr/gram/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  rustPlatform,
+  rustPackages_1_100,
   fetchFromCodeberg,
   cmake,
   pkg-config,
@@ -28,9 +28,13 @@
   buildExtensionCli ? true,
 }:
 
+let
+  inherit (rustPackages_1_100) rustPlatform;
+in
+
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gram";
-  version = "3.7.0";
+  version = "3.8.2";
 
   outputs = [
     "out"
@@ -46,10 +50,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "GramEditor";
     repo = "gram";
     tag = finalAttrs.version;
-    hash = "sha256-nTVZjN/JJEaFHwIodyhagpl3HM+qyfM3V8jMaUvKcso=";
+    hash = "sha256-RqsH4oCJ3OORNL9aAPpzJWgXV+9wrK9mmKIDmnHUh0o=";
   };
 
-  cargoHash = "sha256-mOag/m1RqJGGdGgVpBYyg46A2ymLQrFsfIrwaBp84ik=";
+  cargoHash = "sha256-e4D/iJTksXGD0HBOAUO1pl9qcRjx3kviST05Mw1aPzQ=";
 
   __structuredAttrs = true;
 
