From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gsm: enable strictDeps, __structuredAttrs, modernize
Date: Mon, 30 Nov 2026 07:37:31 +0000
Message-ID: <595447.patch.ac640aec40e3@nixpkgs.nixlore.dev>
In-Reply-To: <595447@nixpkgs.nixlore.dev>
References: <595447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595447/commits/ac640aec40e390a45306876d5d292efcb2a711e6
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No change in CA hash of the output (when cherry-picked onto master).

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/gs/gsm/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/gs/gsm/package.nix b/pkgs/by-name/gs/gsm/package.nix
index e0e3cfa34696..001e4d1c8d21 100644
--- a/pkgs/by-name/gs/gsm/package.nix
+++ b/pkgs/by-name/gs/gsm/package.nix
@@ -11,13 +11,13 @@ let
   inherit (lib) optionalString;
 in
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "gsm";
   version = "1.0.24";
 
   src = fetchurl {
-    url = "https://www.quut.com/gsm/gsm-${version}.tar.gz";
-    sha256 = "sha256-o8QMZHGSg4P0q/yy6PJAEqH1Yr4vF7jWchRdWYZoGpI=";
+    url = "https://www.quut.com/gsm/gsm-${finalAttrs.version}.tar.gz";
+    hash = "sha256-o8QMZHGSg4P0q/yy6PJAEqH1Yr4vF7jWchRdWYZoGpI=";
   };
 
   patchPhase = ''
@@ -45,11 +45,8 @@ stdenv.mkDerivation rec {
     ''
   );
 
-  preBuild = ''
-    makeFlagsArray+=(CC="$CC")
-  '';
-
   makeFlags = [
+    "CC:=$(CC)"
     "SHELL=${stdenv.shell}"
     "INSTALL_ROOT=$(out)"
   ];
@@ -58,6 +55,9 @@ stdenv.mkDerivation rec {
 
   parallelBuild = false;
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   meta = {
     description = "Lossy speech compression codec";
     homepage = "https://www.quut.com/gsm/";
@@ -67,4 +67,4 @@ stdenv.mkDerivation rec {
     ];
     platforms = lib.platforms.unix;
   };
-}
+})
