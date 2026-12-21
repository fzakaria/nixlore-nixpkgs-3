From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] mtr: modernize
Date: Mon, 21 Dec 2026 08:33:01 +0000
Message-ID: <605385.patch.1a21daa7dc6e@nixpkgs.nixlore.dev>
In-Reply-To: <605385@nixpkgs.nixlore.dev>
References: <605385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605385/commits/1a21daa7dc6e8fa22bde54f0b4a34878206bda8c
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/mt/mtr/package.nix | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/mt/mtr/package.nix b/pkgs/by-name/mt/mtr/package.nix
index da646238a720..77a635524327 100644
--- a/pkgs/by-name/mt/mtr/package.nix
+++ b/pkgs/by-name/mt/mtr/package.nix
@@ -7,24 +7,28 @@
   libcap,
   ncurses,
   jansson,
+  versionCheckHook,
   withGtk ? false,
   gtk3,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "mtr${lib.optionalString withGtk "-gui"}";
   version = "0.96";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "traviscross";
     repo = "mtr";
-    rev = "v${version}";
-    sha256 = "sha256-Oit0jEm1g+jYCIoTak/mcdlF14GDkDOAWKmX2mYw30M=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Oit0jEm1g+jYCIoTak/mcdlF14GDkDOAWKmX2mYw30M=";
   };
 
   # we need this before autoreconfHook does its thing
   postPatch = ''
-    echo ${version} > .tarball-version
+    echo ${finalAttrs.version} > .tarball-version
   '';
 
   # and this after autoreconfHook has generated Makefile.in
@@ -47,6 +51,9 @@ stdenv.mkDerivation rec {
   ++ lib.optional withGtk gtk3
   ++ lib.optional stdenv.hostPlatform.isLinux libcap;
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   enableParallelBuilding = true;
 
   outputs = [
@@ -67,4 +74,4 @@ stdenv.mkDerivation rec {
     mainProgram = "mtr";
     platforms = lib.platforms.unix;
   };
-}
+})
