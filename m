From: =?utf-8?q?Guillaume_Mass=C3=A9?= <masgui@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Following name convention for popcorntime
Date: Tue, 07 Jul 2015 14:26:44 +0000
Message-ID: <8684.patch.7bab5ee5d017@nixpkgs.nixlore.dev>
In-Reply-To: <8684@nixpkgs.nixlore.dev>
References: <8684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8684/commits/7bab5ee5d017d9124bdb99d48adf331a656cb3ec
X-GitHub-Login: MasseGuillaume
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

http://nixos.org/nixpkgs/manual/#sec-package-naming
---
 pkgs/applications/video/popcorntime/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/video/popcorntime/default.nix b/pkgs/applications/video/popcorntime/default.nix
index 3b47587360e3..45d8c452111f 100644
--- a/pkgs/applications/video/popcorntime/default.nix
+++ b/pkgs/applications/video/popcorntime/default.nix
@@ -32,7 +32,9 @@ let
     };
 
   popcorntimePackage = stdenv.mkDerivation rec {
-    name = "popcorntime-package-${version}";
+    name = 
+      if fromCi then "popcorntime-git-2015-07-07"
+                else "popcorntime-${version}";
     src = fetchurl fetchurlConf;
     sourceRoot = ".";
     installPhase = ''
