From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] hedgewars: enable strictDeps
Date: Sat, 26 Dec 2026 13:29:26 +0000
Message-ID: <607636.patch.0d434c80ba6d@nixpkgs.nixlore.dev>
In-Reply-To: <607636@nixpkgs.nixlore.dev>
References: <607636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607636/commits/0d434c80ba6d0ecae49f9410504cf322cd64c03d
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/hedgewars/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/he/hedgewars/package.nix b/pkgs/by-name/he/hedgewars/package.nix
index 8973ae91498d..6533e918da65 100644
--- a/pkgs/by-name/he/hedgewars/package.nix
+++ b/pkgs/by-name/he/hedgewars/package.nix
@@ -60,12 +60,16 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  strictDeps = true;
+
   nativeBuildInputs = [
     cmake
+    fpc
     pkg-config
     qttools
     wrapQtAppsHook
-  ];
+  ]
+  ++ lib.optional withServer ghc;
 
   buildInputs = [
     SDL2_ttf
@@ -73,14 +77,12 @@ stdenv.mkDerivation (finalAttrs: {
     SDL2
     SDL2_mixer
     SDL2_image
-    fpc
     lua5_1
     ffmpeg
     libglut
     physfs
     qtbase
-  ]
-  ++ lib.optional withServer ghc;
+  ];
 
   cmakeFlags = [
     "-DNOVERSIONINFOUPDATE=ON"
