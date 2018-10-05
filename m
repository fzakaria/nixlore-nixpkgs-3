From: "James D. Trotter" <james@simula.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnulib: add a symlink from bin/gnulib-tool to gnulib-tool
Date: Fri, 05 Oct 2018 20:23:46 +0000
Message-ID: <47930.patch.f77fe3f27daa@nixpkgs.nixlore.dev>
In-Reply-To: <47930@nixpkgs.nixlore.dev>
References: <47930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47930/commits/f77fe3f27daa9cfce0083f877c42b38d11aac3e3
X-GitHub-Login: jamtrott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes gnulib-tool available in the user's path after installing gnulib.
---
 pkgs/development/tools/gnulib/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/gnulib/default.nix b/pkgs/development/tools/gnulib/default.nix
index eeaec8eb0335..f7aad74cf9b5 100644
--- a/pkgs/development/tools/gnulib/default.nix
+++ b/pkgs/development/tools/gnulib/default.nix
@@ -14,6 +14,8 @@ stdenv.mkDerivation {
   installPhase = ''
     mkdir -p $out; mv * $out/
     ln -s $out/lib $out/include
+    mkdir -p $out/bin
+    ln -s $out/gnulib-tool $out/bin/
   '';
 
   meta = {
