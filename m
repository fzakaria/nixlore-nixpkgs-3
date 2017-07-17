From: "Mitsuhiro Nakamura" <m.nacamura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Simplify the sed script
Date: Mon, 17 Jul 2017 03:55:29 +0000
Message-ID: <27440.patch.7aaea7297e4a@nixpkgs.nixlore.dev>
In-Reply-To: <27440@nixpkgs.nixlore.dev>
References: <27440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27440/commits/7aaea7297e4a6be6e0e5bd3788df599d0b1cdac8
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/mathematica/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/math/mathematica/default.nix b/pkgs/applications/science/math/mathematica/default.nix
index 6191af85bd10..d2c62cdf21d5 100644
--- a/pkgs/applications/science/math/mathematica/default.nix
+++ b/pkgs/applications/science/math/mathematica/default.nix
@@ -98,7 +98,7 @@ stdenv.mkDerivation rec {
     # Fix library paths
     cd $out/libexec/Mathematica/Executables
     for path in mathematica MathKernel Mathematica WolframKernel wolfram; do
-      sed -i -e 's/export LD_LIBRARY_PATH/export LD_LIBRARY_PATH=${builtins.replaceStrings ["/"] ["\\/"] "${zlib}/lib"}:\''${LD_LIBRARY_PATH}/' $path
+      sed -i -e 's#export LD_LIBRARY_PATH$#export LD_LIBRARY_PATH=${zlib}/lib:\''${LD_LIBRARY_PATH}#' $path
     done
   '';
 
