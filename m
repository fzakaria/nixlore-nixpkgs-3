From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zmij: add cmakeConfigModules/hasCmakeConfigModules
Date: Wed, 16 Dec 2026 15:46:56 +0000
Message-ID: <603243.patch.da37dbf7c771@nixpkgs.nixlore.dev>
In-Reply-To: <603243@nixpkgs.nixlore.dev>
References: <603243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603243/commits/da37dbf7c77158f8ec3cc7148b5c67001362cea1
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zm/zmij/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/zm/zmij/package.nix b/pkgs/by-name/zm/zmij/package.nix
index cb2e333decd8..2a00330adb80 100644
--- a/pkgs/by-name/zm/zmij/package.nix
+++ b/pkgs/by-name/zm/zmij/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   cmake,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -27,11 +28,16 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "ZMIJ_EXAMPLE" false)
   ];
 
+  passthru.tests.cmake-config = testers.hasCmakeConfigModules {
+    package = finalAttrs.finalPackage;
+  };
+
   meta = {
     description = "Fast floating-point-to-string conversion library";
     homepage = "https://github.com/vitaut/zmij";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ schembriaiden ];
     platforms = lib.platforms.all;
+    cmakeConfigModules = [ "zmij" ];
   };
 })
