From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kronosnet: enable strictDeps, structuredAttrs, modernize
Date: Tue, 15 Dec 2026 14:08:45 +0000
Message-ID: <602789.patch.321723753e54@nixpkgs.nixlore.dev>
In-Reply-To: <602789@nixpkgs.nixlore.dev>
References: <602789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602789/commits/321723753e5499539504db6d208e4b2d51f3c5e0
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kr/kronosnet/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/kr/kronosnet/package.nix b/pkgs/by-name/kr/kronosnet/package.nix
index 894f45243e50..8dadaa7cc5d5 100644
--- a/pkgs/by-name/kr/kronosnet/package.nix
+++ b/pkgs/by-name/kr/kronosnet/package.nix
@@ -17,12 +17,16 @@
   zlib,
   zstd,
   doxygen,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "kronosnet";
   version = "1.33";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "kronosnet";
     repo = "kronosnet";
@@ -51,6 +55,8 @@ stdenv.mkDerivation (finalAttrs: {
     zstd
   ];
 
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
   meta = {
     description = "VPN on steroids";
     homepage = "https://kronosnet.org/";
@@ -59,5 +65,9 @@ stdenv.mkDerivation (finalAttrs: {
       gpl2Plus
     ];
     maintainers = with lib.maintainers; [ ryantm ];
+    pkgConfigModules = [
+      "libknet"
+      "libnozzle"
+    ];
   };
 })
