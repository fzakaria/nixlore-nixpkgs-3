From: "uHOOCCOOHu" <hooccooh1896@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] remove `patchShebangs` in script
Date: Tue, 27 Aug 2019 07:00:38 +0000
Message-ID: <67548.patch.07aee2a8b7e2@nixpkgs.nixlore.dev>
In-Reply-To: <67548@nixpkgs.nixlore.dev>
References: <67548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67548/commits/07aee2a8b7e2d95b57f18c5afb3be48269507e08
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: worldofpeace <worldofpeace@protonmail.ch>
---
 pkgs/development/tools/analysis/valgrind/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/tools/analysis/valgrind/default.nix b/pkgs/development/tools/analysis/valgrind/default.nix
index 443e61ccfdae..f84019331de4 100644
--- a/pkgs/development/tools/analysis/valgrind/default.nix
+++ b/pkgs/development/tools/analysis/valgrind/default.nix
@@ -64,8 +64,6 @@ stdenv.mkDerivation rec {
         --replace 'obj:/usr/X11R6/lib' 'obj:*/lib' \
         --replace 'obj:/usr/lib' 'obj:*/lib'
     done
-
-    patchShebangs $out/bin/{callgrind_control,callgrind_annotate}
   '';
 
   meta = {
