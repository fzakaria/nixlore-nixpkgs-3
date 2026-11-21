From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] boxfort: fix strictDeps attribute
Date: Sat, 21 Nov 2026 12:32:10 +0000
Message-ID: <591265.patch.d037b9b22f1f@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/d037b9b22f1f32cb0d39adcd8188002b0376d9eb
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121123210.9wP0rgCUGIaxNMM6zvs7zpbvQhowhawpycLXpMTpjVU@z>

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
