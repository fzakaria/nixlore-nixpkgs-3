From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/23] libgtop: 2.41.3 -> 2.41.5
Date: Tue, 29 Dec 2026 22:18:28 +0000
Message-ID: <609170.patch.5fc804446044@nixpkgs.nixlore.dev>
In-Reply-To: <609170@nixpkgs.nixlore.dev>
References: <609170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609170/commits/5fc8044460445537e6f478267a20d3a2945b93d3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/libgtop/-/compare/2.41.3...2.41.5

(cherry picked from commit aa2e0bded67f68092171ab79044ab4cdc9266e4e)
---
 pkgs/by-name/li/libgtop/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libgtop/package.nix b/pkgs/by-name/li/libgtop/package.nix
index 0d41ee8bcee2..11beeca42d03 100644
--- a/pkgs/by-name/li/libgtop/package.nix
+++ b/pkgs/by-name/li/libgtop/package.nix
@@ -14,7 +14,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libgtop";
-  version = "2.41.3";
+  version = "2.41.5";
 
   outputs = [
     "out"
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/libgtop/${lib.versions.majorMinor finalAttrs.version}/libgtop-${finalAttrs.version}.tar.xz";
-    hash = "sha256-d1Z235WOLqJFL3Vo8osupYEGPTEnc91cC3Ykwbmy2ow=";
+    hash = "sha256-4j5YNFyM1NuZE4yk/WjqkDD49o90zKnVqI3UgOXUJII=";
   };
 
   nativeBuildInputs = [
@@ -43,7 +43,6 @@ stdenv.mkDerivation (finalAttrs: {
   passthru = {
     updateScript = gnome.updateScript {
       packageName = "libgtop";
-      versionPolicy = "odd-unstable";
     };
   };
 
