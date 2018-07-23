From: "Bernard Fortz" <bernard.fortz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] Removed bundled java from bin directory
Date: Mon, 23 Jul 2018 20:37:22 +0000
Message-ID: <44029.patch.d7f9e309f30e@nixpkgs.nixlore.dev>
In-Reply-To: <44029@nixpkgs.nixlore.dev>
References: <44029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44029/commits/d7f9e309f30e726aba36148af9cf6667b74b403f
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/cplex/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/science/math/cplex/default.nix b/pkgs/applications/science/math/cplex/default.nix
index 9b602e41b6af..6d7134703106 100644
--- a/pkgs/applications/science/math/cplex/default.nix
+++ b/pkgs/applications/science/math/cplex/default.nix
@@ -34,12 +34,17 @@ stdenv.mkDerivation rec {
       ln -s $pgm $out/bin;
     done
 
-    for pgm in $out/cplex/bin/x86-64_linux/cplex $out/cpoptimizer/bin/x86-64_linux/cpoptimizer  $out/opl/oplide/jre/bin/*; 
+    for pgm in $out/cplex/bin/x86-64_linux/cplex $out/cpoptimizer/bin/x86-64_linux/cpoptimizer; 
     do
-      if grep ELF $pgm;
+      patchelf --set-interpreter "$interpreter" $pgm;
+      ln -s $pgm $out/bin;
+    done
+
+    for pgm in $out/opl/oplide/jre/bin/*; 
+    do
+      if grep ELF $pgm > /dev/null;
       then
         patchelf --set-interpreter "$interpreter" $pgm;
-        ln -s $pgm $out/bin;
       fi
     done
   '';
