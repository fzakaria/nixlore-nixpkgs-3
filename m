From: "Bernard Fortz" <bernard.fortz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitwig-studio-beta: 6.2-beta1 -> 6.2-beta3
Date: Thu, 24 Dec 2026 14:01:12 +0000
Message-ID: <606930.patch.0a3d8817c775@nixpkgs.nixlore.dev>
In-Reply-To: <606930@nixpkgs.nixlore.dev>
References: <606930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606930/commits/0a3d8817c7750ecc9df764cf2843fece7f8ec30b
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bitwig-studio-beta/package.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/bi/bitwig-studio-beta/package.nix b/pkgs/by-name/bi/bitwig-studio-beta/package.nix
index 1fbd362018d2..d9b2f89998ad 100644
--- a/pkgs/by-name/bi/bitwig-studio-beta/package.nix
+++ b/pkgs/by-name/bi/bitwig-studio-beta/package.nix
@@ -43,14 +43,14 @@
 stdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
   pname = "bitwig-studio-beta";
-  version = "6.2-beta1";
+  version = "6.2-beta3";
 
   src = fetchurl {
     name = "bitwig-studio-${finalAttrs.version}.deb";
     url = "https://www.bitwig.com/dl/Bitwig%20Studio/${
       builtins.replaceStrings [ "-beta" ] [ "%20Beta%20" ] finalAttrs.version
     }/installer_linux";
-    hash = "sha256-vwbQDVgh5+Lge2um2iLgli3CUok8sRA9ofmpeHkPl2E=";
+    hash = "sha256-XMFtUHbFsLaqcVV+gZ1DX4GHHBvXgwBwh6vNjUCsiEg=";
   };
 
   strictDeps = true;
@@ -146,13 +146,8 @@ stdenv.mkDerivation (finalAttrs: {
       done
 
       install -D ${wrapper} "$out"/bin/bitwig-studio
-      # Bitwig 6.2's SVG renderer parses numbers using the current locale:
-      # with a comma decimal separator (e.g. fr_BE, de_DE), coordinates such
-      # as "9.5" are misread and most UI icons (play, record, ...) are not drawn.
-      # Force a C numeric locale; the UI language is not affected.
       wrapProgram "$out"/bin/bitwig-studio \
         --prefix PATH : ${lib.makeBinPath [ bubblewrap ]} \
-        --set LC_NUMERIC C \
         --prefix LD_LIBRARY_PATH : "${
           lib.makeLibraryPath [
             alsa-lib
