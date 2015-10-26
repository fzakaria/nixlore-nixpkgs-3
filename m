From: "Asko Soukka" <asko.soukka@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] darwin: R: disable aqua
Date: Mon, 26 Oct 2015 12:57:45 +0000
Message-ID: <10623.patch.77841604b68b@nixpkgs.nixlore.dev>
In-Reply-To: <10623@nixpkgs.nixlore.dev>
References: <10623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10623/commits/77841604b68b19d95b54aa76a1e18f0a3c2f04cc
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/R/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/science/math/R/default.nix b/pkgs/applications/science/math/R/default.nix
index 1ba3a5f50072..0eb93eb86e55 100644
--- a/pkgs/applications/science/math/R/default.nix
+++ b/pkgs/applications/science/math/R/default.nix
@@ -55,9 +55,10 @@ stdenv.mkDerivation rec {
       R_SHELL="${stdenv.shell}"
   '' + stdenv.lib.optionalString stdenv.isDarwin ''
       --without-tcltk
+      --without-aqua
       --disable-R-framework
       CC="clang"
-      CXX="clang"
+      CXX="clang++"
       OBJC="clang"
   '' + ''
     )
