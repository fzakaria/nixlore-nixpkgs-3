From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] frogatto: split of native dependencies
Date: Thu, 27 Dec 2018 20:45:29 +0000
Message-ID: <52989.patch.4122ed5ba8e0@nixpkgs.nixlore.dev>
In-Reply-To: <52989@nixpkgs.nixlore.dev>
References: <52989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52989/commits/4122ed5ba8e05b9523bcd7afa2ca01bcefea8ea5
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/frogatto/engine.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/frogatto/engine.nix b/pkgs/games/frogatto/engine.nix
index 2a12217158e1..b49224d258d8 100644
--- a/pkgs/games/frogatto/engine.nix
+++ b/pkgs/games/frogatto/engine.nix
@@ -15,8 +15,11 @@ stdenv.mkDerivation rec {
     fetchSubmodules = true;
   };
 
+  nativeBuildInputs = [
+    which pkgconfig
+  ];
+
   buildInputs = [
-    which
     boost
     SDL2
     SDL2_image
@@ -25,7 +28,6 @@ stdenv.mkDerivation rec {
     glew
     zlib
     icu
-    pkgconfig
     cairo
     libvpx
   ];
