From: "Mitsuhiro Nakamura" <m.nacamura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] feedgnuplot: disable tests
Date: Wed, 27 Jun 2018 19:35:32 +0000
Message-ID: <42668.patch.b6411d5e58d3@nixpkgs.nixlore.dev>
In-Reply-To: <42668@nixpkgs.nixlore.dev>
References: <42668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42668/commits/b6411d5e58d3f449179dca415b8a01012a73f724
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/feedgnuplot/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/graphics/feedgnuplot/default.nix b/pkgs/tools/graphics/feedgnuplot/default.nix
index f998a288287d..4e371ffd2b07 100644
--- a/pkgs/tools/graphics/feedgnuplot/default.nix
+++ b/pkgs/tools/graphics/feedgnuplot/default.nix
@@ -31,7 +31,8 @@ buildPerlPackage rec {
     patchShebangs .
   '';
 
-  doCheck = true;
+  # Tests require gnuplot 4.6.4 and are completely skipped with gnuplot 5.
+  doCheck = false;
 
   postInstall = ''
     wrapProgram $out/bin/feedgnuplot \
