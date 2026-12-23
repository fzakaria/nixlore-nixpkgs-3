From: "Keto" <therealketo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ldid-procursus: 2.1.5-procursus7 -> 2.1.5-procursus8
Date: Wed, 23 Dec 2026 22:43:01 +0000
Message-ID: <606679.patch.b1ff882fd70d@nixpkgs.nixlore.dev>
In-Reply-To: <606679@nixpkgs.nixlore.dev>
References: <606679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606679/commits/b1ff882fd70d14f6d175c01e8b5c369dbd4cf6ef
X-GitHub-Login: TheRealKeto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ld/ldid-procursus/package.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ld/ldid-procursus/package.nix b/pkgs/by-name/ld/ldid-procursus/package.nix
index c49c6b3042d7..1232d2f675e6 100644
--- a/pkgs/by-name/ld/ldid-procursus/package.nix
+++ b/pkgs/by-name/ld/ldid-procursus/package.nix
@@ -3,7 +3,6 @@
   stdenv,
   fetchFromGitHub,
   installShellFiles,
-  fetchpatch,
   pkg-config,
   libplist,
   openssl,
@@ -11,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ldid-procursus";
-  version = "2.1.5-procursus7";
+  version = "2.1.5-procursus8";
 
   src = fetchFromGitHub {
     owner = "ProcursusTeam";
     repo = "ldid";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-QnSmWY9zCOPYAn2VHc5H+VQXjTCyr0EuosxvKGGpDtQ=";
+    hash = "sha256-v4Y2z5nvmNzIqkMr5NHEXP3O9migF+YzVQQgw590uEw=";
   };
 
   nativeBuildInputs = [
@@ -30,19 +29,10 @@ stdenv.mkDerivation (finalAttrs: {
     openssl
   ];
 
-  stripDebugFlags = [ "--strip-unneeded" ];
   makeFlags = [ "PREFIX=${placeholder "out"}" ];
 
   dontConfigure = true;
 
-  patches = [
-    (fetchpatch {
-      name = "fix-memory-issues-with-various-entitlements.patch";
-      url = "https://github.com/ProcursusTeam/ldid/commit/f38a095aa0cc721c40050cb074116c153608a11b.patch";
-      hash = "sha256-D5o/E2tCbuNOv2D9UVaLEx8ZiwSB/wT0hf7XaTGzxE0=";
-    })
-  ];
-
   postPatch = ''
     substituteInPlace Makefile \
       --replace-fail "pkg-config" "$PKG_CONFIG"
