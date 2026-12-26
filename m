From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cataclysm-dda{,-git}: fix darwin build by disabling -Werror
Date: Sat, 26 Dec 2026 06:24:23 +0000
Message-ID: <607535.patch.07f848af5cd4@nixpkgs.nixlore.dev>
In-Reply-To: <607535@nixpkgs.nixlore.dev>
References: <607535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607535/commits/07f848af5cd4126c8269703605a0a49f93886c5a
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/ca/cataclysm-dda/common.nix | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ca/cataclysm-dda/common.nix b/pkgs/by-name/ca/cataclysm-dda/common.nix
index 035f3c8f6fb9..0c9e0c874e2d 100644
--- a/pkgs/by-name/ca/cataclysm-dda/common.nix
+++ b/pkgs/by-name/ca/cataclysm-dda/common.nix
@@ -42,20 +42,15 @@ stdenv.mkDerivation (finalAttrs: {
     patchShebangs lang/compile_mo.sh
     substituteInPlace data/fontdata.json \
       --replace-fail 'data/font/' 'font/'
+
+    # Don't fail on warnings added by newer compilers
+    substituteInPlace Makefile --replace-fail '-Werror ' ""
   ''
-  # The Makefile hardcodes a macOS deployment target older than libc++ supports, and builds
-  # with -Werror
+  # The Makefile hardcodes a macOS deployment target older than libc++ supports
   + optionalString stdenv.hostPlatform.isDarwin ''
     sed -i 's/-mmacosx-version-min=[0-9.]*/-mmacosx-version-min=${stdenv.hostPlatform.darwinMinVersion}/' Makefile
   '';
 
-  env.NIX_CFLAGS_COMPILE = toString (
-    optionals stdenv.hostPlatform.isDarwin [ "-Wno-missing-noreturn" ]
-    # GCC 16's -Wsfinae-incomplete fires on forward-declared types used in SFINAE traits;
-    # upstream demotes it to a warning in https://github.com/CleverRaven/Cataclysm-DDA/pull/86841
-    ++ optionals stdenv.cc.isGNU [ "-Wno-error=sfinae-incomplete" ]
-  );
-
   makeFlags = [
     "PREFIX=$(out)"
     "LANGUAGES=all"
