From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <vcunat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] fasd: work around non-deterministic failures
Date: Sun, 08 Feb 2015 19:21:24 +0000
Message-ID: <6237.patch.5fb4f2f39b3d@nixpkgs.nixlore.dev>
In-Reply-To: <6237@nixpkgs.nixlore.dev>
References: <6237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6237/commits/5fb4f2f39b3dce857c71de25dfe239df5b3789ae
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Example: http://hydra.nixos.org/build/19218521/nixlog/1/raw

(cherry picked from commit 31810da31c98d6e634e2b5cb8eece3e3a67ce0cc)
---
 pkgs/tools/misc/fasd/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/fasd/default.nix b/pkgs/tools/misc/fasd/default.nix
index 54edaaa033a4..f34ce44633f3 100644
--- a/pkgs/tools/misc/fasd/default.nix
+++ b/pkgs/tools/misc/fasd/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchgit, pandoc, ... } :
+{ stdenv, fetchgit, pandoc } :
 
 let
   rev = "287af2b80e0829b08dc6329b4fe8d8e5594d64b0";
@@ -13,13 +13,16 @@ stdenv.mkDerivation {
     sha256 = "0kv9iyfdf916x0gab9fzs4vmsnkaqmb6kh4xna485nqij89xzkgs";
   };
 
+  # seems to be needed non-deterministically (timestamps?)
+  nativeBuildInputs = [ pandoc ];
+
   installPhase = ''
     PREFIX=$out make install
   '';
 
   meta = {
     homepage = "https://github.com/clvv/fasd";
-    description = "quick command-line access to files and directories for POSIX shells";
+    description = "Quick command-line access to files and directories for POSIX shells";
     license = stdenv.lib.licenses.free; # https://github.com/clvv/fasd/blob/master/LICENSE
 
     longDescription = ''
