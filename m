From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] libplist: enable strictDeps, structuredAttrs, modernize
Date: Sun, 27 Dec 2026 00:45:14 +0000
Message-ID: <607833.patch.7de6d2cb6f6b@nixpkgs.nixlore.dev>
In-Reply-To: <607833@nixpkgs.nixlore.dev>
References: <607833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607833/commits/7de6d2cb6f6b7e4122189a33bb2cb9cd5b42b897
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libplist/package.nix | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libplist/package.nix b/pkgs/by-name/li/libplist/package.nix
index 66a78b3d711c..78fcdde98041 100644
--- a/pkgs/by-name/li/libplist/package.nix
+++ b/pkgs/by-name/li/libplist/package.nix
@@ -7,6 +7,8 @@
 
   enablePython ? false,
   python3,
+
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -23,20 +25,24 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "libimobiledevice";
     repo = "libplist";
-    rev = finalAttrs.version;
+    tag = finalAttrs.version;
     hash = "sha256-Rc1KwJR+Pb2lN8019q5ywERrR7WA2LuLRiEvNsZSxXc=";
   };
 
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
+  ]
+  ++ lib.optionals enablePython [
+    python3.pkgs.cython
   ];
 
   buildInputs = lib.optionals enablePython [
     python3
-    python3.pkgs.cython
   ];
 
+  strictDeps = true;
+
   preAutoreconf = ''
     export RELEASE_VERSION=${finalAttrs.version}
   '';
@@ -55,6 +61,10 @@ stdenv.mkDerivation (finalAttrs: {
     moveToOutput "lib/${python3.libPrefix}" "$py"
   '';
 
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
+  __structuredAttrs = true;
+
   meta = {
     description = "Library to handle Apple Property List format in binary or XML";
     homepage = "https://github.com/libimobiledevice/libplist";
@@ -62,5 +72,9 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = [ ];
     platforms = lib.platforms.unix;
     mainProgram = "plistutil";
+    pkgConfigModules = [
+      "libplist-2.0"
+      "libplist++-2.0"
+    ];
   };
 })
