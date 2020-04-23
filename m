From: "Nick Hu" <me@nickhu.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] bs-platform: fix broken symlinks at node_modules/.bin
Date: Thu, 23 Apr 2020 03:04:59 +0000
Message-ID: <85841.patch.43fa9e84aea9@nixpkgs.nixlore.dev>
In-Reply-To: <85841@nixpkgs.nixlore.dev>
References: <85841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85841/commits/43fa9e84aea99d4f8cb87653825cdb2ae98ecb1f
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/bs-platform/build-bs-platform.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/bs-platform/build-bs-platform.nix b/pkgs/development/compilers/bs-platform/build-bs-platform.nix
index d7d0fe0b12be..3844e4c88f18 100644
--- a/pkgs/development/compilers/bs-platform/build-bs-platform.nix
+++ b/pkgs/development/compilers/bs-platform/build-bs-platform.nix
@@ -57,8 +57,7 @@ stdenv.mkDerivation rec {
     cp jscomp/others/*.ml jscomp/others/*.mli jscomp/others/*.cm* $out/lib/ocaml
     cp jscomp/stdlib-406/*.ml jscomp/stdlib-406/*.mli jscomp/stdlib-406/*.cm* $out/lib/ocaml
     cp bsconfig.json package.json $out
-    ln -s $out/bsb $out/bin/bsb
-    ln -s $out/bsc $out/bin/bsc
-    ln -s $out/bsrefmt $out/bin/bsrefmt
+    ln -s $out/bsb $out/bsc $out/bsrefmt $out/bin
+    ln -s $out/bsb $out/bsc $out/bsrefmt $out/lib
   '';
 }
