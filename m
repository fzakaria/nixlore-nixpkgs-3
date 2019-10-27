From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 074/100] fpc: fix build
Date: Sun, 27 Oct 2019 10:49:48 +0000
Message-ID: <72074.patch.5c1086ff557c@nixpkgs.nixlore.dev>
In-Reply-To: <72074@nixpkgs.nixlore.dev>
References: <72074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72074/commits/5c1086ff557cea3b2ea31d05c060c88e654d82f5
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/compilers/fpc/binary-builder.sh | 14 --------------
 pkgs/development/compilers/fpc/binary.nix       | 17 +++++++++++++++--
 2 files changed, 15 insertions(+), 16 deletions(-)
 delete mode 100755 pkgs/development/compilers/fpc/binary-builder.sh

diff --git a/pkgs/development/compilers/fpc/binary-builder.sh b/pkgs/development/compilers/fpc/binary-builder.sh
deleted file mode 100755
index 4308c1ed211a..000000000000
--- a/pkgs/development/compilers/fpc/binary-builder.sh
+++ /dev/null
@@ -1,14 +0,0 @@
-source $stdenv/setup
-
-tar xf $src
-cd */
-tarballdir=$(pwd)
-for i in *.tar; do tar xvf $i; done
-echo "Deploying binaries.."
-mkdir $out
-cd $out
-for i in $tarballdir/*.gz; do tar xvf $i; done
-echo 'Creating ppc* symlink..'
-for i in $out/lib/fpc/*/ppc*; do
-  ln -fs $i $out/bin/$(basename $i)
-done
diff --git a/pkgs/development/compilers/fpc/binary.nix b/pkgs/development/compilers/fpc/binary.nix
index f160150d8b53..d902607a0327 100644
--- a/pkgs/development/compilers/fpc/binary.nix
+++ b/pkgs/development/compilers/fpc/binary.nix
@@ -16,9 +16,22 @@ stdenv.mkDerivation {
       }
     else throw "Not supported on ${stdenv.hostPlatform.system}.";
 
-  builder = ./binary-builder.sh;
+  buildPhase = ''
+    tarballdir=$(pwd)
+    for i in *.tar; do tar xvf $i; done
+  '';
+
+  installPhase = ''
+    mkdir $out
+    cd $out
+    for i in $tarballdir/*.gz; do tar xvf $i; done
+    echo 'Creating ppc* symlink..'
+    for i in $out/lib/fpc/*/ppc*; do
+      ln -fs $i $out/bin/$(basename $i)
+    done
+  '';
 
   meta = {
     description = "Free Pascal Compiler from a binary distribution";
   };
-} 
+}
