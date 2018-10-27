From: "royneary" <christian@ulrich.earth>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] nim: don't hardcode gcc
Date: Sat, 27 Oct 2018 12:22:56 +0000
Message-ID: <49250.patch.89d71c527919@nixpkgs.nixlore.dev>
In-Reply-To: <49250@nixpkgs.nixlore.dev>
References: <49250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49250/commits/89d71c5279196f593152b52f92f1a8580a41c87d
X-GitHub-Login: royneary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/nim/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/nim/default.nix b/pkgs/development/compilers/nim/default.nix
index 0d06f847ddfd..28017006273d 100644
--- a/pkgs/development/compilers/nim/default.nix
+++ b/pkgs/development/compilers/nim/default.nix
@@ -35,8 +35,8 @@ stdenv.mkDerivation rec {
   phases = [ "unpackPhase" "patchPhase" "buildPhase" "installPhase" "checkPhase" ];
 
   buildPhase = ''
-    # use gcc to trigger the linker since calling ld in build.sh causes an error 
-    LD=gcc
+    # use $CC to trigger the linker since calling ld in build.sh causes an error
+    LD=$CC
     # build.sh wants to write to $HOME/.cache
     HOME=$TMPDIR
     sh build.sh
