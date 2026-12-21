From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dokieli: 0-unstable-2026-12-19 -> 0-unstable-2026-12-21
Date: Mon, 21 Dec 2026 13:17:25 +0000
Message-ID: <605528.patch.6a5fc95211a1@nixpkgs.nixlore.dev>
In-Reply-To: <605528@nixpkgs.nixlore.dev>
References: <605528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605528/commits/6a5fc95211a1957ab54559ae5c0e1afe085a2e1b
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/do/dokieli/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/do/dokieli/package.nix b/pkgs/by-name/do/dokieli/package.nix
index 8f77f2ecab27..5c71dd0eda05 100644
--- a/pkgs/by-name/do/dokieli/package.nix
+++ b/pkgs/by-name/do/dokieli/package.nix
@@ -14,19 +14,23 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "dokieli";
-  version = "0-unstable-2026-12-19";
+  version = "0-unstable-2026-12-21";
 
   src = fetchFromGitHub {
     owner = "dokieli";
     repo = "dokieli";
-    rev = "13e1da17dc7b4990c6ecb94bef3a3b66efbb27f8";
-    hash = "sha256-rLp8wan0lK1jWSNhaLfhriaUls/QRz2SUN6RKRFcOJo=";
+    rev = "a6645c496db897e117fb45d841d2855ecc8fa988";
+    hash = "sha256-s9xFg37NG78H1g0He2IIsCuT8qGjFOG+eCXjdIJqL5I=";
+    postCheckout = "git -C $out rev-parse HEAD > $out/.gitrev";
   };
 
-  # fails in `preInstall` without doing this
   postPatch = ''
+    # fails in `preInstall` without doing this
     substituteInPlace package.json \
       --replace-fail "postinstall" "dont-postinstall"
+    # replace commitHash with git rev instead of adding git to runtime PATH
+    substituteInPlace webpack.config.cjs \
+      --replace-fail "commitHash = exec" "commitHash = \"$(< .gitrev)\"; //"
   '';
 
   missingHashes = ./missing-hashes.json;
@@ -37,9 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildPhase = ''
     runHook preBuild
-
     yarn build
-
     runHook postBuild
   '';
 
