From: =?utf-8?q?Jan_van_Br=C3=BCgge?= <supermanitu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] veriT: 2021.06.2 -> 2026.05
Date: Wed, 02 Dec 2026 22:02:38 +0000
Message-ID: <596822.patch.223d6fa98d27@nixpkgs.nixlore.dev>
In-Reply-To: <596822@nixpkgs.nixlore.dev>
References: <596822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596822/commits/223d6fa98d27b90e11f540b8d3aacc889fc22a2a
X-GitHub-Login: ETCaton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/verit/package.nix | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ve/verit/package.nix b/pkgs/by-name/ve/verit/package.nix
index 72d82b4c9250..e7a4c8e95b6e 100644
--- a/pkgs/by-name/ve/verit/package.nix
+++ b/pkgs/by-name/ve/verit/package.nix
@@ -2,23 +2,21 @@
   lib,
   gccStdenv,
   fetchurl,
-  autoreconfHook,
   gmp,
   flex,
   bison,
 }:
 
-gccStdenv.mkDerivation {
+gccStdenv.mkDerivation (finalAttrs: {
   pname = "veriT";
-  version = "2021.06.2";
+  version = "2026.05";
 
   src = fetchurl {
-    url = "https://verit.loria.fr/download/2021.06.2/verit-2021.06.2-rmx.tar.gz";
-    sha256 = "1yjvvxnsix0rhilc81ycx1s85dymq366c6zh1hwwd8qxp7k1zca2";
+    url = "https://www.verit-solver.org/download/${finalAttrs.version}/verit-${finalAttrs.version}.tar.gz";
+    sha256 = "sha256-wNN1S1mdAsBENZBkDs770t31YDt63Nj737MbhOWcwvE=";
   };
 
   nativeBuildInputs = [
-    autoreconfHook
     flex
     bison
   ];
@@ -35,9 +33,12 @@ gccStdenv.mkDerivation {
 
   meta = {
     description = "Open, trustable and efficient SMT-solver";
-    homepage = "https://verit.loria.fr/";
+    homepage = "https://www.verit-solver.org/";
     license = lib.licenses.bsd3;
     platforms = lib.platforms.unix;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [
+      jvanbruegge
+      sempiternal-aurora
+    ];
   };
-}
+})
