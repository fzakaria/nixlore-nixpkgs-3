From: "Dominic Steinitz" <dominic@steinitz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] blas does not have an include
Date: Wed, 28 Aug 2019 14:35:41 +0000
Message-ID: <67629.patch.5a14342ce163@nixpkgs.nixlore.dev>
In-Reply-To: <67629@nixpkgs.nixlore.dev>
References: <67629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67629/commits/5a14342ce163a421447be17153d57d21b0c33db0
X-GitHub-Login: idontgetoutmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/science/math/blas/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/libraries/science/math/blas/default.nix b/pkgs/development/libraries/science/math/blas/default.nix
index ff9bbf87ed00..765f4754497c 100644
--- a/pkgs/development/libraries/science/math/blas/default.nix
+++ b/pkgs/development/libraries/science/math/blas/default.nix
@@ -51,7 +51,6 @@ stdenv.mkDerivation rec {
 Name: blas
 Version: ${version}
 Description: blas provided by the BLAS package.
-Cflags: -I$out/include
 Libs: -L$out/lib -lblas
 EOF
   '';
