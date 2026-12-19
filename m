From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nspr: fix darwin build
Date: Sat, 19 Dec 2026 06:30:14 +0000
Message-ID: <604540.patch.49644c1ff174@nixpkgs.nixlore.dev>
In-Reply-To: <604540@nixpkgs.nixlore.dev>
References: <604540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604540/commits/49644c1ff1748e7a216f2cafc7292a1ff902c254
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixed upstream https://github.com/mozilla/nspr/commit/4aba599acc55f4a88e73b5901ea9d497d4577b4a
---
 pkgs/by-name/ns/nspr/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/ns/nspr/package.nix b/pkgs/by-name/ns/nspr/package.nix
index 3d39ca74feb7..f55190886bc5 100644
--- a/pkgs/by-name/ns/nspr/package.nix
+++ b/pkgs/by-name/ns/nspr/package.nix
@@ -28,10 +28,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   preConfigure = ''
     cd nspr
-  ''
-  + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    substituteInPlace configure --replace-fail '@executable_path/' "$out/lib/"
-    substituteInPlace configure.in --replace-fail '@executable_path/' "$out/lib/"
   '';
 
   env.HOST_CC = "cc";
