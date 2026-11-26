From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 075/100] simple-live-app: use finalAttrs
Date: Thu, 26 Nov 2026 14:41:43 +0000
Message-ID: <593662.patch.c94125f90e1a@nixpkgs.nixlore.dev>
In-Reply-To: <593662@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662/commits/c94125f90e1a77ef4b5ed39a95498af29475d973
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126144143._r0PLjHrlFOCCQzmbHn-4JpnpPtJDOUmSPLzzU8N2W8@z>

---
 pkgs/by-name/si/simple-live-app/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/si/simple-live-app/package.nix b/pkgs/by-name/si/simple-live-app/package.nix
index 5898181e7fdc..6b91f59c5c4c 100644
--- a/pkgs/by-name/si/simple-live-app/package.nix
+++ b/pkgs/by-name/si/simple-live-app/package.nix
@@ -8,18 +8,18 @@
   copyDesktopItems,
 }:
 
-flutter332.buildFlutterApplication rec {
+flutter332.buildFlutterApplication (finalAttrs: {
   pname = "simple-live-app";
   version = "1.8.6";
 
   src = fetchFromGitHub {
     owner = "xiaoyaocz";
     repo = "dart_simple_live";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-6kEty4QZZQW3Xzz4213ThC4FF+quMNE4oAuZ1limxFg=";
   };
 
-  sourceRoot = "${src.name}/simple_live_app";
+  sourceRoot = "${finalAttrs.src.name}/simple_live_app";
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
 
@@ -64,4 +64,4 @@ flutter332.buildFlutterApplication rec {
     maintainers = [ ];
     platforms = lib.platforms.linux;
   };
-}
+})
