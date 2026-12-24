From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] radicle-artifact: 0.24.0 -> 0.25.0
Date: Thu, 24 Dec 2026 13:50:04 +0000
Message-ID: <606924.patch.ba356046337e@nixpkgs.nixlore.dev>
In-Reply-To: <606924@nixpkgs.nixlore.dev>
References: <606924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606924/commits/ba356046337ecec91374d1ce51e34efe39d5aa5a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://radicle.network/nodes/radicle.norman.life/rad:z4VYyJ9KuwMNkXGQnmKuGPGKw3inv/tree/CHANGELOG.md
(cherry picked from commit 8e6613cc4d88d41c2eeb3dbb58f9e1a1764a6621)
---
 pkgs/by-name/ra/radicle-artifact/package.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ra/radicle-artifact/package.nix b/pkgs/by-name/ra/radicle-artifact/package.nix
index 61b4a87fd225..e7fc674668de 100644
--- a/pkgs/by-name/ra/radicle-artifact/package.nix
+++ b/pkgs/by-name/ra/radicle-artifact/package.nix
@@ -3,7 +3,8 @@
   rustPlatform,
   fetchFromRadicle,
   pkg-config,
-  libgit2,
+  aws-lc,
+  libgit2_2,
   stdenv,
   gitMinimal,
   versionCheckHook,
@@ -12,7 +13,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "radicle-artifact";
-  version = "0.24.0";
+  version = "0.25.0";
 
   __structuredAttrs = true;
 
@@ -20,14 +21,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
     seed = "radicle.norman.life";
     repo = "z4VYyJ9KuwMNkXGQnmKuGPGKw3inv";
     tag = "releases/${finalAttrs.version}";
-    hash = "sha256-tHAKbHMW0s6ogWjxdHfQQo8TKA0mKUoN8C56O3YbiwE=";
+    hash = "sha256-791YRYrjfinkJyZO4OcplmX8WNAnKpRZw6g3HqbSVgU=";
   };
 
-  cargoHash = "sha256-D5gwIsbWoRPqJtfGbfHqB7+4hElz+m4tcY2tMxtFSYw=";
+  cargoHash = "sha256-SHEKcSYEfHnfmfZshZXgAD6FhDrxHrBoqosE+n+8WBg=";
 
   nativeBuildInputs = [ pkg-config ];
 
-  buildInputs = [ libgit2 ];
+  buildInputs = [
+    aws-lc
+    libgit2_2
+  ];
 
   nativeCheckInputs = [ gitMinimal ];
 
