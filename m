From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libclipboard: set passthru.tests.pkg-config
Date: Mon, 14 Dec 2026 23:27:43 +0000
Message-ID: <602559.patch.03b9320606ce@nixpkgs.nixlore.dev>
In-Reply-To: <602559@nixpkgs.nixlore.dev>
References: <602559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602559/commits/03b9320606cee869ba7e3386e3246d069d890dc3
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libclipboard/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libclipboard/package.nix b/pkgs/by-name/li/libclipboard/package.nix
index 19ea043d8432..b243593e65c5 100644
--- a/pkgs/by-name/li/libclipboard/package.nix
+++ b/pkgs/by-name/li/libclipboard/package.nix
@@ -7,6 +7,7 @@
   libxau,
   libxdmcp,
   lib,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -22,7 +23,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     substituteInPlace CMakeLists.txt \
-      --replace-fail "cmake_minimum_required(VERSION 2.8)" "cmake_minimum_required(VERSION 3.10)"
+      --replace-fail "cmake_minimum_required(VERSION 2.8)" "cmake_minimum_required(VERSION 3.10)" \
+      --replace-fail "set(LIBCLIPBOARD_VERSION_MINOR 0" "set(LIBCLIPBOARD_VERSION_MINOR 1"
   '';
 
   buildInputs = [
@@ -41,6 +43,11 @@ stdenv.mkDerivation (finalAttrs: {
     "dev"
   ];
 
+  passthru.tests.pkg-config = testers.hasPkgConfigModules {
+    package = finalAttrs.finalPackage;
+    versionCheck = true;
+  };
+
   meta = {
     description = "Lightweight cross-platform clipboard library";
     homepage = "https://jtanx.github.io/libclipboard";
@@ -48,5 +55,6 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.unix;
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.sigmanificient ];
+    pkgConfigModules = [ "libclipboard" ];
   };
 })
