From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_xchm:_1.40_=E2=86=92_1.50?=
Date: Fri, 18 Dec 2026 19:24:16 +0000
Message-ID: <604363.patch.89b3d2b49d15@nixpkgs.nixlore.dev>
In-Reply-To: <604363@nixpkgs.nixlore.dev>
References: <604363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604363/commits/89b3d2b49d15b41a83e726ea7e0bc55d7246c7ad
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xc/xchm/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/xc/xchm/package.nix b/pkgs/by-name/xc/xchm/package.nix
index 030affecedb5..49720fe45a47 100644
--- a/pkgs/by-name/xc/xchm/package.nix
+++ b/pkgs/by-name/xc/xchm/package.nix
@@ -4,20 +4,20 @@
   fetchFromGitHub,
   autoreconfHook,
   wxwidgets_3_2,
-  chmlib,
   libintl,
+  libmspack,
   desktopToDarwinBundle,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xchm";
-  version = "1.40";
+  version = "1.50";
 
   src = fetchFromGitHub {
     owner = "rzvncj";
     repo = "xCHM";
     rev = finalAttrs.version;
-    sha256 = "sha256-83u13OINHH1poImsyi75mjRZTWu7nvhxKbnF29Cjk0c=";
+    sha256 = "sha256-b8JnCrigvnaWYoF6WjCNJwMoQZUosZ7fyEBFLC5ixM0=";
   };
 
   strictDeps = true;
@@ -32,8 +32,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     wxwidgets_3_2
-    chmlib
     libintl # NLS where libc has no gettext
+    libmspack
   ];
 
   configureFlags = [ "--with-wx-prefix=${wxwidgets_3_2}" ];
