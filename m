From: "Alexander Sieg" <alex@xanderio.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsoundio: 2.0.0 -> 2.0.1-7
Date: Sun, 27 Dec 2026 13:13:03 +0000
Message-ID: <608044.patch.508e5ddb8ac4@nixpkgs.nixlore.dev>
In-Reply-To: <608044@nixpkgs.nixlore.dev>
References: <608044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608044/commits/508e5ddb8ac4b32278935cae7d63e725dadda1a9
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libsoundio/package.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/li/libsoundio/package.nix b/pkgs/by-name/li/libsoundio/package.nix
index d3dc8d8a28f9..c267e4eccbfa 100644
--- a/pkgs/by-name/li/libsoundio/package.nix
+++ b/pkgs/by-name/li/libsoundio/package.nix
@@ -9,14 +9,16 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "2.0.0";
+  version = "2.0.1-7";
   pname = "libsoundio";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "andrewrk";
     repo = "libsoundio";
     rev = finalAttrs.version;
-    sha256 = "12l4rvaypv87vigdrmjz48d4d6sq4gfxf5asvnc4adyabxb73i4x";
+    sha256 = "sha256-JQ6TH6zf1wNb4al0v5MgcR12KQL6CKSVXbf1KKJevwA=";
   };
 
   # cmake 4 compatibility
@@ -34,12 +36,6 @@ stdenv.mkDerivation (finalAttrs: {
     alsa-lib
   ];
 
-  cmakeFlags = lib.optionals stdenv.hostPlatform.isDarwin [
-    "-DBUILD_TESTS=OFF"
-  ];
-
-  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-Wno-strict-prototypes";
-
   meta = {
     description = "Cross platform audio input and output";
     homepage = "http://libsound.io/";
