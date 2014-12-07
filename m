From: "Sergey Mironov" <grrwlf@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eduke32.nix: disable libpng (can't build with it)
Date: Sun, 07 Dec 2014 20:28:24 +0000
Message-ID: <5253.patch.baec112e371d@nixpkgs.nixlore.dev>
In-Reply-To: <5253@nixpkgs.nixlore.dev>
References: <5253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5253/commits/baec112e371dc302b473c06ef854ebd37f3648ab
X-GitHub-Login: sergei-mironov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/eduke32/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/eduke32/default.nix b/pkgs/games/eduke32/default.nix
index 1d93b24d38ab..cc47f9482404 100644
--- a/pkgs/games/eduke32/default.nix
+++ b/pkgs/games/eduke32/default.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
   '';
 
   buildPhase = ''
-    make OPTLEVEL=0
+    make OPTLEVEL=0 USE_LIBPNG=0
   '';
 
   installPhase = ''
