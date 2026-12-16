From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libnsl: enable strictDeps, enable structuredAttrs, modernize
Date: Wed, 16 Dec 2026 18:05:31 +0000
Message-ID: <603314.patch.05f18f700eef@nixpkgs.nixlore.dev>
In-Reply-To: <603314@nixpkgs.nixlore.dev>
References: <603314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603314/commits/05f18f700eef65920455b430ed29bc9ef5c1ed99
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libnsl/package.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libnsl/package.nix b/pkgs/by-name/li/libnsl/package.nix
index 2a7ab1f903d1..738ce4a3edc7 100644
--- a/pkgs/by-name/li/libnsl/package.nix
+++ b/pkgs/by-name/li/libnsl/package.nix
@@ -5,6 +5,7 @@
   autoreconfHook,
   libtirpc,
   pkg-config,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -14,8 +15,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "thkukuk";
     repo = "libnsl";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-bCToqXVE4RZcoZ2eTNZcVHyzKlWyIpSAssQCOZcfmEA=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-bCToqXVE4RZcoZ2eTNZcVHyzKlWyIpSAssQCOZcfmEA=";
   };
 
   outputs = [
@@ -29,11 +30,18 @@ stdenv.mkDerivation (finalAttrs: {
   ];
   buildInputs = [ libtirpc ];
 
+  strictDeps = true;
+
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
+  __structuredAttrs = true;
+
   meta = {
     description = "Client interface library for NIS(YP) and NIS+";
     homepage = "https://github.com/thkukuk/libnsl";
     license = lib.licenses.lgpl21;
     maintainers = [ ];
     platforms = lib.platforms.linux;
+    pkgConfigModules = [ "libnsl" ];
   };
 })
