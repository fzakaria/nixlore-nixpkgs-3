From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] butterfly: modernize
Date: Thu, 26 Nov 2026 14:41:45 +0000
Message-ID: <593662.patch.a1a9e83c1933@nixpkgs.nixlore.dev>
In-Reply-To: <593662@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662/commits/a1a9e83c19331b5137b0aefc06819decf80314bb
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126144145.Vu0OwEcL2xpDwtpHdz3pyVC_eHW0TY4BGGEv-bNK8XA@z>

---
 pkgs/by-name/bu/butterfly/package.nix | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/bu/butterfly/package.nix b/pkgs/by-name/bu/butterfly/package.nix
index 5e57df137fba..6979c524d782 100644
--- a/pkgs/by-name/bu/butterfly/package.nix
+++ b/pkgs/by-name/bu/butterfly/package.nix
@@ -9,23 +9,20 @@
   dart,
 }:
 
-let
+flutter344.buildFlutterApplication (finalAttrs: {
+  pname = "butterfly";
   version = "2.5.5";
 
   src = fetchFromGitHub {
     owner = "LinwoodDev";
     repo = "Butterfly";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-TRIchx3BK+ImF+oORU922BeOnUKG8nvyOh8luLTpi5E=";
   };
-in
-flutter344.buildFlutterApplication {
-  pname = "butterfly";
-  inherit version src;
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
 
-  sourceRoot = "${src.name}/app";
+  sourceRoot = "${finalAttrs.src.name}/app";
 
   gitHashes = lib.importJSON ./git-hashes.json;
 
@@ -37,7 +34,7 @@ flutter344.buildFlutterApplication {
     pubspecSource =
       runCommand "pubspec.lock.json"
         {
-          inherit src;
+          inherit (finalAttrs) src;
           strictDeps = true;
           __structuredAttrs = true;
           nativeBuildInputs = [ yq-go ];
@@ -91,4 +88,4 @@ flutter344.buildFlutterApplication {
       "x86_64-linux"
     ];
   };
-}
+})
