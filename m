From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] parson: set passthru.tests.pkg-config
Date: Mon, 14 Dec 2026 23:15:44 +0000
Message-ID: <602550.patch.b95bd2e2ef9a@nixpkgs.nixlore.dev>
In-Reply-To: <602550@nixpkgs.nixlore.dev>
References: <602550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602550/commits/b95bd2e2ef9ab78077ae8937a27a48fc12f5923e
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/parson/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/parson/package.nix b/pkgs/by-name/pa/parson/package.nix
index 59d1ed43495c..0fd421e222c2 100644
--- a/pkgs/by-name/pa/parson/package.nix
+++ b/pkgs/by-name/pa/parson/package.nix
@@ -4,9 +4,10 @@
   fetchFromGitHub,
   meson,
   ninja,
+  testers,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "parson";
   version = "1.5.3";
 
@@ -22,11 +23,17 @@ stdenv.mkDerivation {
     ninja
   ];
 
+  passthru.tests.pkg-config = testers.hasPkgConfigModules {
+    package = finalAttrs.finalPackage;
+    versionCheck = true;
+  };
+
   meta = {
     description = "Lightweight JSON library written in C";
     homepage = "https://github.com/kgabis/parson";
     license = lib.licenses.mit;
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ sigmanificient ];
+    pkgConfigModules = [ "parson" ];
   };
-}
+})
