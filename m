From: "Charles Strahan" <charles.c.strahan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add cross-compilation support for go compiler
Date: Fri, 15 Aug 2014 05:51:26 +0000
Message-ID: <3603.patch.eb64ac434335@nixpkgs.nixlore.dev>
In-Reply-To: <3603@nixpkgs.nixlore.dev>
References: <3603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3603/commits/eb64ac43433508ea1e9c1059ebe8768447279652
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/go/1.3.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/go/1.3.nix b/pkgs/development/compilers/go/1.3.nix
index fafa045e5621..908667583fad 100644
--- a/pkgs/development/compilers/go/1.3.nix
+++ b/pkgs/development/compilers/go/1.3.nix
@@ -61,7 +61,6 @@ stdenv.mkDerivation {
            else throw "Unsupported system";
   GOARM = stdenv.lib.optionalString (stdenv.system == "armv5tel-linux") "5";
   GO386 = 387; # from Arch: don't assume sse2 on i686
-  CGO_ENABLED = 1;
 
   installPhase = ''
     export CC=cc
@@ -76,7 +75,17 @@ stdenv.mkDerivation {
     export GOBIN="$out/bin"
     export PATH="$GOBIN:$PATH"
     cd ./src
-    ./all.bash
+    header "Building native Go compiler"
+    CGO_ENABLED=1 ./all.bash
+    stopNest
+    PLATFORMS="darwin/386 darwin/amd64 freebsd/386 freebsd/amd64 freebsd/arm linux/386 linux/amd64 linux/arm windows/386 windows/amd64"
+    for PLATFORM in $PLATFORMS; do
+      GOOS=''${PLATFORM%/*}
+      GOARCH=''${PLATFORM#*/}
+      header "Building Go cross-compiler for $PLATFORM"
+      GOOS=''${GOOS} GOARCH=''${GOARCH} ./make.bash --no-clean
+      stopNest
+    done
     cd -
 
     # Copy the emacs configuration for Go files.
