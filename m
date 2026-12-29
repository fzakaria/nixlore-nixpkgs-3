From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libdbusmenu{,-gtk3}: enable strictDeps, structuredAttrs, use --replace-fail
Date: Tue, 29 Dec 2026 13:45:04 +0000
Message-ID: <608934.patch.07843e4fc2b3@nixpkgs.nixlore.dev>
In-Reply-To: <608934@nixpkgs.nixlore.dev>
References: <608934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608934/commits/07843e4fc2b36cb09d52e46f49271d5d5f06dfbb
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libdbusmenu/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libdbusmenu/package.nix b/pkgs/by-name/li/libdbusmenu/package.nix
index 91b28c8bfb2b..0960995fdbac 100644
--- a/pkgs/by-name/li/libdbusmenu/package.nix
+++ b/pkgs/by-name/li/libdbusmenu/package.nix
@@ -42,6 +42,8 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optional withGtk3 gtk3;
 
+  strictDeps = true;
+
   patches = [
     ./requires-glib.patch
   ];
@@ -49,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     for f in {configure,ltmain.sh,m4/libtool.m4}; do
       substituteInPlace $f \
-        --replace /usr/bin/file ${file}/bin/file
+        --replace-fail /usr/bin/file ${file}/bin/file
     done
   '';
 
@@ -78,6 +80,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Library for passing menu structures across DBus";
     homepage = "https://launchpad.net/dbusmenu";
