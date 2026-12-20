From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] xits-math: cleanup
Date: Sun, 20 Dec 2026 19:23:05 +0000
Message-ID: <605175.patch.0f08b7115aaa@nixpkgs.nixlore.dev>
In-Reply-To: <605175@nixpkgs.nixlore.dev>
References: <605175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605175/commits/0f08b7115aaa43499d2d1237fc9f8bdaed614cb1
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xi/xits-math/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/xi/xits-math/package.nix b/pkgs/by-name/xi/xits-math/package.nix
index f5b02f9d7cc3..f68b3eb7a392 100644
--- a/pkgs/by-name/xi/xits-math/package.nix
+++ b/pkgs/by-name/xi/xits-math/package.nix
@@ -1,20 +1,20 @@
 {
   lib,
-  stdenv,
+  stdenvNoCC,
   fetchFromGitHub,
   python3Packages,
   installFonts,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "xits-math";
   version = "1.302";
 
   src = fetchFromGitHub {
     owner = "aliftype";
     repo = "xits";
-    rev = "v${finalAttrs.version}";
-    sha256 = "1x3r505dylz9rz8dj98h5n9d0zixyxmvvhnjnms9qxdrz9bxy9g1";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-4SXfV/q5dZx0tdLCvWv3PX7Qki0QJdnQz+lT3wooefQ=";
   };
 
   nativeBuildInputs =
