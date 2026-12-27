From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] libasyncns: convert to sri hash
Date: Sun, 27 Dec 2026 04:25:59 +0000
Message-ID: <607904.patch.7fd304966978@nixpkgs.nixlore.dev>
In-Reply-To: <607904@nixpkgs.nixlore.dev>
References: <607904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607904/commits/7fd3049669781963ffb49ac6363342aff38b8e9c
X-GitHub-Login: vpayno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libasyncns/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libasyncns/package.nix b/pkgs/by-name/li/libasyncns/package.nix
index 2ead8a3d208a..54d317d1c7d1 100644
--- a/pkgs/by-name/li/libasyncns/package.nix
+++ b/pkgs/by-name/li/libasyncns/package.nix
@@ -10,7 +10,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://0pointer.de/lennart/projects/libasyncns/libasyncns-${finalAttrs.version}.tar.gz";
-    sha256 = "0x5b6lcic4cd7q0bx00x93kvpyzl7n2abbgvqbrlzrfb8vknc6jg";
+    hash = "sha256-Txpm50bL5U/zwvutpYQ99Pu750gdgL4APo0RFhk1q3Q=";
   };
 
   postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
