From: "josesl" <jose.sanleandro@osoco.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Symbolic links work just fine
Date: Tue, 18 Dec 2018 07:43:35 +0000
Message-ID: <52466.patch.2e558224a804@nixpkgs.nixlore.dev>
In-Reply-To: <52466@nixpkgs.nixlore.dev>
References: <52466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52466/commits/2e558224a804ebcaf8388dd7e1382aaedf941ea5
X-GitHub-Login: rydnr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/pharo/vm/build-vm.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/pharo/vm/build-vm.nix b/pkgs/development/pharo/vm/build-vm.nix
index 41caaf89628a..33af0ae7014f 100644
--- a/pkgs/development/pharo/vm/build-vm.nix
+++ b/pkgs/development/pharo/vm/build-vm.nix
@@ -92,9 +92,9 @@ stdenv.mkDerivation rec {
     LD_LIBRARY_PATH="\$LD_LIBRARY_PATH:$libs" exec $out/pharo "\$@"
     EOF
     chmod +x "$out/bin/${cmd}"
-    cp ${libgit2}/lib/libgit2.so.0.26.6 "$out/"
-    cp ${libgit2}/lib/libgit2.so.26 "$out/"
-    cp ${libgit2}/lib/libgit2.so "$out/"
+    ln -s ${libgit2}/lib/libgit2.so.0.26.6 "$out/"
+    ln -s ${libgit2}/lib/libgit2.so.26 "$out/"
+    ln -s ${libgit2}/lib/libgit2.so "$out/"
   '';
 
   enableParallelBuilding = true;
