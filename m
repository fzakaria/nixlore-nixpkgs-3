From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] giac: avoid emptying out test scripts
Date: Sun, 27 Dec 2026 19:39:46 +0000
Message-ID: <608187.patch.0ff9bdf24cbd@nixpkgs.nixlore.dev>
In-Reply-To: <608187@nixpkgs.nixlore.dev>
References: <608187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608187/commits/0ff9bdf24cbdd596144c9695f8880875a6774bb5
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hopefully fixes flaky builds on darwin, e.g.
https://hydra.nixos.org/log/6cm0wrzmgf9bw90xgs5146l26zndnw3r-giac-2.0.0-19.drv
---
 pkgs/by-name/gi/giac/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gi/giac/package.nix b/pkgs/by-name/gi/giac/package.nix
index 82a80810c255..c64f47594c41 100644
--- a/pkgs/by-name/gi/giac/package.nix
+++ b/pkgs/by-name/gi/giac/package.nix
@@ -138,15 +138,15 @@ stdenv.mkDerivation (finalAttrs: {
       # even with the nofltk patch, some changes in src/misc.cc (grep
       # for HAVE_LIBFLTK) made it so that giac behaves differently
       # when fltk is disabled. disable these tests for now.
-      echo > check/chk_fhan2
-      echo > check/chk_fhan9
+      sed -i '2i exit 77' check/chk_fhan2
+      sed -i '2i exit 77' check/chk_fhan9
     ''
     + lib.optionalString (stdenv.hostPlatform.isDarwin) ''
       # these cover a known regression in giac, likely due to how pari state
       # is shared between multiple giac instances (see pari.cc.old).
       # see https://github.com/NixOS/nixpkgs/pull/264126 for more information
-      echo > check/chk_fhan4
-      echo > check/chk_fhan6
+      sed -i '2i exit 77' check/chk_fhan4
+      sed -i '2i exit 77' check/chk_fhan6
     '';
 
   enableParallelBuilding = true;
