From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] boxfort: fix strictDeps attribute
Date: Sun, 11 Jan 2026 05:17:25 +0000
Message-ID: <478929.patch.e7058731feb5@nixpkgs.nixlore.dev>
In-Reply-To: <478929@nixpkgs.nixlore.dev>
References: <478929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478929/commits/e7058731feb5f2f7188532c4ff0a7a46b127b58a
X-GitHub-Login: DeimElias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/boxfort/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bo/boxfort/package.nix b/pkgs/by-name/bo/boxfort/package.nix
index 062cf4266cee..6ea92d8767c5 100644
--- a/pkgs/by-name/bo/boxfort/package.nix
+++ b/pkgs/by-name/bo/boxfort/package.nix
@@ -5,6 +5,7 @@
   pkg-config,
   meson,
   ninja,
+  python3,
   python3Packages,
   gitMinimal,
   testers,
@@ -15,7 +16,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "0.1.9";
 
   __structuredAttrs = true;
-  __strictDeps = true;
+  strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "Snaipe";
@@ -29,10 +30,11 @@ stdenv.mkDerivation (finalAttrs: {
     ninja
     pkg-config
     gitMinimal
+    python3
   ];
 
   preConfigure = ''
-    patchShebangs ci/isdir.py
+    patchShebangs --build ci/isdir.py
   '';
 
   nativeCheckInputs = with python3Packages; [ cram ];
