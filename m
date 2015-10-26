From: "Asko Soukka" <asko.soukka@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] darwin: R: add fixed cf-private framework
Date: Mon, 26 Oct 2015 12:57:44 +0000
Message-ID: <10623.patch.4169d58ef6ce@nixpkgs.nixlore.dev>
In-Reply-To: <10623@nixpkgs.nixlore.dev>
References: <10623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10623/commits/4169d58ef6ce9d84c875aac0a443c79e2eca3c3a
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/R/default.nix | 4 ++--
 pkgs/top-level/all-packages.nix              | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/science/math/R/default.nix b/pkgs/applications/science/math/R/default.nix
index c8fe14146d6a..1ba3a5f50072 100644
--- a/pkgs/applications/science/math/R/default.nix
+++ b/pkgs/applications/science/math/R/default.nix
@@ -4,7 +4,7 @@
 , imake, which, jdk, openblas, curl
 , tzdata
 , withRecommendedPackages ? true
-, Cocoa, Foundation, libobjc
+, Cocoa, Foundation, cf-private, libobjc
 }:
 
 stdenv.mkDerivation rec {
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
     texLive xz zlib less texinfo graphviz icu pkgconfig bison imake
     which jdk openblas curl ]
     ++ stdenv.lib.optionals (!stdenv.isDarwin) [ tcl tk ]
-    ++ stdenv.lib.optionals stdenv.isDarwin (darwinFrameworks ++ [ Cocoa Foundation libobjc ]);
+    ++ stdenv.lib.optionals stdenv.isDarwin (darwinFrameworks ++ [ Cocoa Foundation cf-private libobjc ]);
 
   patches = [ ./no-usr-local-search-paths.patch ];
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 32cabe4f5fb8..8526198e4273 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9091,7 +9091,7 @@ let
     openblas = openblasCompat;
     withRecommendedPackages = false;
     inherit (darwin.apple_sdk.frameworks) Cocoa Foundation;
-    inherit (darwin) libobjc;
+    inherit (darwin) cf-private libobjc;
   };
 
   rWrapper = callPackage ../development/r-modules/wrapper.nix {
