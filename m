From: "Matthew Justin Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lie: fix makefile
Date: Mon, 01 Aug 2016 20:10:18 +0000
Message-ID: <17433.patch.60f9bfba8489@nixpkgs.nixlore.dev>
In-Reply-To: <17433@nixpkgs.nixlore.dev>
References: <17433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17433/commits/60f9bfba84897a334f4d2bcdedcab887181bbfe6
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/LiE/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/science/math/LiE/default.nix b/pkgs/applications/science/math/LiE/default.nix
index b448b5114212..dda339caf30e 100644
--- a/pkgs/applications/science/math/LiE/default.nix
+++ b/pkgs/applications/science/math/LiE/default.nix
@@ -33,6 +33,7 @@ stdenv.mkDerivation rec {
   patchPhase = ''
     substituteInPlace make_lie \
       --replace \`/bin/pwd\` $out
+    substituteInPlace Makefile --replace "CC = gcc" "CC ?= gcc"
   '';
 
   installPhase = ''
