From: "assembledev" <299203145+assembledev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] karakeep: fix evaluation with pnpm_11
Date: Fri, 25 Dec 2026 16:34:51 +0000
Message-ID: <607287.patch.0805e591dce0@nixpkgs.nixlore.dev>
In-Reply-To: <607287@nixpkgs.nixlore.dev>
References: <607287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607287/commits/0805e591dce043f5967781f882e7b30bb22160b4
X-GitHub-Login: assembledev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/karakeep/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ka/karakeep/package.nix b/pkgs/by-name/ka/karakeep/package.nix
index 5a67bf181669..7250085ef4d8 100644
--- a/pkgs/by-name/ka/karakeep/package.nix
+++ b/pkgs/by-name/ka/karakeep/package.nix
@@ -12,7 +12,7 @@
   python3,
   srcOnly,
   removeReferencesTo,
-  pnpm_11_27_0,
+  pnpm_11,
   fetchPnpmDeps,
   pnpmConfigHook,
   versionCheckHook,
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     nodejs
     node-gyp
     pnpmConfigHook
-    pnpm_11_27_0
+    pnpm_11
   ];
 
   buildInputs = [
@@ -64,9 +64,9 @@ stdenv.mkDerivation (finalAttrs: {
       src
       patches
       ;
-    pnpm = pnpm_11_27_0;
+    pnpm = pnpm_11;
     fetcherVersion = 4;
-    hash = "sha256-NdJtw0RoGVlXaxGnpPF09P2H+xhfH1antgmUJz0kzFE=";
+    hash = "sha256-B66ta91nInnrmR9OIzdx2gPsb0gMvaMkKtXa9PcDWWw=";
   };
   buildPhase = ''
     runHook preBuild
