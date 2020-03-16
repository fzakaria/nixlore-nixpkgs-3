From: "Troels Henriksen" <athas@sigkill.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/development/libraries/mesa/default.nix
Date: Mon, 16 Mar 2020 14:49:25 +0000
Message-ID: <82729.patch.bdc8fe0268e2@nixpkgs.nixlore.dev>
In-Reply-To: <82729@nixpkgs.nixlore.dev>
References: <82729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82729/commits/bdc8fe0268e2f2e262c53a8b9272f15b209fa129
X-GitHub-Login: athas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/libraries/mesa/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
index fc32e44dab94..1345f2eb7cf2 100644
--- a/pkgs/development/libraries/mesa/default.nix
+++ b/pkgs/development/libraries/mesa/default.nix
@@ -182,8 +182,7 @@ stdenv.mkDerivation {
 
     if [ -n "$(shopt -s nullglob; echo "$out"/lib/lib*_mesa*)" ]; then
       # Move other drivers to a separate output
-      mv -t $drivers/lib \
-        $out/lib/lib*_mesa*
+      mv -t $drivers/lib $out/lib/lib*_mesa*
     fi
 
     if [ -n "$(shopt -s nullglob; echo "$out"/lib/libMesaOpenCL*)" ]; then
