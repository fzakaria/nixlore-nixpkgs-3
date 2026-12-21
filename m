From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dokieli: 0-unstable-2026-12-19 -> 0-unstable-2026-12-24
Date: Mon, 21 Dec 2026 13:17:25 +0000
Message-ID: <605528.patch.b2be80820cac@nixpkgs.nixlore.dev>
In-Reply-To: <605528@nixpkgs.nixlore.dev>
References: <605528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605528/commits/b2be80820cac5a2f60637b766b14e6a10b604acb
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/do/dokieli/package.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/do/dokieli/package.nix b/pkgs/by-name/do/dokieli/package.nix
index 8f77f2ecab27..8434fecb8ed6 100644
--- a/pkgs/by-name/do/dokieli/package.nix
+++ b/pkgs/by-name/do/dokieli/package.nix
@@ -14,19 +14,27 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "dokieli";
-  version = "0-unstable-2026-12-19";
+  version = "0-unstable-2026-12-24";
 
   src = fetchFromGitHub {
     owner = "dokieli";
     repo = "dokieli";
-    rev = "13e1da17dc7b4990c6ecb94bef3a3b66efbb27f8";
-    hash = "sha256-rLp8wan0lK1jWSNhaLfhriaUls/QRz2SUN6RKRFcOJo=";
+    rev = "2c4dcb9d76d1c406c2228114c56317d5433d9d4e";
+    hash = "sha256-qsq+k1iIP9lkzSHZ+X3Oe4KnytJ2Om4Ql6KDS0Xzh8I=";
+    postCheckout = ''
+      git -C $out rev-parse --short HEAD > $out/.short-rev
+      git -C $out rev-parse HEAD > $out/.rev
+    '';
   };
 
-  # fails in `preInstall` without doing this
   postPatch = ''
+    # fails in `preInstall` without doing this
     substituteInPlace package.json \
       --replace-fail "postinstall" "dont-postinstall"
+    # replace commitHash with git rev instead of adding git to runtime PATH
+    substituteInPlace webpack.config.cjs \
+      --replace-fail "commitHash = exec" "commitHash = \"$(< .short-rev)\"; //exec" \
+      --replace-fail "commitHashFull = exec" "commitHashFull = \"$(< .rev)\"; //exec"
   '';
 
   missingHashes = ./missing-hashes.json;
