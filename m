From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@higgsboson.tk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] buildRustPackage: use frozen cargo fetches
Date: Sat, 21 Jan 2017 18:06:47 +0000
Message-ID: <22021.patch.3d855d1c29f2@nixpkgs.nixlore.dev>
In-Reply-To: <22021@nixpkgs.nixlore.dev>
References: <22021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22021/commits/3d855d1c29f2542bae0ce910d9614ac0dfeaa001
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cargo will not try to download anything from the web but will instead
return a clean error message stating which dependency is not up to date.
---
 pkgs/build-support/rust/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
index a69ef5c6b07f..ae1ae3b75742 100644
--- a/pkgs/build-support/rust/default.nix
+++ b/pkgs/build-support/rust/default.nix
@@ -71,7 +71,7 @@ in stdenv.mkDerivation (args // {
     (
         cd $sourceRoot
 
-        cargo fetch
+        cargo fetch --frozen
         cargo clean
     )
   '' + (args.postUnpack or "");
