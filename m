From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jpilot: 2.0.2 -> 2.1.0, switch from libgcrypt to openssl
Date: Sat, 19 Dec 2026 10:40:31 +0000
Message-ID: <604602.patch.a845ace0b4bf@nixpkgs.nixlore.dev>
In-Reply-To: <604602@nixpkgs.nixlore.dev>
References: <604602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604602/commits/a845ace0b4bf6208448cdc4055e6c09869a5ea61
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jp/jpilot/package.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/jp/jpilot/package.nix b/pkgs/by-name/jp/jpilot/package.nix
index 84cf5b287410..a0e1f4d96361 100644
--- a/pkgs/by-name/jp/jpilot/package.nix
+++ b/pkgs/by-name/jp/jpilot/package.nix
@@ -6,7 +6,7 @@
   wrapGAppsHook3,
   gtk3,
   intltool,
-  libgcrypt,
+  openssl,
   pilot-link,
   pkg-config,
   sqlite,
@@ -14,17 +14,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "jpilot";
-  version = "2.0.2";
+  version = "2.1.0";
 
   src = fetchFromGitHub {
     owner = "juddmon";
     repo = "jpilot";
     rev = "v${lib.replaceStrings [ "." ] [ "_" ] finalAttrs.version}";
-    hash = "sha256-ja/P6kq53C7drEPWemGMV5fB4BktHrbrxL39jLEGhRI=";
+    hash = "sha256-zxocnWAwV1volt4XsuO2O4rZ7iP1S2W2hwieGpTwogw=";
   };
 
-  patches = [ ./darwin-build.patch ]; # https://github.com/juddmon/jpilot/pull/59
-
   nativeBuildInputs = [
     autoreconfHook
     intltool
@@ -34,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     gtk3
-    libgcrypt
+    openssl
     sqlite
   ];
 
@@ -42,7 +40,10 @@ stdenv.mkDerivation (finalAttrs: {
     NOCONFIGURE=1 ./autogen.sh
   '';
 
-  configureFlags = [ "--with-pilot-prefix=${pilot-link}" ];
+  configureFlags = [
+    "--with-pilot-prefix=${pilot-link}"
+    "--with-openssl"
+  ];
 
   meta = {
     description = "Desktop organizer software for the Palm Pilot";
