From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/54] mpv-unwrapped: use meta.pkgConfigModules
Date: Fri, 25 Dec 2026 13:44:27 +0000
Message-ID: <607221.patch.b0e017e4768a@nixpkgs.nixlore.dev>
In-Reply-To: <607221@nixpkgs.nixlore.dev>
References: <607221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607221/commits/b0e017e4768a70a4da7ffcc32400c679555c3012
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225134427.FbCr0mRYyJ4IZ0A11BAyQSIMO343vp-NJNoTFPQwTBA@z>

---
 pkgs/by-name/mp/mpv-unwrapped/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mp/mpv-unwrapped/package.nix b/pkgs/by-name/mp/mpv-unwrapped/package.nix
index 3f1a1a0074e7..84ffec1711fe 100644
--- a/pkgs/by-name/mp/mpv-unwrapped/package.nix
+++ b/pkgs/by-name/mp/mpv-unwrapped/package.nix
@@ -302,7 +302,6 @@ stdenv.mkDerivation (finalAttrs: {
 
       pkg-config = testers.hasPkgConfigModules {
         package = finalAttrs.finalPackage;
-        moduleNames = [ "mpv" ];
       };
     };
   };
@@ -326,5 +325,6 @@ stdenv.mkDerivation (finalAttrs: {
       SchweGELBin
     ];
     platforms = lib.platforms.unix;
+    pkgConfigModules = [ "mpv" ];
   };
 })
